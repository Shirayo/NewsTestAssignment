//
//  MainView.swift
//  NewsTestAssignment
//
//  Created by Shirayo on 08/10/2025.
//

import SwiftUI

struct MainView: View {
    @EnvironmentObject var alertManager: AlertManager
    @EnvironmentObject var navigationManager: NavigationManager
    @State private var selectedTab: Tab = .all
    @StateObject var vm: MainViewModel
    
    enum Tab: LocalizedStringKey {
        case all = "All"
        case favourites = "Favourites"
        case blocked = "Blocked"
    }
    
    init(vm: MainViewModel) {
        _vm = StateObject(wrappedValue: vm)
        UISegmentedControl.appearance().setTitleTextAttributes([.foregroundColor: UIColor(AppColors.darkBlue)], for: .normal)
        UISegmentedControl.appearance().setTitleTextAttributes([.foregroundColor: UIColor(AppColors.black)], for: .selected)
        
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                AppColors.lightGray
                    .edgesIgnoringSafeArea(.all)
                
                ScrollView {
                    VStack(spacing: Constants.Spacing.s16) {
                        Picker("", selection: $selectedTab) {
                            Text(Tab.all.rawValue)
                                .tag(Tab.all)
                            
                            Text(Tab.favourites.rawValue)
                                .tag(Tab.favourites)
                            
                            Text(Tab.blocked.rawValue)
                                .tag(Tab.blocked)
                        }
                        .pickerStyle(.segmented)
                                                
                        switch selectedTab {
                        case .all:
                            AllSectionView()
                        case .favourites:
                            FavouritesSectionView()
                        case .blocked:
                            BlockedSectionView()
                        }
                    }
                    .padding(.horizontal)
                }
                .refreshable {
                    Task {
                        await vm.fetchCells(showLoading: true)
                    }
                }
                .task {
                    await vm.fetchCells()
                }
                .navigationTitle("News")
            }
        }
    }
    
    @ViewBuilder
    func AllSectionView() -> some View {
        if vm.isLoading {
            ProgressView()
        } else {
            if vm.items.isEmpty {
                VStack(spacing: Constants.Spacing.s8) {
                    Image(systemName: "exclamationmark.circle.fill")
                        .resizable()
                        .frame(width: Constants.IconSize.is40.width, height: Constants.IconSize.is40.height)
                        .foregroundStyle(AppColors.blue)
                    
                    Text("No Results")
                        .font(AppFonts.systemBold17)
                        .foregroundStyle(AppColors.darkBlue)
                    
                    
                    CustomButton(title: "Refresh") {
                        Task {
                            await vm.fetchCells(showLoading: true)
                        }
                    }
                }
            } else {
                LazyVStack(spacing: Constants.Spacing.s8) {
                    ForEach(vm.items) { item in
                        switch item {
                        case .article(let article):
                            ArticleCell(article: article) {
                                vm.openLink(article.webUrl)
                            } onFavouriteTap: {
                                vm.toggleFavourite(article)
                            } onBlockTap: {
                                vm.showBlockAlert(article: article)
                            }
                        case .ad(let ad):
                            AdCell(ad: ad) {
                                navigationManager.navigate(to: .ad(ad), type: ad.navigation)
                            }
                        }
                    }
                    
                    ProgressView()
                        .frame(width: Constants.IconSize.is32.width, height: Constants.IconSize.is32.height)
                        .padding(.top)
                        .onAppear {
                            Task {
                                await vm.fetchNextPage()
                            }
                        }
                }
            }
        }
    }
    
    @ViewBuilder
    func BlockedSectionView() -> some View {
        if vm.blocked.isEmpty {
            VStack(spacing: Constants.Spacing.s8) {
                Image(systemName: "nosign")
                    .resizable()
                    .frame(width: Constants.IconSize.is40.width, height: Constants.IconSize.is40.height)
                    .foregroundStyle(AppColors.blue)
                
                Text("No Blocked News")
                    .font(AppFonts.systemBold17)
                    .foregroundStyle(AppColors.darkBlue)
            }
        } else {
            LazyVStack {
                ForEach(vm.blocked) { article in
                    ArticleCell(article: article, shouldBeDisabled: false) {
                        vm.openLink(article.webUrl)
                    } onFavouriteTap: {
                        vm.toggleFavourite(article)
                    } onBlockTap: {
                        alertManager.showBlockAlert(isBlock: !article.isBlocked) {
                            vm.toggleBlock(article)
                        }
                    }
                }
            }
        }
    }
    
    @ViewBuilder
    func FavouritesSectionView() -> some View {
        if vm.favourites.isEmpty {
            VStack(spacing: Constants.Spacing.s8) {
                Image(systemName: "heart.circle.fill")
                    .resizable()
                    .frame(width: Constants.IconSize.is40.width, height: Constants.IconSize.is40.height)
                    .foregroundStyle(AppColors.blue)
                
                Text("No Favourite News")
                    .font(AppFonts.systemBold17)
                    .foregroundStyle(AppColors.darkBlue)
            }
        } else {
            LazyVStack {
                ForEach(vm.favourites) { article in
                    ArticleCell(article: article, shouldBeDisabled: false) {
                        vm.openLink(article.webUrl)
                    } onFavouriteTap: {
                        vm.toggleFavourite(article)
                    } onBlockTap: {
                        alertManager.showBlockAlert(isBlock: !article.isBlocked) {
                            vm.toggleBlock(article)
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    MainView(vm: MainViewModel(alertManager: AlertManager()))
    
}
