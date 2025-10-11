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
    
    var body: some View {
        VStack(spacing: .zero) {
            if let titleSymbol = ad.titleSymbol {
                Image(systemName: titleSymbol)
                    .resizable()
                    .frame(width: 24, height: 24)
                    .scaledToFit()
                    .foregroundStyle(AppColors.blue)
            }
            
            Text(ad.title)
                .font(.system(size: 17, weight: .bold))
                .foregroundStyle(AppColors.darkBlue)
                .padding(.top, 8)
            
            if let subtitle = ad.subtitle {
                Text(subtitle)
                    .font(.system(size: 15, weight: .medium))
                    .foregroundStyle(AppColors.grayBlue)
                    .padding(.top, 8)
            }
            
            Button {
                onButtonTap()
            } label: {
                HStack {
                    Spacer()
                        .frame(width: 24, height: 24)
                    
                    Spacer()
                    
                    Text(ad.buttonTitle)
                        .font(.system(size: 17, weight: .bold))
                        .foregroundStyle(AppColors.white)
                    
                    Spacer()
                    
                    if let buttonSymbol = ad.buttonSymbol {
                        Image(systemName: buttonSymbol)
                            .frame(width: 24, height: 24)
                            .foregroundStyle(AppColors.white)
                    } else {
                        Spacer()
                            .frame(width: 24, height: 24)
                    }
                }
                .padding(.vertical, 12)
                .padding(.horizontal)
                .background(AppColors.blue)
                .cornerRadius(4)
            }
            .padding(.top, 12)
        }
        .padding()
        .background(AppColors.white)
        .cornerRadius(8)
    }
}

