# Static File Server Specification

## Overview

The WebSocket server should also serve static files for the frontend.

## Implementation

Integrate static file serving into the existing server.js:

```javascript
import { createServer } from 'http';
import { readFile } from 'fs/promises';
import { join, extname } from 'path';

const MIME_TYPES = {
  '.html': 'text/html',
  '.css': 'text/css',
  '.js': 'application/javascript',
  '.json': 'application/json',
  '.png': 'image/png',
  '.ico': 'image/x-icon'
};

const httpServer = createServer(async (req, res) => {
  // Serve static files from public/
});
```

## Routes

| Path | File |
|------|------|
| `/` | `public/index.html` |
| `/styles.css` | `public/styles.css` |
| `/app.js` | `public/app.js` |
| Other | 404 |

## WebSocket Upgrade

The same HTTP server handles WebSocket upgrades:

```javascript
import { WebSocketServer } from 'ws';

const wss = new WebSocketServer({ server: httpServer });
```

## Security Headers

Add basic security headers:
```javascript
res.setHeader('X-Content-Type-Options', 'nosniff');
res.setHeader('X-Frame-Options', 'DENY');
```

## Error Handling

- 404 for missing files
- 500 for server errors
- Log errors to console

## Development

For development, the server should:
- Log requests to console
- Not cache files (fresh on each request)
