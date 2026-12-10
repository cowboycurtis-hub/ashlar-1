# Plan. Explore. Learn.
## A New Operating System for Software Quality

Software quality still runs on a model that fragments insight and slows delivery. Critical signals stay scattered across teams, tools, and conversations while deterministic testing forces testers to wait for clear expected behaviors before they can confidently move.

We’re building a different approach.

**Project Ashlar** is a modern web platform connecting test strategy, exploratory execution, and intelligent analysis in one system helping leadership teams focus investment on the highest-risk areas, improve decision quality, and build a clearer view of product state over time.


## Project Structure

```
├── client/              # React frontend
    ├── src/
        ├── components/
            ├── Footer.tsx
            ├── Nav.tsx
│   │   ├── App.tsx
    ├── App.css
│   │   ├── main.tsx
│   │   └── index.css
│   ├── public/
│   ├── vite.config.ts
│   └── package.json
├── server/              # Node.js Express backend
│   ├── src/
        ├── init-db.ts
│   │   ├── server.ts
│   │   └── db.ts
│   ├── tsconfig.json
│   └── package.json
└── package.json         # Root monorepo config
```

## Prerequisites

- Node.js 18.x or higher
- npm 9.x or higher
- PostgreSQL 12 or higher

## Installation

1. Install root dependencies:
```bash
npm install
```

2. Install workspace dependencies:
```bash
npm run install:all
```

## Configuration

### Environment Variables

Update `.env` files in both `client/` and `server/` directories:

**server/.env**:
```
DB_HOST=localhost
DB_USER=postgres
DB_PASSWORD=your_password
DB_NAME=ashlar_db
DB_PORT=5432
PORT=3000
```

**client/.env**:
```
REACT_APP_API_URL=http://localhost:3000/api
```

Initialize the PostgreSQL database and tables:
```bash
npm --prefix server run init-db
```

The configured PostgreSQL user must have permission to create databases.

## Development

Run both frontend and backend simultaneously:
```bash
npm run dev
```

Or run them separately:
```bash
npm run client      # React dev server on http://localhost:5173
npm run server      # Express server on http://localhost:3000
```

## Product planning

On the Products page, select a product to make it the active product for planning. The selection is remembered in browser `sessionStorage` while the tab session is active. On the Planning Tools page, add attributes and components to that product; those lists are also kept in `sessionStorage` and are stored separately for each product. They are browser-session data and are not saved to the database.

## Building

Build both applications:
```bash
npm run build
```

## API Endpoints

- `GET /api/health` - Health check endpoint
- `GET /api/data` - Example data endpoint

## Technologies

- **Frontend**: React 18, TypeScript, Vite
- **Backend**: Express, TypeScript, Node.js
- **Database**: PostgreSQL
- **Tools**: npm workspaces, Concurrently

## License

MIT
