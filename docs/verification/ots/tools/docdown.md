## DocDown

### Verification Approach

DocDown is verified by its self-validation. The CI quality-checks job runs
`dotnet docdown --validate --results artifacts/docdown-self-validation.trx`, which exercises the built-in test
suite (including round trips that parse generated documents and compare the extracted content) and records the
results for ReqStream.

### Test Environment

The CI quality-checks job (Ubuntu) with the tool restored from the tool manifest. The page-rendering tests of
the suite need a rendering engine and may be skipped; the requirement names only the parse round trips.

### Acceptance Criteria

- The self-validation step exits with code 0 and every named test passes.
- The requirement `TestResults-OTS-DocDown-Extract` is linked to its named tests in the ReqStream trace matrix.

### Test Scenarios

**PDF extraction**: DocDown shall extract the content of a PDF document. This scenario is confirmed by
`pdf.parseRoundTrip`.

**Word extraction**: DocDown shall extract the content of a Word document. This scenario is confirmed by
`word.openxml.parseRoundTrip`.

**Excel extraction**: DocDown shall extract the content of an Excel workbook. This scenario is confirmed by
`excel.openxml.parseRoundTrip`.

**PowerPoint extraction**: DocDown shall extract the content of a PowerPoint presentation. This scenario is
confirmed by `powerpoint.openxml.parseRoundTrip`.
