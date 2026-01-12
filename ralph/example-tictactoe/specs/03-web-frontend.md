# Web Frontend Specification

## Overview

A simple HTML/CSS/JavaScript frontend for playing Tic-Tac-Toe in the browser with invite link functionality.

## No Build Tools Required

Pure vanilla JavaScript - no React, no bundlers, just static files served by the Node.js server.

## Pages/Views

### Home View
- "Create New Game" button
- "Join Game" input field + button
- Simple, clean design

### Waiting View (after creating game)
- Shows shareable invite link
- "Copy Link" button
- "Waiting for opponent..." message
- Room ID displayed prominently

### Game View
- 3x3 game board
- Current turn indicator
- Player role indicator (You are X/O)
- Game status (waiting, your turn, opponent's turn, winner, draw)

### Game Over View
- Winner announcement or draw
- "Play Again" button (rematch)
- "New Game" button

## URL Structure

```
/                     # Home
/?room=ABC123         # Direct link to join room
```

When visiting with `?room=` parameter, auto-show join confirmation.

## UI Components

### Game Board

```html
<div class="board">
  <div class="cell" data-position="0"></div>
  <div class="cell" data-position="1"></div>
  <!-- ... 9 cells total -->
</div>
```

### Styling

- Responsive (works on mobile)
- Clean, minimal design
- Clear visual feedback for:
  - Clickable cells (hover state)
  - Current player's turn
  - Winning line highlight
  - Disabled cells when not your turn

### Colors

- X: Blue (#3B82F6)
- O: Red (#EF4444)
- Board lines: Gray (#374151)
- Background: Near-white (#F9FAFB)
- Winning cells: Highlighted with player color

## Invite Link Functionality

### Creating a Game
1. Click "Create New Game"
2. WebSocket sends `create_room`
3. Receive `room_created` with roomId
4. Display invite link: `{origin}/?room={roomId}`
5. Copy button uses `navigator.clipboard.writeText()`

### Joining a Game
1. From URL with `?room=` parameter, or
2. Manual entry in join field
3. WebSocket sends `join_room`
4. Receive `room_joined` on success
5. Game begins

## WebSocket Connection

```javascript
const ws = new WebSocket('ws://localhost:3001');

ws.onmessage = (event) => {
  const msg = JSON.parse(event.data);
  handleMessage(msg);
};

function send(type, data = {}) {
  ws.send(JSON.stringify({ type, ...data }));
}
```

## State Management

Simple state object:
```javascript
const state = {
  view: 'home' | 'waiting' | 'game' | 'gameover',
  roomId: null,
  player: null,        // 'X' or 'O'
  board: [...],
  currentPlayer: null,
  winner: null,
  connected: false
};
```

## File Structure

```
src/
  public/
    index.html    # Main HTML file
    styles.css    # Styles
    app.js        # Client-side JavaScript
  server.js       # Serves static files + WebSocket
```

## Mobile Responsiveness

```css
.board {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  max-width: 300px;
  margin: 0 auto;
}

.cell {
  aspect-ratio: 1;
  /* ... */
}
```

## Accessibility

- Keyboard navigable (Tab through cells)
- Screen reader announcements for game state
- Sufficient color contrast
- Focus indicators

## Error Handling

- Connection lost: Show reconnect message
- Invalid room: Show error, return to home
- Move failed: Show brief error toast
