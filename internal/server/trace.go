package server

import (
	"bytes"
	"encoding/json"
	"io"
	"net/http"
	"net/url"

	"github.com/gin-gonic/gin"
	"go.opentelemetry.io/otel/attribute"
	"go.opentelemetry.io/otel/trace"
)

const maxTraceBody = 8 << 10

func traceRequestParams() gin.HandlerFunc {
	return func(c *gin.Context) {
		span := trace.SpanFromContext(c.Request.Context())
		if span.IsRecording() {
			recordQueryParams(span, c.Request.URL)
			recordPathParams(span, c.Params)
			recordRequestBody(span, c)
		}
		c.Next()
	}
}

func recordQueryParams(span trace.Span, u *url.URL) {
	if u == nil || u.RawQuery == "" {
		return
	}
	span.SetAttributes(attribute.String("url.query", u.RawQuery))

	values := u.Query()
	if len(values) == 0 {
		return
	}
	payload := make(map[string]any, len(values))
	for key, items := range values {
		if len(items) == 1 {
			payload[key] = items[0]
			continue
		}
		copied := make([]string, len(items))
		copy(copied, items)
		payload[key] = copied
	}
	if raw, err := json.Marshal(payload); err == nil {
		span.SetAttributes(attribute.String("http.request.query", string(raw)))
	}
}

func recordPathParams(span trace.Span, params gin.Params) {
	if len(params) == 0 {
		return
	}
	payload := make(map[string]string, len(params))
	for _, p := range params {
		payload[p.Key] = p.Value
	}
	if raw, err := json.Marshal(payload); err == nil {
		span.SetAttributes(attribute.String("http.request.path_params", string(raw)))
	}
}

func recordRequestBody(span trace.Span, c *gin.Context) {
	if c.Request.Body == nil || c.Request.Body == http.NoBody {
		return
	}
	body, err := io.ReadAll(io.LimitReader(c.Request.Body, maxTraceBody+1))
	rest := c.Request.Body
	c.Request.Body = io.NopCloser(io.MultiReader(bytes.NewReader(body), rest))
	if err != nil || len(body) == 0 {
		return
	}

	truncated := len(body) > maxTraceBody
	if truncated {
		body = body[:maxTraceBody]
	}
	recorded := string(body)
	if truncated {
		recorded += "...(truncated)"
	}
	span.SetAttributes(attribute.String("http.request.body", recorded))
}
