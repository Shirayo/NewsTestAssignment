//
//  CustomButton.swift
//  NewsTestAssignment
//
//  Created by Shirayo on 11/10/2025.
//


import SwiftUI

struct CustomButton: View {
    
    var title: String
    var buttonIconSystemName: String?
    var onButtonTap: () -> Void
    
    private let iconSize: CGSize = Constants.IconSize.is24
    
    var body: some View {
        Button {
            onButtonTap()
        } label: {
            HStack {
                Spacer()
                    .frame(width: iconSize.width, height: iconSize.height)
                
                Spacer()
                
                Text(title)
                    .font(AppFonts.systemBold17)
                    .foregroundStyle(AppColors.white)
                
                Spacer()
                
                if let buttonSymbol = buttonIconSystemName {
                    Image(systemName: buttonSymbol)
                        .frame(width: iconSize.width, height: iconSize.height)
                        .foregroundStyle(AppColors.white)
                } else {
                    Spacer()
                        .frame(width: iconSize.width, height: iconSize.height)
                }
            }
            .padding(.vertical, Constants.Padding.p12)
            .padding(.horizontal, Constants.Padding.p16)
            .background(AppColors.blue)
            .cornerRadius(Constants.CornreRadius.r4)
            
        }
    }
}
