//
//  AlertManager.swift
//  NewsTestAssignment
//
//  Created by Shirayo on 08/10/2025.
//


import SwiftUI
import Combine

class AlertManager: ObservableObject {
    @Published var isPresented: Bool = false
    @Published var alertData: AlertData? {
        didSet {
            isPresented = alertData != nil
        }
    }
    
    func showAlert(_ data: AlertData) {
        alertData = data
    }
}

extension AlertManager {
    func showSomethingWentWrongAlert() {
        alertData = AlertData(
            title: "Something Went Wrong",
            secondaryButton: AlertButton(title: "Ok", role: .cancel, action: {})
        )
    }
    
    func showNoInternetConnectionAlert() {
        alertData = AlertData(
            title: "No Internet Connection",
            secondaryButton: AlertButton(title: "Ok", role: .cancel, action: {})
        )
    }
    
    func openUnblockAlert(action: @escaping () -> Void) {
        alertData = AlertData(
            title: "Do you want to unblock?",
            message: "Confirm to unblock this news source",
            primaryButton: AlertButton(title: "Unblock", role: .destructive, action: action),
            secondaryButton: AlertButton(title: "Cancel", role: .cancel, action: {})
        )
    }
}
