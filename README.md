# PinoySarsa Login: Flutter Navigation and Forms

A two-screen Flutter app built for the Week 15 lab activity (Flutter Navigation and Forms). It uses the PinoySarsa login design from my Figma wireframe.
The app checks the login input and opens a confirmation screen only when the input is valid.

## Screens and routes

| Screen | Route | What it does |
|---|---|---|
| Login | `/` | Email and password form with a Log In button |
| Confirmation | `/confirmation` | Shows "Login Successful" with the submitted email, plus a Back button |

Flow: **Login → Confirmation → Back to Login**

## Features

- Named routes registered in `MaterialApp` (`initialRoute: '/'`)
- `Navigator.pushNamed()` to open the confirmation screen and `Navigator.pop()` to go back
- `Form` with `GlobalKey<FormState>` and two `TextFormField` inputs
- `TextEditingController` objects for the entered email and password
- Route arguments (`LoginArgs` class) used to pass the data to the confirmation screen
- Flash messages (SnackBar): "Login successful!" or "Invalid login"

## Validation rules

| Field | Rule | Error message |
|---|---|---|
| Email | Not blank | Please enter your email. |
| Email | Has `@` and a domain such as `example.com` | Enter a valid email like name@example.com. |
| Password | Not blank | Please enter your password. |
| Password | At least 6 characters | Password must be at least 6 characters. |

Navigation happens only after every rule passes. If the input is invalid, the app stays on the Login screen and shows the error messages.
There is no backend, database or real login. The password is shown as dots on the confirmation screen.

## How to run

1. Install the Flutter SDK and open this folder in VS Code.
2. Run `flutter pub get`.
3. Run the app: `flutter run -d chrome` (or press F5 in VS Code).

## Project structure

```
lib/
  main.dart      # app, routes, LoginScreen, ConfirmationScreen, LoginArgs
pubspec.yaml
```

## Design reference

Figma: <paste your Figma link here>