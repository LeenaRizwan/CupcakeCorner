//
//  ContentView.swift
//  CupcakeCorner
//

import SwiftUI

struct ContentView: View {
    @State private var order = Order()

    var body: some View {
        NavigationStack {
            Form {
                Section("Your order") {
                    Picker("Flavor", selection: $order.type) {
                        ForEach(Order.types.indices, id: \.self) { index in
                            Text(Order.types[index])
                        }
                    }

                    Stepper("Quantity: \(order.quantity)", value: $order.quantity, in: 3...20)
                }

                Section("Extras") {
                    Toggle("Special requests", isOn: $order.specialRequestEnabled.animation())

                    if order.specialRequestEnabled {
                        Toggle("Extra frosting", isOn: $order.extraFrosting)
                        Toggle("Sprinkles", isOn: $order.addSprinkles)
                    }
                }

                Section {
                    NavigationLink("Delivery details") {
                        AddressView(order: order)
                    }
                } footer: {
                    Text("Minimum order is 3 cupcakes.")
                        .foregroundStyle(.secondary)
                }
            }
            .cupcakeScreen()
            .navigationTitle("Cupcake Corner")
        }
    }
}
