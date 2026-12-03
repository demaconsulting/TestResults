## DocDown

### Purpose

DocDown (`DemaConsulting.DocDown.Tool`) extracts the text, tables, and images of PDF and Office documents to
Markdown. It is pinned in the tool manifest so agents read data sheets, specifications, and reports through
the `docdown` skill instead of installing Python or other document libraries.

### Features Used

- **Document extraction**: converts PDF, Word, Excel, and PowerPoint documents to Markdown.
- **Self-validation**: runs its built-in test suite and writes the results (`--validate --results`).

### Integration Pattern

DocDown is installed as a `dotnet` tool via the `dotnet-tools.json` manifest and is invoked on demand by
agents (see `.github/skills/docdown/SKILL.md`); no build step depends on it. The CI quality-checks job runs
the self-validation and stores `artifacts/docdown-self-validation.trx` as OTS evidence.
