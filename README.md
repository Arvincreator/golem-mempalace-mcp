# golem-mempalace-mcp

Standalone MemPalace MCP package for Project Golem users.

This repository provides:

- `mempalace` MCP server (`mempalace.mcp_server`)
- dependency list (`requirements.txt`)
- one-command local install script
- ready-to-copy Dashboard MCP settings

## 1) Install

```bash
git clone <YOUR_REPO_URL> golem-mempalace-mcp
cd golem-mempalace-mcp
chmod +x install.sh
./install.sh
```

After install, your runtime python will be:

```bash
./.venv/bin/python
```

## 2) Add to Golem Dashboard (`/dashboard/mcp`)

Use these values in **Add Server**:

- Name: `mempalace`
- Command: `python3`
- Arguments: `-m mempalace.mcp_server`
- Environment Variables:
  - `PATH=<ABS_PATH_TO_REPO>/.venv/bin:/usr/bin:/bin`
  - `PYTHONPATH=<ABS_PATH_TO_REPO>`
- Enable: checked

`<ABS_PATH_TO_REPO>` means your local absolute path, for example:

`/Users/yourname/projects/golem-mempalace-mcp`

## 3) Verify

1. Click `Test` for the `mempalace` server.
2. Click `Inject MCP`.
3. Ask Golem to call `mempalace_status`.

## 4) Optional sample config

See `mcp-servers.example.json` for a ready template.

