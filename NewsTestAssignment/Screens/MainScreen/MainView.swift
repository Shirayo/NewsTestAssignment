//
//  MainView.swift
//  NewsTestAssignment
//
//  Created by Shirayo on 08/10/2025.
//

import SwiftUI

struct MainView: View {
    @EnvironmentObject var alertManager: AlertManager
    
    var body: some View {
        VStack(spacing: 20) {
            Button {
                alertManager.openUnblockAlert {
                    
                }
            } label: {
                Text("Show alert1")
            }
            
            Button {
                alertManager.showSomethingWentWrongAlert()
            } label: {
                Text("Show alert2")
            }
            
            Button {
                
            } label: {
                Text("Show alert3")
            }
            
            Button {
                
            } label: {
                Text("Show alert4")
            }
        }
        .padding()
    }
}

#Preview {
    MainView()
    
}
