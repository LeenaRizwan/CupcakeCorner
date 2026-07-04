//
//  CupcakeTheme.swift
//  CupcakeCorner
//

import SwiftUI

enum CupcakeTheme {
    static let background = Color(red: 1, green: 0.97, blue: 0.94)
    static let accent = Color(red: 0.91, green: 0.45, blue: 0.55)
}

extension View {
    func cupcakeScreen() -> some View {
        self
            .background(CupcakeTheme.background)
            .scrollContentBackground(.hidden)
            .tint(CupcakeTheme.accent)
    }
}
