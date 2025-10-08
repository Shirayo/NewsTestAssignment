//
//  Color+Hex.swift
//  NewsTestAssignment
//
//  Created by Shirayo on 08/10/2025.
//


import SwiftUI

extension Color {
    init(hex: UInt, alpha: Double = 1.0) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xff) / 255,
            green: Double((hex >> 8) & 0xff) / 255,
            blue: Double(hex & 0xff) / 255,
            opacity: alpha
        )
    }

    func getUIColor() -> UIColor {
        return UIColor(self)
    }
}
