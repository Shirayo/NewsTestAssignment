//
//  ArticleCell.swift
//  NewsTestAssignment
//
//  Created by Shirayo on 10/10/2025.
//

import SwiftUI

struct ArticleCell: View {
    
    var article: Article
    var shouldBeDisabled: Bool = true
    var onCellTap: (() -> Void)
    var onFavouriteTap: (() -> Void)
    var onBlockTap: (() -> Void)
    
    private let newsRectSize: CGSize = .init(width: 90, height: 80)
    private let newsIconSize: CGSize = .init(width: 24, height: 20)
    private let menuIconSize: CGSize = Constants.IconSize.is20
    
    var body: some View {
        HStack(alignment: .top) {
            RoundedRectangle(cornerRadius: Constants.CornreRadius.r4)
                .fill(AppColors.lightGray)
                .frame(width: newsRectSize.width, height: newsRectSize.height)
                .overlay {
                    Image(systemName: "newspaper.fill")
                        .resizable()
                        .frame(width: newsIconSize.width, height: newsIconSize.height)
                        .scaledToFit()
                        .foregroundStyle(AppColors.blue)
                }
            
            VStack(alignment: .leading, spacing: Constants.Spacing.s8) {
                Text(article.webTitle)
                    .font(AppFonts.systemBold17)
                    .foregroundStyle(AppColors.darkBlue)
                
                HStack {
                    Text(article.pillarName ?? "Article") +
                    Text(" • ") +
                    Text(article.date)
                }
                .foregroundStyle(AppColors.grayBlue)
                
                Spacer()
            }
            
            Spacer()
            
            Menu {
                if !article.isBlocked {
                    Button(role: .cancel, action: onFavouriteTap) {
                        Label(
                            article.isFavourite ? "Remove from Favorites" : "Add to Favorites",
                            systemImage: article.isFavourite ? "heart.slash" : "heart"
                        )
                    }
                }
                
                Button(role: .destructive, action: onBlockTap) {
                    Label(
                        article.isBlocked ? "Unblock" : "Block",
                        systemImage: article.isBlocked ? "lock.open" : "nosign"
                    )
                }
               
            } label: {
                Image(systemName: "ellipsis.circle")
                    .resizable()
                    .frame(width: menuIconSize.width, height: menuIconSize.height)
                    .scaledToFit()
                    .foregroundStyle(AppColors.grayBlue)
                    .padding(Constants.Padding.p2)
            }
        }
        .padding(Constants.Padding.p12)
        .background(AppColors.white)
        .cornerRadius(Constants.CornreRadius.r8)
        .blur(radius: article.isBlocked && shouldBeDisabled ? 6 : 0)
        .overlay {
            Text(article.isBlocked && shouldBeDisabled ? "Blocked" : "")
                .font(AppFonts.systemBold17)
        }
        .onTapGesture {
           onCellTap()
        }
        .disabled(article.isBlocked && shouldBeDisabled)
    }
}
