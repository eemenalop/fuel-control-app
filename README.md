# Fuel Control App

A simple Flutter app to track and manage your fuel card balance and expenses.

## What it does

This app helps you control your monthly fuel card allowance by:
- Tracking your current balance in real-time
- Recording fuel purchases with details (amount, gallons, fuel type, gas station)
- Automatically renewing your balance on a specific day each month
- Viewing your complete transaction history
- Editing or deleting transactions when needed

Perfect for employees who receive a monthly fuel card allowance and want to keep track of their spending.

---

## Features

- **Card Setup**: Create your card with a base amount and renewal day
- **Add Expenses**: Record fuel purchases with amount, gallons, fuel type, and gas station
- **Manual Refills**: Add extra money to your card if needed
- **View Balance**: See your current balance and how much you've used
- **Transaction History**: View all your expenses and refills
- **Edit & Delete**: Modify or remove transactions
- **Custom Dates**: Select the date and time for each transaction
- **Auto-Renewal**: Your balance automatically renews on your chosen day each month
- **Offline Storage**: All data saved locally on your device

---

## Installation

### Requirements
- Flutter 3.0 or higher
- Android Studio (for Android)
- Xcode (for iOS, Mac only)

### Steps

1. **Install Flutter**
   
   Follow the official guide: https://docs.flutter.dev/get-started/install

2. **Clone this project**
   ```bash
   git clone https://github.com/yourusername/fuel-control-app.git
   cd fuel-control-app
   ```

3. **Install dependencies**
   ```bash
   flutter pub get
   ```

4. **Connect your phone or start an emulator**
   
   Enable USB debugging on your Android phone, or start an Android/iOS emulator

5. **Run the app**
   ```bash
   flutter run
   ```

---

## How to use

1. **First time**: Create your fuel card by entering:
   - Card name
   - Base amount (e.g., 10000)
   - Renewal day (1-31)

2. **Add an expense**: Tap the "Add Expense" button and fill in:
   - Date and time
   - Amount spent
   - Gallons purchased
   - Fuel type (Regular/Premium/Diesel)
   - Gas station name (optional)
   - Notes (optional)

3. **View transactions**: Tap any transaction to see details, edit, or delete

4. **Track balance**: Your home screen shows:
   - Current balance
   - Used percentage
   - Days until renewal

---

## Tech Stack

- **Flutter** - Cross-platform mobile framework
- **SQLite** - Local database
- **Riverpod** - State management

---

## Coming Soon

- Low balance notifications
- Statistics and reports with charts
- Export data to Excel
- Dark mode

---

## License

MIT License - Feel free to use this project for personal or commercial purposes.
