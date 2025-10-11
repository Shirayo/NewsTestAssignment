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
    
    var body: some View {
        HStack(alignment: .top) {
            RoundedRectangle(cornerRadius: 4)
                .fill(AppColors.lightGray)
                .frame(width: 90, height: 80)
                .overlay {
                    Image(systemName: "newspaper.fill")
                        .resizable()
                        .frame(width: 24, height: 20)
                        .scaledToFit()
                        .foregroundStyle(AppColors.blue)
                }
            
            VStack(alignment: .leading, spacing: 8) {
                Text(article.webTitle)
                    .font(.system(size: 17, weight: .bold))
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
                    .frame(width: 20, height: 20)
                    .scaledToFit()
                    .foregroundStyle(AppColors.grayBlue)
                    .padding(2)
            }
        }
        .padding(12)
        .background(AppColors.white)
        .cornerRadius(8)
        
        .blur(radius: article.isBlocked && shouldBeDisabled ? 5 : 0)
        .overlay {
            Text(article.isBlocked && shouldBeDisabled ? "Blocked" : "")
        }
        .onTapGesture {
           onCellTap()
        }
        .disabled(article.isBlocked && shouldBeDisabled)
    }
}
