---
name: tamarind-bio
description: "How to call TamarindBioAgent's tools to read tools, jobs and results."
---

# Calling TamarindBioAgent

This skill says how to call the TamarindBioAgent extension's tools. For the method itself, use the BAAM skill `structural-biology`.

## Tools

- `tamarind_status`: shows which targets are configured, their routes and which settings are present. It never shows a value and makes no network call.
- `tamarind_get`: reads from a target. It sends `GET`, or `POST` on routes declared as reads, and is marked read only, so Biorouter's Smart approval runs it without asking.
- `tamarind_write`: changes data on a declared write route. It is marked destructive, so Biorouter asks you before every call.

## Targets

| Target | Base URL | Credential | Reads | Writes |
| --- | --- | --- | --- | --- |
| `tamarind` | `https://app.tamarind.bio/api` | `TAMARIND_API_KEY` (header) | GET `/**`, POST `/result`, POST `/validate-job`, POST `/estimate-job`, POST `/validate-assay`, POST `/estimate-assay`, POST `/jobs/search`, POST `/molecules/search`, POST `/pipelines/validate`, POST `/pipelines/estimate` | POST `/submit-job`, POST `/submit-batch`, POST `/submit-pipeline`, POST `/run-pipeline`, POST `/pipelines/submit`, POST `/finetune`, POST `/submit-assay`, POST `/cancel-assay`, POST `/stop-job`, POST `/rerun-job`, DELETE `/delete-job` |

## Rules

- Call `tamarind_status` first. It shows which targets are configured and which
  settings are missing, without showing any value.
- Pass `path` relative to the target's base URL, for example `/tools`. Put
  query values in `query`, not in the path.
- A full URL is accepted only on the target's own host. The extension refuses any
  other host, so do not try to reach other services through it.
- Never put a credential in a tool argument. The extension attaches it.
- `tamarind_write` changes data. Use it only for what the person asked for; Biorouter asks them to approve every call.
