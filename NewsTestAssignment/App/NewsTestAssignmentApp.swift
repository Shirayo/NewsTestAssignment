//
//  NewsTestAssignmentApp.swift
//  NewsTestAssignment
//
//  Created by Shirayo on 08/10/2025.
//

import SwiftUI
import Combine

@main
struct NewsTestAssignmentApp: App {
    @StateObject var alertManager: AlertManager = AlertManager()
     
    var body: some Scene {
        WindowGroup {
            MainView()
                .alert(
                    alertManager.alertData?.title ?? "",
                    isPresented: Binding(
                        get: { alertManager.alertData != nil },
                        set: { if !$0 { alertManager.alertData = nil } }
                    )
                ) {
                    if let primaryButton = alertManager.alertData?.primaryButton {
                        Button(primaryButton.title, role: primaryButton.role, action: primaryButton.action)
                    }
                    if let secondaryButton = alertManager.alertData?.secondaryButton {
                        Button(secondaryButton.title, role: secondaryButton.role, action: secondaryButton.action)
                    }
                } message: {
                    if let message = alertManager.alertData?.message {
                        Text(message)
                    }
                }
        }
        .environmentObject(alertManager)
    }
}
