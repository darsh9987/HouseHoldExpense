# Household Expense (Offline)

A simple Flutter app for tracking household expenses fully offline on Android and iOS.

## MVP features
- Add local expense entries (amount, category, date, note)
- View expenses by month
- Monthly total spend overview
- Per-category budget with progress indicator
- Local SQLite persistence (no account or network required)

## Tech stack
- Flutter
- Provider for state management
- SQLite (`sqflite`) for local storage

## Structure
- `lib/data` - database service and persistence
- `lib/models` - expense, category, budget models
- `lib/providers` - app state and business logic
- `lib/screens` - home and add-expense screens
- `lib/widgets` - reusable UI components

## Run
1. Install Flutter SDK.
2. Fetch packages:
   ```bash
   flutter pub get
   ```
3. Run app:
   ```bash
   flutter run
   ```

## Next improvements
- Edit expense flow from list
- Local export to CSV
- Recurring expense templates
- Optional local PIN lock
