package store

import (
	"context"
	"database/sql/driver"
	"encoding/hex"
	"fmt"
	"reflect"
	"regexp"
	"strconv"
	"strings"
	"time"
	"unicode/utf8"

	"github.com/exaring/otelpgx"
	"github.com/google/uuid"
	"github.com/jackc/pgx/v5"
	"github.com/jackc/pgx/v5/pgtype"
	"github.com/jackc/pgx/v5/pgxpool"
	"go.opentelemetry.io/otel/attribute"
	"go.opentelemetry.io/otel/trace"
)

const maxInterpolatedSQL = 8 << 10

var sqlPlaceholder = regexp.MustCompile(`\$(\d+)`)

type sqlTracer struct {
	inner *otelpgx.Tracer
}

func newSQLTracer() *sqlTracer {
	return &sqlTracer{inner: otelpgx.NewTracer(otelpgx.WithIncludeQueryParameters())}
}

func (t *sqlTracer) TraceQueryStart(ctx context.Context, conn *pgx.Conn, data pgx.TraceQueryStartData) context.Context {
	ctx = t.inner.TraceQueryStart(ctx, conn, data)
	recordSQLArgs(trace.SpanFromContext(ctx), data.SQL, data.Args)
	return ctx
}

func (t *sqlTracer) TraceQueryEnd(ctx context.Context, conn *pgx.Conn, data pgx.TraceQueryEndData) {
	t.inner.TraceQueryEnd(ctx, conn, data)
}

func (t *sqlTracer) TraceBatchStart(ctx context.Context, conn *pgx.Conn, data pgx.TraceBatchStartData) context.Context {
	return t.inner.TraceBatchStart(ctx, conn, data)
}

func (t *sqlTracer) TraceBatchQuery(ctx context.Context, conn *pgx.Conn, data pgx.TraceBatchQueryData) {
	t.inner.TraceBatchQuery(ctx, conn, data)
	span := trace.SpanFromContext(ctx)
	if !span.IsRecording() || len(data.Args) == 0 {
		return
	}
	params := make([]string, len(data.Args))
	for i, arg := range data.Args {
		params[i] = formatSQLArg(arg)
	}
	interpolated := interpolateSQL(data.SQL, data.Args)
	if len(interpolated) > maxInterpolatedSQL {
		interpolated = interpolated[:maxInterpolatedSQL] + "...(truncated)"
	}
	span.AddEvent("db.query", trace.WithAttributes(
		attribute.String("db.query.text", data.SQL),
		attribute.StringSlice("db.query.parameter", params),
		attribute.String("db.query.text_with_args", interpolated),
	))
}

func (t *sqlTracer) TraceBatchEnd(ctx context.Context, conn *pgx.Conn, data pgx.TraceBatchEndData) {
	t.inner.TraceBatchEnd(ctx, conn, data)
}

func (t *sqlTracer) TraceCopyFromStart(ctx context.Context, conn *pgx.Conn, data pgx.TraceCopyFromStartData) context.Context {
	return t.inner.TraceCopyFromStart(ctx, conn, data)
}

func (t *sqlTracer) TraceCopyFromEnd(ctx context.Context, conn *pgx.Conn, data pgx.TraceCopyFromEndData) {
	t.inner.TraceCopyFromEnd(ctx, conn, data)
}

func (t *sqlTracer) TracePrepareStart(ctx context.Context, conn *pgx.Conn, data pgx.TracePrepareStartData) context.Context {
	return t.inner.TracePrepareStart(ctx, conn, data)
}

func (t *sqlTracer) TracePrepareEnd(ctx context.Context, conn *pgx.Conn, data pgx.TracePrepareEndData) {
	t.inner.TracePrepareEnd(ctx, conn, data)
}

func (t *sqlTracer) TraceConnectStart(ctx context.Context, data pgx.TraceConnectStartData) context.Context {
	return t.inner.TraceConnectStart(ctx, data)
}

func (t *sqlTracer) TraceConnectEnd(ctx context.Context, data pgx.TraceConnectEndData) {
	t.inner.TraceConnectEnd(ctx, data)
}

func (t *sqlTracer) TraceAcquireStart(ctx context.Context, pool *pgxpool.Pool, data pgxpool.TraceAcquireStartData) context.Context {
	return t.inner.TraceAcquireStart(ctx, pool, data)
}

func (t *sqlTracer) TraceAcquireEnd(ctx context.Context, pool *pgxpool.Pool, data pgxpool.TraceAcquireEndData) {
	t.inner.TraceAcquireEnd(ctx, pool, data)
}

func recordSQLArgs(span trace.Span, sql string, args []any) {
	if !span.IsRecording() || len(args) == 0 {
		return
	}
	params := make([]string, len(args))
	for i, arg := range args {
		params[i] = formatSQLArg(arg)
	}
	interpolated := interpolateSQL(sql, args)
	if len(interpolated) > maxInterpolatedSQL {
		interpolated = interpolated[:maxInterpolatedSQL] + "...(truncated)"
	}
	span.SetAttributes(
		attribute.StringSlice("db.query.parameter", params),
		attribute.String("db.query.text_with_args", interpolated),
	)
}

func interpolateSQL(sql string, args []any) string {
	return sqlPlaceholder.ReplaceAllStringFunc(sql, func(ph string) string {
		n, err := strconv.Atoi(ph[1:])
		if err != nil || n < 1 || n > len(args) {
			return ph
		}
		return formatSQLArg(args[n-1])
	})
}

func formatSQLArg(v any) string {
	if v == nil {
		return "NULL"
	}
	if valuer, ok := v.(driver.Valuer); ok {
		dv, err := valuer.Value()
		if err != nil {
			return quoteSQLString(fmt.Sprintf("%v", v))
		}
		if dv == nil {
			return "NULL"
		}
		return formatSQLArg(dv)
	}

	switch val := v.(type) {
	case string:
		return quoteSQLString(val)
	case []byte:
		if utf8.Valid(val) {
			return quoteSQLString(string(val))
		}
		return `'\x` + hex.EncodeToString(val) + `'`
	case bool:
		if val {
			return "TRUE"
		}
		return "FALSE"
	case int, int8, int16, int32, int64, uint, uint8, uint16, uint32, uint64, float32, float64:
		return fmt.Sprintf("%v", val)
	case time.Time:
		return quoteSQLString(val.Format(time.RFC3339Nano))
	case pgtype.UUID:
		if !val.Valid {
			return "NULL"
		}
		return quoteSQLString(uuid.UUID(val.Bytes).String())
	case pgtype.Text:
		if !val.Valid {
			return "NULL"
		}
		return quoteSQLString(val.String)
	case pgtype.Bool:
		if !val.Valid {
			return "NULL"
		}
		if val.Bool {
			return "TRUE"
		}
		return "FALSE"
	case pgtype.Int2:
		if !val.Valid {
			return "NULL"
		}
		return strconv.FormatInt(int64(val.Int16), 10)
	case pgtype.Int4:
		if !val.Valid {
			return "NULL"
		}
		return strconv.FormatInt(int64(val.Int32), 10)
	case pgtype.Int8:
		if !val.Valid {
			return "NULL"
		}
		return strconv.FormatInt(val.Int64, 10)
	case pgtype.Float4:
		if !val.Valid {
			return "NULL"
		}
		return strconv.FormatFloat(float64(val.Float32), 'f', -1, 32)
	case pgtype.Float8:
		if !val.Valid {
			return "NULL"
		}
		return strconv.FormatFloat(val.Float64, 'f', -1, 64)
	case pgtype.Timestamptz:
		if !val.Valid {
			return "NULL"
		}
		return quoteSQLString(val.Time.Format(time.RFC3339Nano))
	case pgtype.Timestamp:
		if !val.Valid {
			return "NULL"
		}
		return quoteSQLString(val.Time.Format(time.RFC3339Nano))
	case pgtype.Date:
		if !val.Valid {
			return "NULL"
		}
		return quoteSQLString(val.Time.Format("2006-01-02"))
	case []string:
		return formatSQLArray(val)
	case []any:
		return formatSQLArray(val)
	}

	rv := reflect.ValueOf(v)
	switch rv.Kind() {
	case reflect.Pointer:
		if rv.IsNil() {
			return "NULL"
		}
		return formatSQLArg(rv.Elem().Interface())
	case reflect.Slice:
		if rv.IsNil() {
			return "NULL"
		}
		fallthrough
	case reflect.Array:
		parts := make([]string, rv.Len())
		for i := 0; i < rv.Len(); i++ {
			parts[i] = formatSQLArg(rv.Index(i).Interface())
		}
		return "ARRAY[" + strings.Join(parts, ", ") + "]"
	}

	return quoteSQLString(fmt.Sprintf("%v", v))
}

func formatSQLArray[T any](items []T) string {
	parts := make([]string, len(items))
	for i, item := range items {
		parts[i] = formatSQLArg(item)
	}
	return "ARRAY[" + strings.Join(parts, ", ") + "]"
}

func quoteSQLString(s string) string {
	return "'" + strings.ReplaceAll(s, "'", "''") + "'"
}
