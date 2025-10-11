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
                        .padding(.horizontal)
                                                
                        switch selectedTab {
                        case .all:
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
                            .padding(.horizontal)
                           
                        case .favourites:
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
                            .padding(.horizontal)
                            
                        case .blocked:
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
                            .padding(.horizontal)
                        }
                    }
                }
                .refreshable {
                    vm.resetFeed()
                    Task {
                        await vm.fetchCells()
                    }
                }
                
                .task {
                    await vm.fetchCells()
                }
                .navigationTitle("News")
            }
        }
    }
}

//#Preview {
//    MainView(vm: MainViewModel(alertManager: AlertManager()))
//    
//}
