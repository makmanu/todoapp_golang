package integration

import (
	"os"
	"path/filepath"
	"regexp"
	"strconv"
	"testing"
)

// Different names with the same numeric prefix are ambiguous to golang-migrate.
func TestMigrationVersionsAreUniqueAndPaired(t *testing.T) {
	entries, err := os.ReadDir(filepath.Join("..", "migrations"))
	if err != nil {
		t.Fatal(err)
	}
	pattern := regexp.MustCompile(`^([0-9]+)_(.+)\.(up|down)\.sql$`)
	type migration struct {
		name       string
		directions map[string]bool
	}
	versions := make(map[uint64]*migration)
	for _, entry := range entries {
		if entry.IsDir() || filepath.Ext(entry.Name()) != ".sql" {
			continue
		}
		parts := pattern.FindStringSubmatch(entry.Name())
		if parts == nil {
			t.Fatalf("invalid migration filename: %s", entry.Name())
		}
		version, err := strconv.ParseUint(parts[1], 10, 64)
		if err != nil {
			t.Fatal(err)
		}
		m, exists := versions[version]
		if !exists {
			m = &migration{name: parts[2], directions: make(map[string]bool)}
			versions[version] = m
		}
		if m.name != parts[2] || m.directions[parts[3]] {
			t.Fatalf("duplicate migration version %d: %s and %s", version, m.name, entry.Name())
		}
		m.directions[parts[3]] = true
	}
	if len(versions) == 0 {
		t.Fatal("no migrations found")
	}
	for version, m := range versions {
		if !m.directions["up"] || !m.directions["down"] {
			t.Errorf("migration %d_%s needs both up and down files", version, m.name)
		}
	}
}
