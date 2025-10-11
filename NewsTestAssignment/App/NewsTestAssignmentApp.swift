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
    @StateObject var navigationManager: NavigationManager = NavigationManager()
    
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                let vm = MainViewModel(alertManager: alertManager)
                MainView(vm: vm)
                /// This manual blur deesn't work properly with native alert
                /// Thats why I commented it
    //                .overlay {
    //                    AppColors.black.opacity(alertManager.showBlur ? 0.5 : 0)
    //                        .ignoresSafeArea()
    //                }
    //                .blur(radius: alertManager.showBlur ? 24 : 0)
    //                .animation(.easeInOut, value: alertManager.showBlur)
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
                    .navigationDestination(item: $navigationManager.route) { route in
                        NavigationBuilder(route: route)
                    }
                    .sheet(item: $navigationManager.modalSheet) { route in
                        NavigationBuilder(route: route)
                    }
                    .fullScreenCover(item: $navigationManager.fullScreenCover) { route in
                        NavigationBuilder(route: route)
                    }
            }
        }
        .environmentObject(alertManager)
        .environmentObject(navigationManager)
    }
}
