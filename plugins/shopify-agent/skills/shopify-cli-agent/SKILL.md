---
name: shopify-cli-agent
description: Work with Shopify CLI projects from Codex. Use when the user asks Codex to inspect, build, run, generate, validate, deploy, or troubleshoot Shopify apps, themes, Hydrogen storefronts, app extensions, checkout UI extensions, theme app extensions, Shopify Functions, stores, development themes, or any workflow involving the `shopify` command.
---

# Shopify CLI Agent

## First Checks

1. Inspect the project before running commands:
   - `rg --files -g "package.json" -g "shopify.*.toml" -g "*.toml" -g ".shopify*" -g "extensions/**" -g "app/**" -g "web/**"`
   - `git status --short --branch`
2. Identify the project kind:
   - App: `shopify.app.toml`, `extensions/`, Remix app files, or app package scripts.
   - Theme: `layout/theme.liquid`, `sections/`, `templates/`, `snippets/`, or theme package scripts.
   - Hydrogen: `hydrogen.config.*`, `app/routes`, Oxygen deployment config, or Hydrogen dependencies.
3. Check that Shopify CLI exists on the machine that will run commands:
   - `shopify version`
   - On Windows, prefer `npm.cmd` over `npm` when PowerShell blocks script execution.

## Command Safety

- Treat `shopify app deploy`, `shopify theme push --publish`, store mutations, and commands with delete/update confirmation flags as production-impacting. Ask before running them unless the user explicitly requested the exact action.
- Show the command first before running generators that create many files, such as `shopify app generate extension`, unless the user has already approved that workflow.
- Do not assume a store, organization, app, or theme ID. Read existing config or ask for the missing identifier.
- Avoid committing generated Shopify secrets, tokens, `.env` values, or `.shopify` state.

## Common Workflows

### Validate Environment

Run:

```powershell
node --version
git --version
npm.cmd --version
shopify version
```

If `shopify` is missing on the target PC, install it with:

```powershell
npm.cmd install -g @shopify/cli@latest
```

### Shopify App

Use these checks before edits:

```powershell
shopify app info
shopify app env show
```

Use project scripts when present in `package.json`. Otherwise use Shopify CLI directly:

```powershell
shopify app dev
shopify app build
```

For extensions, inspect `extensions/*/shopify.extension.toml` before changing generated files.

### Shopify Theme

Detect themes by Liquid folders and theme config. Prefer preview and check commands before push/publish:

```powershell
shopify theme check
shopify theme dev
```

Ask before:

```powershell
shopify theme push
shopify theme push --publish
```

### Hydrogen

Prefer package scripts for development and build. Check Hydrogen and Oxygen config before deploy:

```powershell
npm.cmd run dev
npm.cmd run build
```

## Editing Practices

- Follow the generated Shopify project structure. Keep app config, extension config, and package scripts aligned.
- For app extensions, keep TOML handles, extension targets, API versions, and generated entrypoints consistent.
- For themes, preserve Liquid schema JSON validity and avoid broad formatting churn across theme files.
- For Shopify Functions, run type generation or build scripts after schema or API version changes.

## Verification

Choose the lightest meaningful checks for the change:

- Config-only change: parse/read relevant TOML or JSON and run project lint if present.
- Theme change: `shopify theme check` when CLI is available.
- App or extension change: `shopify app build` or the package build script.
- Frontend change: run the app/theme dev server and inspect the UI when possible.

