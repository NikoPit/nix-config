---
name: rust
description: Instructions for working with Rust. Use this skill for any task involving Rust.
---

# Tests

- Never create a `tests.rs` file specificly for tests, put them in the files responsible for it. If a test cross module bounderies, put it in `mod.rs` or `lib.rs`.

# API changes

- When changing a Rust API, update the existing function and its callers. Do not keep the old function as a compatibility wrapper or add a parallel `*_with_*` function unless the user explicitly requests compatibility or an external API contract requires it.

# Types and documentation

- Add documentation when names and types do not convey enough information about behavior. Explain ambiguous return values, such as what each boolean value means, and any obligations on the caller.
- Use newtypes when they make a value's meaning or invariants clearer, or prevent mixing up values with the same underlying type.

# Crate usage

- Use existing crates whenever possible, and do not reimplement functionality that a crate already provides.
- Use the latest version of a crate when adding new crates.
- In `Cargo.toml`, specify crate versions only up to and including the first nonzero component, as in `foo = "3"` or `foo = "0.3"`.

# Workspace layout

This applies only to a project with multiple crates, that is, an actual workspace. A project with a single crate uses the regular layout instead: `Cargo.toml` and `src/` at the repository root.

- Place each package directory directly under the workspace root.
- Name the primary entry package's directory `main/`.
- Use the package name without the project prefix for other directories.
  For example, put the `foo-bar` package in `bar/`.
