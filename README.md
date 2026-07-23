# slash-prompt

**Type rough. Prompt sharp.**

A tiny `/prompt` command for **Claude Code** and **Codex CLI** that takes whatever you typed in plain, messy, human language and turns it into a clear, structured prompt — **without ever changing what you meant** — then runs it.

```
/prompt fix the login thing its broken when user types wrong password it just hangs also add some test
```

becomes

```
Fix the login flow bug where entering an incorrect password causes the UI to
hang instead of showing an error.

Constraints:
- Do not change login behavior for correct passwords.

Expected output:
- The fix, plus tests covering the wrong-password path.
```

…and the agent immediately gets to work on the improved version. You see the rewritten prompt first, so you can interrupt if it's off.

## Why

LLM coding agents are only as good as the prompt they get. Most of us type fast, half-formed thoughts — and then burn tokens and time on back-and-forth. `slash-prompt` puts a zero-effort quality gate between your fingers and the model.

**The #1 rule, baked into the command:** the improved prompt must mean *exactly* what you meant. It never invents requirements, never drops your constraints, and if your prompt is genuinely ambiguous it **asks you** instead of guessing.

## Install

One line (installs for whichever of Claude Code / Codex you have):

```bash
curl -fsSL https://raw.githubusercontent.com/uditkaushish/slash-prompt/main/install.sh | bash
```

Or manually:

| Tool | Copy these files | To |
|------|-----------------|----|
| Claude Code | `claude-code/prompt.md`, `claude-code/prompt-review.md` | `~/.claude/commands/` |
| Codex CLI | `codex/prompt.md`, `codex/prompt-review.md` | `~/.codex/prompts/` |

For a single project (shared with your team via git), put the Claude Code files in `<repo>/.claude/commands/` instead.

Open a **new** session after installing.

## Usage

Two commands, same engine:

- **`/prompt <rough text>`** — improve the prompt, show it to you, then **execute it immediately**. The everyday command.
- **`/prompt-review <rough text>`** — improve the prompt and **stop**. You get a copy-paste-ready prompt to use anywhere (ChatGPT, Claude web, another session…), plus a short "what changed" list.

> Codex note: depending on your Codex version you may invoke these as `/prompts:prompt` / `/prompts:prompt-review`.

## Guarantees (how meaning is preserved)

The command file enforces four hard rules on the model:

1. **No meaning drift** — every constraint you stated survives, just worded clearly.
2. **No invented scope** — nothing added that you didn't say or clearly imply.
3. **Broken English is fine** — informal phrasing is treated as noise; intent is recovered, odd wordings aren't taken literally.
4. **Ask, don't guess** — if the prompt is ambiguous in a way that could change the outcome, it asks you up to 3 short questions instead of assuming. Minor readings it does choose are listed as explicit **Assumptions**, never hidden.

And because the improved prompt is always shown *before* execution, you are the final check.

## What it improves

- States the goal in one clear sentence
- Makes your implicit constraints explicit
- Adds structure (context / task / constraints / expected output) where it helps
- Makes the expected deliverable and success criteria explicit
- Cuts filler and contradictions — never information

## FAQ

**Does this work with any model?** Yes — it's a plain-markdown prompt template, so it works with whatever model your CLI is running.

**Does it cost extra tokens?** A little (the rewrite step), but it typically saves far more by avoiding wrong-direction work and clarification round-trips.

**Can I tweak the rules?** Absolutely — the commands are just markdown files. Edit them in `~/.claude/commands/` or `~/.codex/prompts/`.

**Similar projects?** Yes, a few good ones exist for Claude Code specifically — e.g. hook-based auto-improvers like [severity1/claude-code-prompt-improver](https://github.com/severity1/claude-code-prompt-improver) that rewrite *every* prompt. `slash-prompt` is deliberately opt-in (you decide when a prompt needs polish), cross-tool (Claude Code + Codex), and strict about meaning preservation.

## Uninstall

Delete the files:

```bash
rm -f ~/.claude/commands/prompt.md ~/.claude/commands/prompt-review.md \
      ~/.codex/prompts/prompt.md  ~/.codex/prompts/prompt-review.md
```

## License

MIT
