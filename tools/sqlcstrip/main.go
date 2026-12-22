package main

import (
	"fmt"
	"os"
	"path/filepath"
	"regexp"
	"sort"
	"strings"
	"unicode"
	"unicode/utf8"
)

var typeDecl = regexp.MustCompile(`(?m)^type ((?:Null)?[TE][A-Z][A-Za-z0-9]*)\b`)

func main() {
	dir := "internal/store/sqlc"
	if len(os.Args) > 1 {
		dir = os.Args[1]
	}
	if err := strip(dir); err != nil {
		fmt.Fprintf(os.Stderr, "sqlcstrip: %v\n", err)
		os.Exit(1)
	}
}

func strip(dir string) error {
	modelsPath := filepath.Join(dir, "models.go")
	src, err := os.ReadFile(modelsPath)
	if err != nil {
		return err
	}

	renames := collectRenames(string(src))
	if len(renames) == 0 {
		return nil
	}

	entries, err := os.ReadDir(dir)
	if err != nil {
		return err
	}
	for _, entry := range entries {
		if entry.IsDir() || !strings.HasSuffix(entry.Name(), ".go") {
			continue
		}
		path := filepath.Join(dir, entry.Name())
		body, err := os.ReadFile(path)
		if err != nil {
			return err
		}
		updated := rewrite(string(body), renames)
		if updated == string(body) {
			continue
		}
		if err := os.WriteFile(path, []byte(updated), 0o644); err != nil {
			return err
		}
	}
	return nil
}

func collectRenames(src string) map[string]string {
	stripped := make(map[string]string)
	tables := make(map[string]struct{})
	enums := make([]string, 0)

	for _, match := range typeDecl.FindAllStringSubmatch(src, -1) {
		old := match[1]
		next, ok := stripPrefix(old)
		if !ok || next == old {
			continue
		}
		stripped[old] = next
		switch {
		case strings.HasPrefix(old, "T"):
			tables[next] = struct{}{}
		case strings.HasPrefix(old, "E"):
			enums = append(enums, old)
		}
	}

	renames := make(map[string]string, len(stripped))
	for old, next := range stripped {
		renames[old] = next
	}
	for _, old := range enums {
		next := stripped[old]
		if _, clash := tables[next]; clash {
			renames[old] = next + "Kind"
			if nullOld := "Null" + old; stripped[nullOld] != "" {
				renames[nullOld] = "Null" + next + "Kind"
			}
		}
	}
	return renames
}

func stripPrefix(name string) (string, bool) {
	switch {
	case strings.HasPrefix(name, "NullE") && len(name) > 5 && unicode.IsUpper(rune(name[5])):
		return "Null" + name[5:], true
	case strings.HasPrefix(name, "T") && len(name) > 1 && unicode.IsUpper(rune(name[1])):
		return name[1:], true
	case strings.HasPrefix(name, "E") && len(name) > 1 && unicode.IsUpper(rune(name[1])):
		return name[1:], true
	default:
		return name, false
	}
}

func rewrite(src string, renames map[string]string) string {
	olds := make([]string, 0, len(renames))
	for old := range renames {
		olds = append(olds, old)
	}
	sort.Slice(olds, func(i, j int) bool {
		if len(olds[i]) != len(olds[j]) {
			return len(olds[i]) > len(olds[j])
		}
		return olds[i] < olds[j]
	})

	out := src
	for _, old := range olds {
		out = replaceIdent(out, old, renames[old])
		if strings.HasPrefix(old, "E") {
			out = strings.ReplaceAll(out, `"`+toSnake(old)+`"`, `"`+toSnake(strings.TrimSuffix(renames[old], "Kind"))+`"`)
		}
	}
	return out
}

func replaceIdent(src, old, next string) string {
	var b strings.Builder
	b.Grow(len(src))
	for i := 0; i < len(src); {
		if strings.HasPrefix(src[i:], old) && identBoundary(src, i, len(old)) {
			b.WriteString(next)
			i += len(old)
			continue
		}
		r, size := utf8.DecodeRuneInString(src[i:])
		b.WriteRune(r)
		i += size
	}
	return b.String()
}

func identBoundary(src string, start, n int) bool {
	if start > 0 {
		r, _ := utf8.DecodeLastRuneInString(src[:start])
		if isIdentRune(r) {
			return false
		}
	}
	end := start + n
	if end < len(src) {
		r, _ := utf8.DecodeRuneInString(src[end:])
		if isIdentRune(r) && !unicode.IsUpper(r) {
			return false
		}
	}
	return true
}

func isIdentRune(r rune) bool {
	return r == '_' || unicode.IsLetter(r) || unicode.IsDigit(r)
}

func toSnake(name string) string {
	var b strings.Builder
	for i, r := range name {
		if unicode.IsUpper(r) {
			if i > 0 {
				b.WriteByte('_')
			}
			b.WriteRune(unicode.ToLower(r))
			continue
		}
		b.WriteRune(r)
	}
	return b.String()
}
