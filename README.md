# Shopify Agent for Codex

A small Codex plugin that teaches Codex how to work inside Shopify app, theme, and Hydrogen projects.

This repo is meant to be built on one machine and used on another. The Shopify CLI does not need to be installed on this machine. Install Shopify CLI on the target development PC, then install this plugin there.

## What It Adds

- A `shopify-cli-agent` skill for Shopify CLI workflows.
- Guardrails for Shopify app, theme, extension, and Hydrogen projects.
- Windows-friendly command guidance, including `npm.cmd` when PowerShell blocks `npm.ps1`.
- A PowerShell installer that registers the plugin in a local Codex marketplace.

## Target PC Requirements

- Node.js 20.10 or newer
- Git 2.28 or newer
- Shopify CLI installed globally

Shopify's current install command is:

```powershell
npm.cmd install -g @shopify/cli@latest
```

Check it with:

```powershell
shopify version
```

## Install On The Shopify PC

Clone this repo, then run:

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

The installer copies the plugin to:

```text
%USERPROFILE%\plugins\shopify-agent
```

and registers it in:

```text
%USERPROFILE%\.agents\plugins\marketplace.json
```

Restart Codex after installing so it can discover the plugin.

## Useful First Prompts

```text
Use the Shopify agent to inspect this project and tell me whether it is a Shopify app, theme, or Hydrogen storefront.
```

```text
Use the Shopify agent to generate a Shopify app extension, but show me the command before running it.
```

```text
Use the Shopify agent to run the safe validation checks for this Shopify project.
```

