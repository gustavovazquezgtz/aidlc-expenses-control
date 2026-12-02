# Client policy

Personal project (iPhone expense tracker). Extra rules on top of the Arkus organization baseline.

- **[CLIENT-DATA-001]** MUST — Expense data and receipt photos never leave the user's device (or the user's own iCloud). No third-party AI, OCR, analytics, or crash-reporting APIs. Receipt OCR and categorization run on-device (for example Apple Vision / Core ML). _(tightens ORG-DATA-001)_
- **[CLIENT-SEC-001]** MUST — No API keys, tokens, or signing credentials in the repo; Apple signing material stays in the developer's keychain. _(tightens ORG-SEC-001)_
- **[CLIENT-REV-001]** MUST — Every PR gets `/arkitect:review` before a human reviewer is requested. _(tightens ORG-REV-002)_
