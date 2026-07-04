//
//  CheckOutView.swift
//  CupcakeCorner
//

import SwiftUI

struct CheckOutView: View {
    var order: Order

    @State private var confirmationMessage = ""
    @State private var showingConfirmation = false
    @State private var errorMessage = ""
    @State private var showingError = false
    @State private var isPlacingOrder = false

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                AsyncImage(url: URL(string: "https://hws.dev/img/cupcakes@3x.jpg"), scale: 3) { image in
                    image
                        .resizable()
                        .scaledToFit()
                } placeholder: {
                    ProgressView()
                }
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .frame(maxHeight: 220)

                Text("Total: \(order.cost, format: .currency(code: "USD"))")
                    .font(.title2.weight(.semibold))

                Button {
                    Task {
                        await placeOrder()
                    }
                } label: {
                    Group {
                        if isPlacingOrder {
                            ProgressView()
                                .tint(.white)
                        } else {
                            Text("Place order")
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                }
                .buttonStyle(.borderedProminent)
                .disabled(isPlacingOrder)
            }
            .padding()
        }
        .cupcakeScreen()
        .scrollBounceBehavior(.basedOnSize)
        .navigationTitle("Checkout")
        .navigationBarTitleDisplayMode(.inline)
        .alert("Thank you!", isPresented: $showingConfirmation) {
            Button("OK") {}
        } message: {
            Text(confirmationMessage)
        }
        .alert("Order failed", isPresented: $showingError) {
            Button("OK") {}
        } message: {
            Text(errorMessage)
        }
    }

    private struct HttpBinResponse: Codable {
        let json: Order
    }

    func placeOrder() async {
        isPlacingOrder = true
        defer { isPlacingOrder = false }

        guard let encoded = try? JSONEncoder().encode(order) else {
            await showError("Could not prepare your order.")
            return
        }

        // ReqRes now requires an API key; httpbin echoes posted JSON for free.
        let url = URL(string: "https://httpbin.org/post")!
        var request = URLRequest(url: url)
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpMethod = "POST"

        do {
            let (data, response) = try await URLSession.shared.upload(for: request, from: encoded)

            guard let httpResponse = response as? HTTPURLResponse,
                  (200...299).contains(httpResponse.statusCode) else {
                throw URLError(.badServerResponse)
            }

            let decodedOrder = try JSONDecoder().decode(HttpBinResponse.self, from: data).json
            confirmationMessage = "Your order for \(decodedOrder.quantity) x \(Order.types[decodedOrder.type].lowercased()) cupcakes is on the way!"
            showingConfirmation = true
        } catch {
            await showError("Could not place your order. Check your connection and try again.")
            confirmationMessage = "Checkout failed: \(error.localizedDescription)"
            showingConfirmation = true
        }
    }

    @MainActor
    private func showError(_ message: String) {
        errorMessage = message
        showingError = true
    }
}
