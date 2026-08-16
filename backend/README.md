# Tourist Safety Backend

Node.js + Express + Socket.IO backend for the Smart Tourist Safety Monitoring system.

## Run

```bash
npm install
npm run dev
```

API: `http://localhost:4000`
Health: `GET /health`

The prototype uses an in-memory store so the demo starts immediately. For SIH productionization, replace the Maps with PostgreSQL/PostGIS and move identity proofs to a permissioned blockchain. The current digital ID uses a SHA-256 record hash as the blockchain-ready anchor.
