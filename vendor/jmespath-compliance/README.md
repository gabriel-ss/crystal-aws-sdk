# Vendored JMESPath compliance corpus

The 24 JSON files in this directory are the official JMESPath
compliance test suite — the same fixtures every conforming JMESPath
implementation runs against to prove the runtime honors the JMESPath
grammar, functions, and edge cases end-to-end.

## Upstream source

- Repository: https://github.com/jmespath/jmespath.test
- License: **MIT** (see `LICENSE` in this directory)
- Copyright: 2013 James Saryerwinnie

The fixtures were copied from the upstream `tests/` directory
verbatim; no modifications were applied. `spec/core/jmespath/compliance_spec.cr`
runs the corpus through this repo's parser and the interpreter in
`spec/support/jmespath/`, prints the number of cases per file, and lists
the cases that fail. Its `SKIPPED_FIXTURE_FILES` and `SKIPPED_CASES`
name what is left out.

## Refreshing

There is no build script — the corpus rarely changes. To sync with
upstream:

    curl -L https://github.com/jmespath/jmespath.test/archive/refs/heads/master.tar.gz \
      | tar -xz --strip-components=2 -C vendor/jmespath-compliance \
        --wildcards 'jmespath.test-master/tests/*.json'

Then update the skip lists in the spec if a new file or case needs it.
