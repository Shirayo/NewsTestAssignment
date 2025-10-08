//
//  AlertData.swift
//  NewsTestAssignment
//
//  Created by Shirayo on 08/10/2025.
//

import SwiftUI

struct AlertData {
    var title: LocalizedStringKey
    var message: LocalizedStringKey?
    var primaryButton: AlertButton?
    var secondaryButton: AlertButton?
}

struct AlertButton {
    var title: LocalizedStringKey
    var role: ButtonRole
    var action: () -> Void
}
