//
//  AlertManager.swift
//  NewsTestAssignment
//
//  Created by Shirayo on 08/10/2025.
//


import SwiftUI
import Combine

protocol AlertManagerProtocol {
    func showAlert(_ data: AlertData)
    func showSomethingWentWrongAlert()
    func showNoInternetConnectionAlert()
    func showBrokenLinkAlert()
    func showBlockAlert(isBlock: Bool, action: @escaping () -> Void)
}

class AlertManager: ObservableObject {
    /// Better for custom alerts, not native ones
    @Published var showBlur: Bool = false
    @Published var alertData: AlertData?
}

extension AlertManager: AlertManagerProtocol {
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
            secondaryButton: AlertButton(title: "Ok", role: .cancel) { [weak self] in
                self?.showBlur = false
            }
        )
    }
    
    func showBrokenLinkAlert() {
        alertData = AlertData(
            title: "Looks Like link is broken",
            message: "Try again later",
            secondaryButton: AlertButton(title: "Ok", role: .cancel) { [weak self] in
                self?.showBlur = false
            }
        )
    }
    
    
    func showBlockAlert(isBlock: Bool, action: @escaping () -> Void) {
        self.showBlur = true
        let title: LocalizedStringKey = isBlock ? "Do you want to block?" : "Do you want to unblock?"
        let message: LocalizedStringKey = isBlock ? "Confirm to hide this news source" : "Confirm to unblock this news source"
        let primaryButtonTitle: LocalizedStringKey = isBlock ? "Block" : "Unblock"
        alertData = AlertData(
            title: title,
            message: message,
            primaryButton: AlertButton(title: primaryButtonTitle, role: .destructive) { [weak self] in
                self?.showBlur = false
                action()
            },
            secondaryButton: AlertButton(title: "Cancel", role: .cancel) { [weak self] in
                self?.showBlur = false
            }
        )
    }
}
