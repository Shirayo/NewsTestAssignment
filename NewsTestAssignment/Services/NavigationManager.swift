//
//  NavigationManager.swift
//  NewsTestAssignment
//
//  Created by Shirayo on 11/10/2025.
//

import SwiftUI
import Combine

import SwiftUI

final class NavigationManager: ObservableObject {
    @Published var route: Route? = nil
    @Published var modalSheet: Route? = nil
    @Published var fullScreenCover: Route? = nil
    
    func navigate(to route: Route, type: NavigationType) {
        switch type {
        case .push:
            self.route = route
        case .modal:
            self.modalSheet = route
        case .fullScreen:
            self.fullScreenCover = route
        }
    }
}

struct NavigationBuilder: View {
    let route: Route

    var body: some View {
        switch route {
        case .ad(let adItem):
            AdView(adItem)
        }
    }
}

enum Route: Identifiable, Hashable {
    case ad(AdItem)
    
    var id: String {
        switch self {
        case .ad(let adItem): "ad: \(adItem.id)"
        }
    }
}
