# WebSocket Server Specification

## Overview

A Node.js WebSocket server that manages multiplayer Tic-Tac-Toe games with room-based matchmaking and invite links.

## Dependencies

```json
{
  "dependencies": {
    "ws": "^8.0.0",
    "uuid": "^9.0.0"
  }
}
```

## Architecture

### Room System

Each game is a "room" with a unique ID:

```javascript
{
  roomId: "abc123",           // Short, shareable ID
  players: {
    X: websocket | null,       // First player (creator)
    O: websocket | null        // Second player (invited)
  },
  gameState: { ... },          // From game.js
  createdAt: timestamp
}
```

### Server State

```javascript
const rooms = new Map();       // roomId -> room
const playerRooms = new Map(); // websocket -> roomId
```

## WebSocket Messages

### Client -> Server

#### `create_room`
Create a new game room.
```json
{ "type": "create_room" }
```

#### `join_room`
Join an existing room by ID.
```json
{ "type": "join_room", "roomId": "abc123" }
```

#### `make_move`
Make a move in the current game.
```json
{ "type": "make_move", "position": 4 }
```

#### `rematch`
Request a rematch after game ends.
```json
{ "type": "rematch" }
```

### Server -> Client

#### `room_created`
Sent after successful room creation.
```json
{
  "type": "room_created",
  "roomId": "abc123",
  "player": "X"
}
```

#### `room_joined`
Sent when successfully joining a room.
```json
{
  "type": "room_joined",
  "roomId": "abc123",
  "player": "O"
}
```

#### `opponent_joined`
Sent to waiting player when opponent joins.
```json
{
  "type": "opponent_joined"
}
```

#### `game_state`
Broadcast after every move.
```json
{
  "type": "game_state",
  "board": [...],
  "currentPlayer": "X",
  "winner": null,
  "gameOver": false
}
```

#### `error`
Sent when an action fails.
```json
{
  "type": "error",
  "message": "Invalid move"
}
```

#### `opponent_disconnected`
Sent when opponent leaves.
```json
{
  "type": "opponent_disconnected"
}
```

## Room ID Generation

Use short, readable IDs (6 characters, alphanumeric):
```javascript
function generateRoomId() {
  return Math.random().toString(36).substring(2, 8).toUpperCase();
}
```

## Connection Lifecycle

1. Client connects via WebSocket
2. Client sends `create_room` or `join_room`
3. Server assigns player role (X or O)
4. Game begins when both players connected
5. Players take turns sending `make_move`
6. Server broadcasts `game_state` after each move
7. On disconnect, notify opponent

## Cleanup

- Remove empty rooms after both players disconnect
- Implement room timeout (e.g., 1 hour inactive)

## File Structure

```
src/
  server.js     # WebSocket server (this spec)
  game.js       # Core game logic
```

## Server Port

Use port 3001 (or PORT environment variable).
```javascript
const PORT = process.env.PORT || 3001;
```
