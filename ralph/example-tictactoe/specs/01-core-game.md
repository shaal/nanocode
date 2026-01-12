# Core Game Logic Specification

## Overview

Implement the core Tic-Tac-Toe game logic that can be used by both server and client.

## Game State

The game state should be a simple data structure:

```javascript
{
  board: [null, null, null, null, null, null, null, null, null], // 9 cells, 0-8
  currentPlayer: 'X' | 'O',
  winner: null | 'X' | 'O' | 'draw',
  gameOver: boolean
}
```

Board positions:
```
 0 | 1 | 2
-----------
 3 | 4 | 5
-----------
 6 | 7 | 8
```

## Functions Required

### `createGame()`
- Returns a fresh game state
- X always goes first

### `makeMove(state, position, player)`
- Validates the move is legal
- Returns new state with move applied
- Updates currentPlayer
- Checks for winner/draw

### `checkWinner(board)`
- Returns 'X', 'O', 'draw', or null
- Winning combinations:
  - Rows: [0,1,2], [3,4,5], [6,7,8]
  - Cols: [0,3,6], [1,4,7], [2,5,8]
  - Diags: [0,4,8], [2,4,6]

### `isValidMove(state, position, player)`
- Position must be 0-8
- Cell must be empty
- Must be player's turn
- Game must not be over

## File Structure

```
src/
  game.js       # Core game logic (this spec)
```

## Testing

The game logic should be testable independently:

```javascript
import { createGame, makeMove, checkWinner } from './game.js';

const game = createGame();
// game.currentPlayer === 'X'
// game.board === [null, null, null, null, null, null, null, null, null]

const game2 = makeMove(game, 4, 'X'); // X plays center
// game2.board[4] === 'X'
// game2.currentPlayer === 'O'
```
