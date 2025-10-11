//
//  AdView.swift
//  NewsTestAssignment
//
//  Created by Shirayo on 11/10/2025.
//

import SwiftUI

struct AdView: View {
    @Environment(\.dismiss) private var dismiss
    var adItem: AdItem
    
    private let closeButtonSize = Constants.IconSize.is20
    private let titleImageSize = Constants.IconSize.is40
    
    init(_ adItem: AdItem) {
        self.adItem = adItem
    }
    
    var body: some View {
        VStack {
            if adItem.navigation != .push {
                HStack {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark")
                            .resizable()
                            .frame(width: closeButtonSize.width, height: closeButtonSize.height)
                            .padding(2)
                            .foregroundStyle(AppColors.blue)
                    }
                    
                    Spacer()
                }
            }

            Spacer()
            
            if let systemImage = adItem.titleSymbol {
                Image(systemName: systemImage)
                    .resizable()
                    .frame(width: titleImageSize.width, height: titleImageSize.height)
                    .padding(4)
                    .foregroundStyle(AppColors.blue)
            }
            
            Text(adItem.title)
                .font(AppFonts.systemBold17)
                .foregroundStyle(AppColors.darkBlue)
            
            if let subtitle = adItem.subtitle {
                Text(subtitle)
                    .font(AppFonts.systemMedium15)
                    .foregroundStyle(AppColors.grayBlue)
            }
            
            Spacer()
        }
        .padding(.horizontal)
        .padding(.top)
    }
}

#Preview {
    AdView(.init(id: 1, title: "Be First to Know What Matters", titleSymbol: "star.circle.fill", subtitle: "Only fresh and verified news", buttonTitle: "", buttonSymbol: "", navigation: .modal))
}
