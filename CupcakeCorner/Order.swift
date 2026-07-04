//
//  Order.swift
//  CupcakeCorner
//

import SwiftUI

@Observable
class Order: Codable {
    enum CodingKeys: String, CodingKey {
        case _type = "type"
        case _quantity = "quantity"
        case _specialRequestEnabled = "specialRequestEnabled"
        case _extraFrosting = "extraFrosting"
        case _addSprinkles = "addSprinkles"
        case _name = "name"
        case _city = "city"
        case _streetAddress = "streetAddress"
        case _zip = "zip"
    }
    static let types = ["Vanilla", "Strawberry", "Chocolate", "Rainbow"]
    var type = 0
    var quantity = 3
    
    var specialRequestEnabled = false {
        didSet {
            if specialRequestEnabled == false {
                extraFrosting = false
                addSprinkles = false
            }
        }
    }
    var extraFrosting = false
    var addSprinkles = false
    var name = ""
    var streetAddress = ""
    var city = ""
    var zip = ""

    private struct SavedAddress: Codable {
        var name: String
        var streetAddress: String
        var city: String
        var zip: String
    }

    private static let savedAddressKey = "savedDeliveryAddress"

    var isAddressEmpty: Bool {
        name.isEmpty && streetAddress.isEmpty && city.isEmpty && zip.isEmpty
    }

    func loadSavedAddressIfNeeded() {
        guard isAddressEmpty else { return }
        guard let data = UserDefaults.standard.data(forKey: Self.savedAddressKey),
              let saved = try? JSONDecoder().decode(SavedAddress.self, from: data) else { return }

        name = saved.name
        streetAddress = saved.streetAddress
        city = saved.city
        zip = saved.zip
    }

    func saveAddress() {
        guard isAddressEmpty == false else { return }

        let saved = SavedAddress(
            name: name,
            streetAddress: streetAddress,
            city: city,
            zip: zip
        )

        guard let data = try? JSONEncoder().encode(saved) else { return }
        UserDefaults.standard.set(data, forKey: Self.savedAddressKey)
    }

    var hasValidAddress: Bool {
        if zip.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty || city.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty || streetAddress.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty || name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            return false
        }
        return true
    }
    var cost: Decimal {
        // $2 per cake
        var cost = Decimal(quantity) * 2

        // complicated cakes cost more
        cost += Decimal(type) / 2

        // $1/cake for extra frosting
        if extraFrosting {
            cost += Decimal(quantity)
        }

        // $0.50/cake for sprinkles
        if addSprinkles {
            cost += Decimal(quantity) / 2
        }

        return cost
    }
}
