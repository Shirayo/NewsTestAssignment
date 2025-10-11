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
            
            Button {
                onButtonTap()
            } label: {
                HStack {
                    Spacer()
                        .frame(width: iconSize.width, height: iconSize.height)
                    
                    Spacer()
                    
                    Text(ad.buttonTitle)
                        .font(AppFonts.systemBold17)
                        .foregroundStyle(AppColors.white)
                    
                    Spacer()
                    
                    if let buttonSymbol = ad.buttonSymbol {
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
            .padding(.top, Constants.Padding.p12)
        }
        .padding()
        .background(AppColors.white)
        .cornerRadius(Constants.CornreRadius.r8)
    }
}

