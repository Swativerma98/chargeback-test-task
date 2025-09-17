//
//  CategorySelectionView.swift
//  Chargeback
//
//  Created by Swati on 16/09/25.
//

import SwiftUI

struct CategorySelectionView: View {
    @ObservedObject var subscriptionData: SubscriptionData
    @Environment(\.presentationMode) var presentationMode

    var body: some View {
        VStack(spacing: 0) {
            // Sheet Header
            HStack {
                Spacer()
                Text("Category")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(.black)
                    .padding(.leading, 30)
                Spacer()
                Button(action: {
                    presentationMode.wrappedValue.dismiss()
                }) {
                    Text("Done")
                        .font(.system(size: 16))
                        .foregroundColor(.blue)
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 20)
            .padding(.bottom, 16)

            // Categories List
            ScrollView {
                LazyVStack(spacing: 0) {
                    ForEach(Category.availableCategories) { category in
                        Button(action: {
                            subscriptionData.selectedCategory = category
                            presentationMode.wrappedValue.dismiss()
                        }) {
                            HStack(spacing: 12) {
                                if ["subscription", "utility", "card", "loan", "rent"].contains(category.icon) {
                                    Image(category.icon)
                                        .resizable()
                                        .aspectRatio(contentMode: .fit)
                                        .frame(width: 24, height: 24)
                                        .foregroundColor(.gray)
                                } else {
                                    Image(systemName: category.icon)
                                        .font(.system(size: 20))
                                        .foregroundColor(.gray)
                                        .frame(width: 24, height: 24)
                                }

                                Text(category.name)
                                    .font(.system(size: 16))
                                    .foregroundColor(.black)
                                    .multilineTextAlignment(.leading)

                                Spacer()

                                if category.id == subscriptionData.selectedCategory.id {
                                    Image(systemName: "checkmark")
                                        .font(.system(size: 16))
                                        .foregroundColor(.blue)
                                }
                            }
                            .padding(.horizontal, 20)
                            .padding(.vertical, 16)
                            .contentShape(Rectangle())
                        }
                        .buttonStyle(PlainButtonStyle())

                        if category.id != Category.availableCategories.last?.id {
                            Divider()
                                .padding(.leading, 56)
                        }
                    }
                }
            }

            Spacer()
        }
        .background(Color.white)
        .navigationBarHidden(true)
    }
}

#Preview {
    CategorySelectionView(subscriptionData: SubscriptionData())
}
