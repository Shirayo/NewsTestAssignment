//
//  MainView.swift
//  NewsTestAssignment
//
//  Created by Shirayo on 08/10/2025.
//

import SwiftUI

struct MainView: View {
    @EnvironmentObject var alertManager: AlertManager
    @State private var selectedTab: Int = 0
    @StateObject var vm = MainViewModel()
    
    init() {
        UISegmentedControl.appearance().setTitleTextAttributes([.foregroundColor: UIColor(AppColors.darkBlue)], for: .normal)
        UISegmentedControl.appearance().setTitleTextAttributes([.foregroundColor: UIColor(AppColors.black)], for: .selected)
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                AppColors.lightGray
                    .edgesIgnoringSafeArea(.all)
                
                ScrollView {
                    VStack(spacing: 0) {
                        Picker("test", selection: $selectedTab) {
                            Text("All")
                                .tag(0)
                            
                            Text("Favourites")
                                .tag(1)
                            
                            Text("Blocked")
                                .tag(2)
                        }
                        .pickerStyle(.segmented)
                        .padding(.horizontal)
                        
                        Spacer()
                        
                        switch selectedTab {
                        case 0:
                            LazyVStack(spacing: 8) {
                                ForEach(vm.items) { item in
                                    switch item {
                                    case .article(let article):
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
                                                    Text(article.pillarName) +
                                                    Text(" • ") +
                                                    Text(article.date)
                                                }
                                                .foregroundStyle(AppColors.grayBlue)
                                                
                                                Spacer()
                                            }
                                            
                                            Spacer()
                                            
                                            Button {
                                                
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
                                        .onTapGesture {
                                            guard let url = URL(string: article.webUrl) else {
                                                // alert?
                                                return
                                            }
                                            UIApplication.shared.open(url)
                                        }
                                    case .ad(let ad):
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
                                
                                ProgressView()
                                    .frame(width: 32, height: 32)
                                    .padding(.top)
                                    .onAppear {
                                        Task {
                                            await vm.loadMore()
                                        }
                                    }
                            }
                            .padding(.horizontal)
                           
                        case 1:
                            Text("Favourites")
                        case 2:
                            Text("Blocked")
                        default:
                            EmptyView()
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

#Preview {
    MainView()
    
}
