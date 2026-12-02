# Workspace guidelines

## Product
iPhone app, installed on the owner's own phone. Records expenses by Siri voice command (amount, tip, category), categorizes each one (food, gas, bills, ...), shows totals per category, filters by date or date range, allows edit/delete, and categorizes expenses from receipt photos. Single user, single repo.

## Naming
No enforced convention and no evidence in the repo (2 free-form commits, 0 PRs), so the team chose: branch `feature/{key}-{slug}`, commit `{type}({scope}): {summary} [{key}]` (Conventional Commits with the Linear key BUS-N), PR title `{key}: {title}`. Scope is the repo alias `app`.

## Design
Tickets with UI scope need an approved mockup (`/arkitect:mockup <id>`) before they are `ready`. Mockups are HTML at iPhone size (390x844).

## Local checks
_Proposal, unconfirmed:_ none exist yet. Define the build/test command (for example `xcodebuild test`) when the Xcode project is created.
