# Contributing

- **Layout.** The repository root is the package for ChatGPT, Codex, Microsoft's Agents Toolkit, Perplexity and Mistral: `plugin.json`, `mcp.json`, `skills/` and `assets/`. `claude/` is the Claude plugin: `claude/.claude-plugin/plugin.json` and `claude/.mcp.json`, plus copies of `skills/`, the icon, `README.md` and `LICENSE`. Claude's plugin directory scans every file in the folder it is given and refuses other hosts' files, such as the OpenAI sign-in block in `mcp.json`, so the Claude plugin has its own folder.
- **Editing skills.** Edit `skills/` at the root, then run `.github/sync-claude.sh` and commit the result. Don't edit `claude/skills/`, `claude/README.md`, `claude/LICENSE` or `claude/.claude-plugin/icon.png` by hand. CI fails if they differ from the root.
- **Marketplaces.** `.claude-plugin/marketplace.json` lists the Claude plugin at `./claude`. Codex and the ChatGPT desktop app read `.agents/plugins/marketplace.json`.
- **Names and versions.** Keep the plugin name, server key and version the same in every manifest; CI checks this. Raise `version` in both `plugin.json` and `claude/.claude-plugin/plugin.json` for every release, or installed copies won't update.
- **Claude directory.** The submission's plugin path is `claude`.
- **OpenAI upload.** Build the ZIP from an allowlist: `zip -r lexponent-openai.zip plugin.json mcp.json skills assets LICENSE`. Don't commit it.
