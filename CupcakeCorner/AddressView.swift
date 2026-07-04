//
//  AddressView.swift
//  CupcakeCorner
//

import SwiftUI

struct AddressView: View {
    @Bindable var order: Order

    var body: some View {
        Form {
            Section("Delivery address") {
                TextField("Name", text: $order.name)
                    .textContentType(.name)

                TextField("Street", text: $order.streetAddress)
                    .textContentType(.streetAddressLine1)

                TextField("City", text: $order.city)
                    .textContentType(.addressCity)

                TextField("ZIP code", text: $order.zip)
                    .keyboardType(.numberPad)
                    .textContentType(.postalCode)
            }

            Section {
                NavigationLink("Check out") {
                    CheckOutView(order: order)
                }
            } footer: {
                if order.hasValidAddress == false {
                    Text("Fill in every field to continue.")
                        .foregroundStyle(.secondary)
                }
            }
            .disabled(order.hasValidAddress == false)
        }
        .cupcakeScreen()
        .navigationTitle("Delivery")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            order.loadSavedAddressIfNeeded()
        }
        .onDisappear {
            order.saveAddress()
        }
    }
}
