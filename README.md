# Smart Tourist Safety Monitoring & Incident Response System

A working SIH-style MVP consisting of a Flutter tourist mobile app and Node.js/Express/Socket.IO backend.

## Features implemented
- Tourist registration/login
- Digital Tourist ID + QR code
- Hash-backed identity record ready for blockchain anchoring
- Live GPS location updates
- Geofence zone classification
- Safety score and risk state
- High-risk/restricted-zone alerts
- Panic button + incident creation
- Live map
- Trip/route UI
- Incident history
- Real-time Socket.IO events for future authority dashboard

## Architecture
Flutter → REST API / Socket.IO → Node.js → in-memory store

## Important demo note
The backend deliberately uses an in-memory store to make the prototype easy to run. For a production/SIH final deployment, replace it with PostgreSQL + PostGIS, add a proper identity provider, and anchor digital-ID hashes in a permissioned blockchain.
