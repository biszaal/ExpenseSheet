//
//  AccountView.swift
//  Expense Sheet
//
//  Created by Bishal Aryal on 6/6/20.
//  Copyright © 2020 Bishal Aryal. All rights reserved.
//

import SwiftUI

struct SettingsView: View
{
    @ObservedObject var store = InAppPurchaseStore()
    @State var showRemoveAds: Bool = false

    @State var hideAds: Bool = UserDefaults.standard.bool(forKey: "ads_removed")

    var body: some View
    {
        ZStack
            {
                VStack(spacing: 0)
                {
                    // MARK: - Header
                    HStack
                        {
                            Text("Settings")
                                .font(AppTheme.Typography.largeTitle(weight: .bold))
                                .foregroundColor(.white)

                            Spacer()

                            if !hideAds
                            {
                                Button(action: {
                                    self.showRemoveAds = true
                                })
                                {
                                    VStack(spacing: AppTheme.Spacing.xxs)
                                        {
                                            Image(systemName: "nosign")
                                                .font(.system(size: 20, weight: .semibold))

                                            Text("Remove Ads")
                                                .font(AppTheme.Typography.caption(weight: .medium))
                                    }
                                    .foregroundColor(.white)
                                }
                            }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(AppTheme.Spacing.md)
                    .padding(.top, (UIApplication.shared.windows.last?.safeAreaInsets.top)! + AppTheme.Spacing.xs)
                    .background(AppTheme.Colors.primary)
                    
                    // MARK: - Settings Content
                    NavigationView
                        {
                            Form
                                {
                                    Section(header: Text("Info")
                                        .font(AppTheme.Typography.headline(weight: .semibold))
                                        .foregroundColor(AppTheme.Colors.textSecondary))
                                    {
                                        NavigationLink(
                                            destination: listOfCategoriesView()
                                                .navigationBarTitle(Text("List of Categories"), displayMode: .inline))
                                        {
                                            HStack {
                                                Image(systemName: "tag.fill")
                                                    .foregroundColor(AppTheme.Colors.primary)
                                                    .frame(width: 24)
                                                Text("List of Categories")
                                                    .font(AppTheme.Typography.body())
                                            }
                                        }

                                        NavigationLink(
                                            destination: listOfMethodsView()
                                                .navigationBarTitle(Text("List of Payment Methods"), displayMode: .inline))
                                        {
                                            HStack {
                                                Image(systemName: "creditcard.fill")
                                                    .foregroundColor(AppTheme.Colors.primary)
                                                    .frame(width: 24)
                                                Text("List of Payment Methods")
                                                    .font(AppTheme.Typography.body())
                                            }
                                        }
                                    }

                                    Section(header: Text("Currency")
                                        .font(AppTheme.Typography.headline(weight: .semibold))
                                        .foregroundColor(AppTheme.Colors.textSecondary))
                                    {
                                        CurrencyPickerView()
                                    }

                                    if !hideAds
                                    {
                                        GoogleAdView(bannerId: "ca-app-pub-9776815710061950/4454932018")
                                            .frame(maxWidth: .infinity, maxHeight: 80)
                                    }

                                    Section(header: Text("Support")
                                        .font(AppTheme.Typography.headline(weight: .semibold))
                                        .foregroundColor(AppTheme.Colors.textSecondary))
                                    {
                                        SupportCreator()
                                    }


                            }
                            .navigationBarTitle("")
                            .navigationBarHidden(true)

                    }
                    .navigationViewStyle(StackNavigationViewStyle())
                }
                .edgesIgnoringSafeArea(.top)
                .edgesIgnoringSafeArea(.horizontal)
        }
    }
}
