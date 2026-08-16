# TouristSafe — Full SIH MVP

## Modules
- Flutter tourist mobile app
- Node.js + Express API
- PostgreSQL + PostGIS spatial database
- React/Vite police & tourism dashboard
- Socket.IO real-time events
- FastAPI AI risk-analysis service
- Solidity blockchain identity registry

## Quick start with Docker
```bash
docker compose up
```
Dashboard: http://localhost:5173
Backend: http://localhost:4000/health
AI: http://localhost:8000/docs

Dashboard demo login:
admin@touristsafe.local
Admin@123

## Flutter
From `mobile` run `flutter pub get` then `flutter run`. Set API URL in `lib/services/api.dart` for your machine/device.

## Blockchain
The contract is in `blockchain/contracts/TouristIdentityRegistry.sol`. This project keeps personal data off-chain and anchors only an identity hash. For a production deployment, use a permissioned network and proper key management.

## Production checklist
- Replace demo admin credentials
- Add proper RBAC and OAuth/SSO
- Add encrypted secrets and managed PostgreSQL
- Connect AI service from backend with authentication
- Deploy the Solidity contract to a permissioned network
- Add FCM notifications and offline sync
- Add data retention/deletion policies and audit review
