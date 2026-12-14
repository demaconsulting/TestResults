# OTS Verification

This document describes the overall verification strategy for the OTS software tools used in the
TestResults repository. The library has no runtime OTS items; every OTS item is an OTS tool that never
ships, verified by the evidence it produces in CI. Detailed verification evidence for each OTS tool is in
the corresponding `docs/verification/ots/tools/` file.

## Verification Strategy

OTS items are verified through integration evidence rather than internal unit tests, because
their source is external and not under local development control. Three evidence categories are
used:

- **CI pipeline execution evidence**: the tool is invoked in the standard CI pipeline; a
  successful run with no errors proves the tool is operational and integrated correctly. This
  applies to BuildMark, ReqStream, ReviewMark, SarifMark, SonarMark, and VersionMark.
- **Document output validation**: FileAssert asserts that each generated HTML or PDF file
  exists, is structurally valid, contains the expected metadata and text, and meets minimum size
  and page-count requirements. This applies to Pandoc and WeasyPrint.
- **Artifact content validation**: FileAssert asserts that the NuGet package archive contains
  the expected documentation files and both embedded SBOMs. This applies to ApiMark and SbomMark.
- **Self-validation**: the tool runs its built-in test suite (`--validate --results`) or is invoked
  with `--version` or `--help` flags to confirm it is installed and operational. This applies to
  CanvasNet, DocDown, FileAssert, LintMark, SbomMark, SysML2Tools, TextLint, and YamlLint, and forms part of the
  evidence for ReviewMark.
- **Analysis submission**: FileAssert checks after the SonarScanner `end` step that the scanner
  recorded the analysis task it submitted to SonarCloud. This applies to SonarScanner.
- **Library test exercise**: the OTS test framework (xUnit) is verified through the passing
  library tests it executes; if xUnit were non-functional, those tests could not pass.

Test evidence is referenced by test name in each OTS requirements YAML file and linked to
requirements by ReqStream. A successful CI pipeline run with `--enforce` proves all referenced
tests exist and are passing.

## Qualification Evidence

The following evidence categories are used to demonstrate that each OTS item is fit for purpose:

- **CI pipeline execution success**: a passing pipeline run with no errors or warnings constitutes evidence that the
  tool is installed, correctly configured, and producing the expected outputs. This evidence is captured once per
  release pipeline run and is referenced by test name in the OTS requirements YAML files.
- **Document output assertions**: FileAssert checks that each generated HTML and PDF document exists, is non-empty,
  contains expected metadata strings, and meets minimum size and page-count thresholds. These assertions are recorded as
  named tests and linked to OTS requirements through ReqStream.
- **Artifact content assertions**: FileAssert checks that the NuGet package archive produced by ApiMark contains the
  expected Markdown documentation files, and that the package built with SbomMark contains both embedded SBOMs;
  `sbommark verify` and `sbommark check` also run on every package CI builds.
- **Self-validation invocations**: `fileassert --version` and `fileassert --help` are captured as named tests to confirm
  the tool is installed and operational. A `reviewmark --version` invocation provides equivalent evidence for
  ReviewMark.
- **Library test pass**: all passing library tests constitute evidence that xUnit is functional.

All evidence items are named, linked to requirements, and verified complete by ReqStream on each CI run.

## Regression Approach

When an OTS item is upgraded to a new version, the following steps are performed to ensure the upgrade does not
introduce regressions:

- The full CI pipeline is executed against the new version. Any failure in pipeline execution, document output
  assertions, or library tests is treated as a regression and blocks the upgrade.
- For major version upgrades, the integration design documentation is reviewed to confirm the described features and
  integration patterns remain accurate. Any discrepancies are resolved before the upgrade is accepted.
- ReqStream enforces that all OTS requirement links are satisfied by current test evidence; an upgrade that removes
  previously passing evidence cannot merge until the evidence is restored.
- Version changes are recorded automatically in the SBOM artifacts rather than in design documentation, ensuring the
  audit trail is always current without manual document updates.

## OTS Items

| OTS Item | Verification Category | Evidence Source |
| --- | --- | --- |
| BuildMark | CI pipeline execution | Pipeline run success |
| CanvasNet | Self-validation | `canvasnet --validate` results |
| DocDown | Self-validation | `docdown --validate` results |
| FileAssert | Self-validation | `FileAssert_VersionDisplay`, `FileAssert_HelpDisplay` |
| LintMark | Self-validation | `lintmark --validate` results |
| Pandoc | Document output validation | FileAssert HTML assertions |
| ReqStream | CI pipeline execution | Pipeline run success with `--enforce` |
| ReviewMark | CI pipeline execution + self-validation | Pipeline run; ReviewMark assertions |
| SarifMark | CI pipeline execution | Pipeline run success |
| SbomMark | Self-validation + artifact validation | `sbommark --validate`; `verify`, `check`; FileAssert SBOMs |
| SonarMark | CI pipeline execution | Pipeline run success |
| SonarScanner | Analysis submission | FileAssert `report-task.txt` assertion |
| SysML2Tools | Self-validation + output validation | `sysml2tools --validate`; FileAssert SVG assertions |
| TextLint | Self-validation | `textlint --validate` results |
| VersionMark | CI pipeline execution | Pipeline run success |
| WeasyPrint | Document output validation | FileAssert PDF assertions |
| xUnit | Library test exercise | Passing library tests |
| ApiMark | Artifact content validation | FileAssert NuGet package assertions |
| YamlLint | Self-validation | `yamllint --validate` results |

See the individual verification files under *OTS Software Item Verification* for per-item
acceptance criteria and test scenario details.
