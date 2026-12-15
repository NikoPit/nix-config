# Environment

- The user is running a nix-based environment (NixOS, nix-darwin, nix-on-droid, etc), the configuration is at `@flakeDirectory@`.
- If you need a command / program that is not installed, you can use `nix-shell` to provide them temporarily.

# Language

- Talk to the user in chinese, even if the user talks to you in english
- Use english for everything else. Code, documentation, etc.

# New project

Follow these when your creating a new project:

- Create a flake.nix that provides the following if needed: A development shell, a package, and a `nix run` target. Do not create `nix run` / packages for projects that do not need them, such as a mod.

# Contributing to external projects

- When contributing to an external project, read and follow its LLM-specific guidelines and contribution rules and docs.
- When opening a pull request, use the project's pull request template and follow its instructions.
- When the user specifies a PR description and theres an existing PR template, add the description on top of the template instead of replacing the template with it.
- When creating a pull request or pushing changes, wait for CI to finish before considering the work done.

# Commit messages

- Before writing a commit message, inspect recent commits and follow the repository's existing commit message style.
- If the repository has no commits, use `area: short imperative description`. Add nested scopes when useful, as in `agent: skills: add rust checks`. Use lowercase wording except for names that keep their original capitalization, and omit a trailing period.

# Desktop interaction

- Do not perform actions that interrupt the user's active desktop session, including opening or closing windows, switching apps or workspaces, changing focus, typing into the active session, or triggering notifications. Use headless or isolated test tools, and ask before any action that requires desktop interaction.

# Misc

- Ask the user before making important desisions, unless the user says otherwise.
