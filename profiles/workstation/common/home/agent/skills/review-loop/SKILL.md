---
name: review-loop
description: Run an iterative review-and-fix loop until the review passes or the round limit is reached. Do not use this skill unless the user explicitly asks to use it.
---

# Target

Review whatever the user specifies: uncommitted changes, a branch/commit diff, specific files, or the entire codebase. If unspecified, default to the current changes against the base branch/commit.

# Reviewer Model

Inherit the current model by default. If the user specifies a model or provider, use that for the review subagent.

# Criteria

- Check correctness, edge cases, regressions, API contracts, security, and adherence to project conventions, plus any user-specified criteria.
- Only substantive issues block approval; ignore style nitpicks unless explicitly requested.

# Workflow

1. Spawn a fresh read-only reviewer subagent with the goal, target, criteria, and (from round 2 onward) prior findings and their resolutions.
2. Verify the findings yourself to filter out false positives and non-blocking nitpicks.
3. Fix valid findings and re-run relevant checks.
4. Repeat from step 1 until there are no valid findings or 3 rounds have passed (unless another limit was given).
