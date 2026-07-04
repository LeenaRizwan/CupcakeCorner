# Cupcake Corner

A SwiftUI app for ordering cupcakes — pick a flavor, quantity, and extras, then enter delivery details and check out.

Built as part of the [100 Days of SwiftUI](https://www.hackingwithswift.com/100/swiftui) curriculum.

## Features

- Choose cake flavor, quantity (3–20), and optional extras (frosting, sprinkles)
- Delivery address form with validation
- Checkout with order total and network submission

## Requirements

- Xcode 16+
- iOS 18+

## Getting started

1. Open `CupcakeCorner.xcodeproj` in Xcode.
2. Select a simulator or device.
3. Run the app (⌘R).

## Project structure

| File | Purpose |
|------|---------|
| `Order.swift` | Order model and pricing |
| `ContentView.swift` | Main order screen |
| `AddressView.swift` | Delivery details |
| `CheckOutView.swift` | Checkout and order submission |
| `CupcakeTheme.swift` | App colors and styling |

## Notes

Checkout sends orders to [httpbin.org](https://httpbin.org) for testing — it echoes your order JSON back over the network, no API key needed.
