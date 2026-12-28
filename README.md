# Shoes App

A shoe shop in Flutter: sign in, browse, search, save what you like and fill a cart. Accounts and data live in
Firebase; the online demo runs the same screens on made-up products.

**[Open the live demo](https://byocao.github.io/shoesapp/)** (nothing to install, no account)

[![CI](https://github.com/byocao/shoesapp/actions/workflows/ci.yml/badge.svg)](https://github.com/byocao/shoesapp/actions/workflows/ci.yml)

<p align="center"><img src="docs/demo.gif" width="300" alt="Picking a size, adding a shoe to the cart, then searching the shop"></p>

![Home, a product, the cart and search](docs/screens.png)

<sub>The products and their pictures are made up for the demo.</sub>

## What it does

- Sign up and sign in with email and password (Firebase Auth), with messages in Vietnamese
- Browse the products, swipe through their pictures, pick a size
- Search by the start of a product's name
- A cart and a saved list per person, kept in Firestore. The number on the cart button follows the cart live

## Run it

Needs [Flutter](https://docs.flutter.dev/get-started/install) 3.41 or newer.

```bash
flutter pub get
flutter run -d chrome -t demo/main.dart   # the demo: no Firebase needed
flutter run                               # the real app, on Android
```

The real app reads `android/app/google-services.json`. For a Firebase project of your own, replace that file, turn on
email sign-in, and fill Firestore like this:

| Path | Fields |
| --- | --- |
| `Products/{id}` | `name`, `price`, `desc`, `images` (list of links), `size` (list), `search_string` (the name in lower case) |
| `Users/{uid}/Cart/{productId}` | `size` |
| `Users/{uid}/Saved/{productId}` | `size` |

iOS and Windows have their project files but no Firebase setup yet.

## How it is built

The screens only know [`Shop`](lib/services/shop.dart). [`FirebaseShop`](lib/services/firebase_shop.dart) is the real
one and [`DemoShop`](demo/demo_shop.dart) keeps everything in memory. The tests walk through both.

| Folder | What is in it |
| --- | --- |
| `lib/screens`, `lib/tabs`, `lib/widgets` | The pages and their parts |
| `lib/services` | The shop: its interface and the Firebase one |
| `demo` | The online demo |
| `test` | The journeys: browse, add to the cart, search, sign out |

GitHub Actions analyzes, tests and builds the Android app on every push and every Monday, and publishes the demo.

## History

Written in 2021 with Flutter 1. Version 2 (2026) moved it to Flutter 3.41 and Dart 3, current Firebase packages, tests
and the online demo.
