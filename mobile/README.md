# TouristSafe NE Mobile App

Flutter mobile MVP with registration, digital ID QR, GPS tracking, safety score, geofence status, live map, trip screen, incident history, and panic alert.

## Run

1. Install Flutter.
2. From this folder run `flutter pub get`.
3. Start the backend on your PC at port 4000.
4. For Android emulator the API is already configured to `10.0.2.2:4000`.
5. For a physical phone, replace `10.0.2.2` in `lib/services/api.dart` and `lib/services/socket_service.dart` with your PC's LAN IP, e.g. `192.168.1.10`.
6. Run `flutter run`.

## Permissions

Location permission is requested when the home screen starts tracking.
