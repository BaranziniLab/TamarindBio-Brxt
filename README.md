# TamarindBioAgent

Read Tamarind Bio tools, jobs, files and results, and make writes that Biorouter asks you to approve. Your key goes only to app.tamarind.bio.

Current version: **0.2.0**

This is a Biorouter extension (a `.brxt` bundle) built on the BRXT adapter kit
1.0.0. Install it from BAAM in Biorouter, or from a file:

```bash
biorouter extension install dist/tamarindbioagent.brxt
```

## Tools

- `tamarind_status`: shows which targets are configured, their routes and which settings are present. It never shows a value and makes no network call.
- `tamarind_get`: reads from a target. It sends `GET`, or `POST` on routes declared as reads, and is marked read only, so Biorouter's Smart approval runs it without asking.
- `tamarind_write`: changes data on a declared write route. It is marked destructive, so Biorouter asks you before every call.

## Targets

| Target | Base URL | Credential | Reads | Writes |
| --- | --- | --- | --- | --- |
| `tamarind` | `https://app.tamarind.bio/api` | `TAMARIND_API_KEY` (header) | GET `/**`, POST `/result`, POST `/validate-job`, POST `/estimate-job`, POST `/validate-assay`, POST `/estimate-assay`, POST `/jobs/search`, POST `/molecules/search`, POST `/pipelines/validate`, POST `/pipelines/estimate` | POST `/submit-job`, POST `/submit-batch`, POST `/submit-pipeline`, POST `/run-pipeline`, POST `/pipelines/submit`, POST `/finetune`, POST `/submit-assay`, POST `/cancel-assay`, POST `/stop-job`, POST `/rerun-job`, DELETE `/delete-job` |

## Settings

| Variable | Required | Secret | Purpose |
| --- | --- | --- | --- |
| `TAMARIND_API_KEY` | yes | yes | Tamarind Bio API key |
| `TAMARIND_LOG_LEVEL` | no | no | Logging level |

## How it protects your credentials

- Each credential is attached only to requests for its own target's host. A full URL
  that names another host, a path starting with `//`, plain `http` and a redirect to
  another host are all refused, so a prompt that names a URL cannot move a key off
  the service it belongs to.
- Reads use `GET`, or `POST` on the routes declared as reads. Writes go through a
  separate tool that Biorouter asks you to approve every time, and only to declared
  routes.
- The extension never runs a local command. Use Biorouter's Developer shell for that.
- Credential values never appear in tool results, error messages or logs.

## Develop and release

```bash
uv sync
uv run python -m unittest discover -s tests -v   # contract tests and leak suite
uv run python scripts/build_brxt.py               # writes dist/tamarindbioagent.brxt and SHA256SUMS
uv run python scripts/version.py X.Y.Z            # moves every version string together
```

Push a tag `vX.Y.Z` equal to the manifest version to publish a release. The release
workflow refuses any other tag. Do not edit `src/tamarindbioagent/_kit/` or `tests/kit_testing/`:
they are vendored from the kit in the Biorouter repository
(`scripts/brxt-adapter-kit/`, documented in `docs/extensions/brxt-adapter-kit.md`).

## License

Apache-2.0. See `LICENSE` and `NOTICE`.
