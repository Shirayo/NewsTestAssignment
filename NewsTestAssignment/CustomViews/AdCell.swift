//
//  AdCell.swift
//  NewsTestAssignment
//
//  Created by Shirayo on 11/10/2025.
//

import SwiftUI

struct AdCell: View {
    let ad: AdItem
    var onButtonTap: () -> Void
    
    private let iconSize: CGSize = .init(width: 24, height: 24)
    
    var body: some View {
        VStack(spacing: Constants.Spacing.s0) {
            if let titleSymbol = ad.titleSymbol {
                Image(systemName: titleSymbol)
                    .resizable()
                    .frame(width: iconSize.width, height: iconSize.height)
                    .scaledToFit()
                    .foregroundStyle(AppColors.blue)
            }
            
            Text(ad.title)
                .font(AppFonts.systemBold17)
                .foregroundStyle(AppColors.darkBlue)
                .padding(.top, Constants.Padding.p8)
            
            if let subtitle = ad.subtitle {
                Text(subtitle)
                    .font(AppFonts.systemMedium15)
                    .foregroundStyle(AppColors.grayBlue)
                    .padding(.top, Constants.Padding.p8)
            }
            
            CustomButton(title: ad.buttonTitle, buttonIconSystemName: ad.buttonSymbol) {
                onButtonTap()
            }
            .padding(.top, Constants.Padding.p12)
        }
        .padding()
        .background(AppColors.white)
        .cornerRadius(Constants.CornreRadius.r8)
    }
}

