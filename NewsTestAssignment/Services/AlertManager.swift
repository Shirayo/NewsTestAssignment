//
//  AlertManager.swift
//  NewsTestAssignment
//
//  Created by Shirayo on 08/10/2025.
//


import SwiftUI
import Combine

protocol AlertPresenting {
    func showAlert(_ data: AlertData)
    func showSomethingWentWrongAlert()
    func showNoInternetConnectionAlert()
    func showUnblockAlert(action: @escaping () -> Void)
}

class AlertManager: ObservableObject {
    @Published var alertData: AlertData?
}

extension AlertManager: AlertPresenting {
    func showAlert(_ data: AlertData) {
        alertData = data
    }
    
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
    
    func showUnblockAlert(action: @escaping () -> Void) {
        alertData = AlertData(
            title: "Do you want to unblock?",
            message: "Confirm to unblock this news source",
            primaryButton: AlertButton(title: "Unblock", role: .destructive, action: action),
            secondaryButton: AlertButton(title: "Cancel", role: .cancel, action: {})
        )
    }
}
