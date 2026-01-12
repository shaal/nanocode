# Operational Learnings - Tic-Tac-Toe

Project-specific patterns and learnings for the multiplayer Tic-Tac-Toe game.

## Project Architecture

```
example-tictactoe/
├── loop.sh              # Ralph loop script
├── PROMPT_plan.md       # Planning prompt
├── PROMPT_build.md      # Build prompt
├── AGENTS.md            # This file
├── IMPLEMENTATION_PLAN.md
├── specs/               # Feature specifications
│   ├── 01-core-game.md
│   ├── 02-websocket-server.md
│   ├── 03-web-frontend.md
│   └── 04-static-server.md
└── src/                 # Source code
    ├── game.js
    ├── server.js
    └── public/
        ├── index.html
        ├── styles.css
        └── app.js
```

## Tech Stack

- **Node.js** with ES modules (`"type": "module"` in package.json)
- **ws** package for WebSocket server
- **Vanilla JavaScript** for frontend (no frameworks)
- **No build tools** - pure static files

## Code Patterns

### ES Modules
```javascript
// Export
export function createGame() { ... }

// Import
import { createGame, makeMove } from './game.js';
```

### WebSocket Server Pattern
```javascript
import { WebSocketServer } from 'ws';
import { createServer } from 'http';

const server = createServer(handleRequest);
const wss = new WebSocketServer({ server });

wss.on('connection', (ws) => {
  ws.on('message', (data) => {
    const msg = JSON.parse(data);
    // Handle message
  });
});
```

### Client WebSocket Pattern
```javascript
const ws = new WebSocket(`ws://${location.host}`);

ws.onmessage = (e) => {
  const msg = JSON.parse(e.data);
  handleMessage(msg);
};

function send(type, payload = {}) {
  ws.send(JSON.stringify({ type, ...payload }));
}
```

## Testing Commands

```bash
# Syntax check
node --check src/game.js
node --check src/server.js

# Run server (timeout after 3s for testing)
cd src && timeout 3 node server.js || true

# Install dependencies
npm install
```

## Common Issues

### Issue: "Cannot find module"
**Solution**: Ensure `"type": "module"` in package.json and use `.js` extensions in imports.

### Issue: Port already in use
**Solution**: Use `PORT` env variable or check for existing processes.

### Issue: WebSocket connection failed
**Solution**: Ensure server is running and client connects to correct URL.

## Room ID Format

Use 6-character uppercase alphanumeric:
```javascript
Math.random().toString(36).substring(2, 8).toUpperCase()
// Example: "A1B2C3"
```

## Message Types Reference

| Client -> Server | Description |
|------------------|-------------|
| `create_room` | Create new game room |
| `join_room` | Join existing room |
| `make_move` | Make a game move |
| `rematch` | Request rematch |

| Server -> Client | Description |
|------------------|-------------|
| `room_created` | Room created successfully |
| `room_joined` | Joined room successfully |
| `opponent_joined` | Other player joined |
| `game_state` | Current game state |
| `error` | Error occurred |
| `opponent_disconnected` | Other player left |
