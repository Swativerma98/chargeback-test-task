//
//  AppSelectionView.swift
//  Chargeback
//
//  Created by Swati on 16/09/25.
//

import SwiftUI

struct AppSelectionView: View {
    @ObservedObject var subscriptionData: SubscriptionData
    @Environment(\.presentationMode) var presentationMode
    @State private var searchText = ""

    private var filteredApps: [AppModel] {
        if searchText.isEmpty {
            return AppModel.availableApps
        } else {
            return AppModel.availableApps.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
        }
    }

    var body: some View {
        VStack(spacing: 0) {
            // Sheet Header
            HStack {
                Spacer()
                Text("App")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(.black)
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

            // Search Bar
            HStack {
                Image(systemName: "magnifyingglass")
                    .foregroundColor(.gray)
                    .font(.system(size: 16))

                TextField("Search", text: $searchText)
                    .font(.system(size: 16))
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 10)
            .background(Color(UIColor.systemGray5))
            .cornerRadius(8)
            .padding(.horizontal, 20)
            .padding(.top, 16)

            // Apps List
            ScrollView {
                LazyVStack(spacing: 0) {
                    ForEach(filteredApps) { app in
                        Button(action: {
                            subscriptionData.selectedApp = app
                            presentationMode.wrappedValue.dismiss()
                        }) {
                            HStack(spacing: 12) {
                                if ["Netflix-symbol", "spotify", "amazon", "newyork", "wallstreet", "hulu"].contains(app.icon) {
                                    Image(app.icon)
                                        .resizable()
                                        .aspectRatio(contentMode: .fit)
                                        .frame(width: 40, height: 40)
                                        .clipShape(Circle())
                                } else {
                                    ZStack {
                                        Circle()
                                            .fill(getAppColor(for: app.name))
                                            .frame(width: 40, height: 40)

                                        Image(systemName: app.icon)
                                            .font(.system(size: 16))
                                            .foregroundColor(.white)
                                    }
                                }

                                Text(app.name)
                                    .font(.system(size: 16))
                                    .foregroundColor(.black)
                                    .multilineTextAlignment(.leading)

                                Spacer()

                                if app.id == subscriptionData.selectedApp.id {
                                    Image(systemName: "checkmark")
                                        .font(.system(size: 16))
                                        .foregroundColor(.blue)
                                }
                            }
                            .padding(.horizontal, 20)
                            .padding(.vertical, 12)
                            .contentShape(Rectangle())
                        }
                        .buttonStyle(PlainButtonStyle())

                        if app.id != filteredApps.last?.id {
                            Divider()
                                .padding(.leading, 72)
                        }
                    }
                }
            }
            .padding(.top, 16)

            Spacer()
        }
        .background(Color.white)
    }

    private func getAppColor(for appName: String) -> Color {
        switch appName {
        case "Netflix": return .red
        case "Spotify": return .green
        case "New York Times": return .black
        case "Wall Street Journal": return .gray
        case "Hulu": return .black
        case "Apple": return .gray
        case "Amazon": return .orange
        default: return .blue
        }
    }
}

#Preview {
    AppSelectionView(subscriptionData: SubscriptionData())
}
