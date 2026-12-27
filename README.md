# UEFN & Verse Architect (`uefn-verse-architect`)

A production-focused AI agent skill (`SKILL.md`) and collection of modular Verse programming patterns for **Unreal Editor for Fortnite (UEFN)**.

Designed for **Codex CLI, Claude Code, Cursor**, and other AI-powered coding tools.

This project establishes strict Verse syntax rules, verified API usage, safe concurrency patterns, and reliable UEFN device lifecycle architecture to help AI agents generate maintainable, compiler-compatible Verse code.

---

## Key Features

- **Verse Syntax Guardrails:** Enforces correct Verse comments, variable declarations, reassignment using `set`, failable expressions, and failure contexts.
- **API Accuracy:** Encourages verification against official Epic documentation instead of inventing device classes, functions, events, or API signatures.
- **Safe Concurrency Patterns:** Provides guidance for `<suspends>`, `spawn`, `race`, `sync`, and structured asynchronous execution.
- **Player Lifecycle Management:** Includes patterns for handling player joins, departures, existing players, and player-specific state.
- **Device Architecture:** Establishes reusable `creative_device` patterns, editable properties, event subscriptions, and modular gameplay logic.
- **Debugging Standards:** Encourages root-cause analysis, minimal changes, and preservation of existing functionality.
- **UEFN Integration:** Explains the editor configuration required to connect Verse code with actual Fortnite devices.

---

## Installation

### Claude Code

Create a skill directory:

```bash
mkdir -p ~/.claude/skills/uefn-verse-architect
```

Copy `SKILL.md` into:

```text
~/.claude/skills/uefn-verse-architect/SKILL.md
```

Alternatively, download it directly from your repository:

```bash
curl -L "https://raw.githubusercontent.com/USERNAME/REPOSITORY/main/SKILL.md" \
-o ~/.claude/skills/uefn-verse-architect/SKILL.md
```

Replace `USERNAME` and `REPOSITORY` with your actual GitHub username and repository name.

### Codex CLI

Place the skill inside your project:

```text
.codex/
└── skills/
    └── uefn-verse-architect/
        └── SKILL.md
```

Alternatively, use a repository-level `AGENTS.md` to reference the skill.

### Cursor

Place the skill in your repository:

```text
.cursor/
└── rules/
    └── uefn-verse-architect.mdc
```

Adapt the Markdown instructions to Cursor's project-rule format.

---

## Repository Structure

```text
uefn-verse-architect/
│
├── SKILL.md
│
├── examples/
│   └── player_manager.verse
│
├── LICENSE
│
└── README.md
```

### Core Files

- `SKILL.md` — Core Verse syntax rules, API verification requirements, concurrency guidelines, and UEFN development standards.
- `examples/player_manager.verse` — Example `creative_device` implementing player lifecycle tracking and score management.
- `LICENSE` — MIT License.

---

## Development Principles

This project follows several core engineering principles:

1. Correct Verse syntax takes priority over code brevity.
2. Official Epic documentation is the primary API reference.
3. Never fabricate Verse functions, device events, or API signatures.
4. Preserve existing gameplay functionality when debugging.
5. Handle failable expressions and asynchronous operations correctly.
6. Keep player-specific state synchronized with player lifecycle events.
7. Explain required UEFN editor configuration.
8. Never claim successful compilation without actual compiler verification.

---

## Official Documentation

- [Verse Language Documentation](https://dev.epicgames.com/documentation/en-us/uefn/verse-language-reference)
- [Verse API Reference](https://dev.epicgames.com/documentation/en-us/uefn/verse-api)
- [Creating Your Own Device in Verse](https://dev.epicgames.com/documentation/en-us/uefn/create-your-own-device-in-verse)

---

## Contributing

Contributions, bug reports, documentation improvements, and additional Verse utility examples are welcome.

Before submitting changes:

- Verify Verse syntax.
- Check API compatibility.
- Test examples in UEFN where possible.
- Document any required editor configuration.
- Avoid introducing unverified API assumptions.

Feel free to open an issue or submit a pull request.

---

## License

Released under the [MIT License](LICENSE).

---

**Built for reliable UEFN development. Designed to make AI-generated Verse code more accurate, maintainable, and easier to debug.**
