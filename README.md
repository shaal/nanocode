# nanocode

Minimal Claude Code alternative. Single Python file, zero dependencies, ~250 lines.

Built using Claude Code, then used to build itself.

![screenshot](screenshot.png)

## Features

- Full agentic loop with tool use
- Tools: `read`, `write`, `edit`, `glob`, `grep`, `bash`
- Conversation history
- Colored terminal output

## Usage

```bash
export ANTHROPIC_API_KEY="your-key"
python nanocode.py
```

## Commands

- `/c` - Clear conversation
- `/q` or `exit` - Quit

## Tools

| Tool | Description |
|------|-------------|
| `read` | Read file with line numbers, offset/limit |
| `write` | Write content to file |
| `edit` | Replace string in file (must be unique) |
| `glob` | Find files by pattern, sorted by mtime |
| `grep` | Search files for regex |
| `bash` | Run shell command |

## Example

```
────────────────────────────────────────
❯ what files are here?
────────────────────────────────────────

⏺ Glob(**/*.py)
  ⎿  nanocode.py

⏺ There's one Python file: nanocode.py
```

---

# Ralph Wiggum Loop

The `ralph/` directory contains an implementation of the [Ralph Wiggum technique](https://github.com/ghuntley/how-to-ralph-wiggum) - an autonomous development loop that uses nanocode to iteratively build software.

## What is Ralph?

Ralph is a simple but powerful pattern for autonomous AI development:

```bash
while :; do cat PROMPT.md | nanocode ; done
```

Each iteration:
1. Loads fresh context from specification files
2. Agent completes ONE focused task
3. Updates the persistent implementation plan
4. Commits changes and exits
5. Loop restarts with cleared context

This creates focused, atomic work units with clean git history.

## How It Works

```
┌─────────────────┐     ┌─────────────────┐
│  Specifications │────▶│  Planning Mode  │
│    (specs/*.md) │     │  Analyze gaps   │
└─────────────────┘     └────────┬────────┘
                                 │
                                 ▼
                        ┌─────────────────┐
                        │ IMPLEMENTATION  │
                        │   PLAN.md       │◀──┐
                        └────────┬────────┘   │
                                 │            │
                                 ▼            │
                        ┌─────────────────┐   │
                        │  Build Mode     │   │
                        │  Pick 1 task    │───┘
                        │  Implement it   │
                        │  Commit & exit  │
                        └─────────────────┘
```

## Directory Structure

```
ralph/
├── loop.sh              # Main orchestration script
├── PROMPT_plan.md       # Planning mode instructions
├── PROMPT_build.md      # Build mode instructions
├── AGENTS.md            # Operational learnings
├── IMPLEMENTATION_PLAN.md  # Task tracking (persistent state)
├── specs/               # Your specifications
│   └── feature.md
└── src/                 # Generated source code
```

## Quick Start

```bash
cd ralph

# 1. Add your specifications to specs/
echo "# My Feature Spec" > specs/my-feature.md

# 2. Run planning mode to generate tasks
./loop.sh plan

# 3. Run build mode to start building
./loop.sh build

# Or limit iterations
RALPH_MAX_LOOPS=5 ./loop.sh build
```

## Environment Variables

| Variable | Default | Description |
|----------|---------|-------------|
| `ANTHROPIC_API_KEY` | (required) | Your Anthropic API key |
| `RALPH_MAX_LOOPS` | unlimited | Maximum loop iterations |
| `RALPH_DELAY` | 2 | Seconds between iterations |

---

# Example: Multiplayer Tic-Tac-Toe

The `ralph/example-tictactoe/` directory demonstrates how to use Ralph to build a complete multiplayer game.

## Features

- Real-time WebSocket gameplay
- Room-based matchmaking with invite links
- Play across different browsers
- Clean, responsive UI

## How to Run

```bash
cd ralph/example-tictactoe

# 1. Generate the implementation plan
./loop.sh plan

# 2. Let Ralph build the game
./loop.sh build

# 3. Once built, install dependencies and run
npm install
npm start

# 4. Open http://localhost:3001 in your browser
```

## What Gets Built

Ralph reads the specifications in `specs/` and builds:

- **game.js** - Core game logic (win detection, move validation)
- **server.js** - WebSocket server with room management
- **public/index.html** - Game interface
- **public/styles.css** - Responsive styling
- **public/app.js** - Client-side WebSocket handling

## Playing the Game

1. Open the game in a browser
2. Click "Create New Game"
3. Copy the invite link
4. Share with a friend (or open in another browser)
5. Play!

## Customizing

Edit the specs to change the game:

- `01-core-game.md` - Game rules and logic
- `02-websocket-server.md` - Server protocol
- `03-web-frontend.md` - UI design
- `04-static-server.md` - File serving

---

## License

MIT
