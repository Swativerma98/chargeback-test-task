//
//  EditSubscriptionView.swift
//  Chargeback
//
//  Created by Swati on 16/09/25.
//

import SwiftUI

struct EditSubscriptionView: View {
    @StateObject private var subscriptionData = SubscriptionData()
    @Environment(\.presentationMode) var presentationMode
    @State private var showingAppSelection = false
    @State private var showingAmountInput = false
    @State private var showingCategorySelection = false
    @State private var showingStartDatePicker = false
    @State private var showingFrequencySelection = false

    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Navigation Bar
                HStack {
                    Button(action: {
                        presentationMode.wrappedValue.dismiss()
                    }) {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 18))
                            .foregroundColor(.black)
                    }

                    Spacer()

                    Text("Edit Subscription")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(.black)

                    Spacer()

                    Button(action: {
                        // Save action
                    }) {
                        Text("Save")
                            .font(.system(size: 16))
                            .foregroundColor(.blue)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 12)

                // Subscription Icon and Title
                HStack(spacing: 12) {
                    if ["Netflix-symbol", "spotify", "amazon", "newyork", "wallstreet", "hulu"].contains(subscriptionData.selectedApp.icon) {
                        Image(subscriptionData.selectedApp.icon)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 50, height: 50)
                            .clipShape(Circle())
                    } else {
                        ZStack {
                            Circle()
                                .fill(Color.red)
                                .frame(width: 50, height: 50)

                            Image(systemName: subscriptionData.selectedApp.icon)
                                .font(.system(size: 20))
                                .foregroundColor(.white)
                        }
                    }

                    VStack(alignment: .leading, spacing: 4) {
                        Text(subscriptionData.selectedApp.name)
                            .font(.system(size: 16, weight: .medium))
                            .foregroundColor(.black)

                        Text("$\(String(format: "%.2f", subscriptionData.amount))")
                            .font(.system(size: 14))
                            .foregroundColor(.gray)
                    }

                    Spacer()
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 16)
                .background(Color.white)

                Spacer()
                    .frame(height: 20)

                // Form Fields
                VStack(spacing: 0) {
                    // App Field
                    Button(action: {
                        showingAppSelection = true
                    }) {
                        FormRowView(
                            title: "App",
                            value: subscriptionData.selectedApp.name,
                            showChevron: true
                        )
                    }
                    .buttonStyle(PlainButtonStyle())

                    Divider()
                        .padding(.leading, 20)

                    // Amount Field
                    Button(action: {
                        showingAmountInput = true
                    }) {
                        FormRowView(
                            title: "Amount",
                            value: "$\(String(format: "%.2f", subscriptionData.amount))",
                            showChevron: true
                        )
                    }
                    .buttonStyle(PlainButtonStyle())

                    Divider()
                        .padding(.leading, 20)

                    // Category Field
                    Button(action: {
                        showingCategorySelection = true
                    }) {
                        FormRowView(
                            title: "Category",
                            value: subscriptionData.selectedCategory.name,
                            showChevron: true
                        )
                    }
                    .buttonStyle(PlainButtonStyle())

                    Divider()
                        .padding(.leading, 20)

                    Color(UIColor.systemGray6)
                        .frame(height: 15)

                    // Start Date Field
                    Button(action: {
                        showingStartDatePicker = true
                    }) {
                        FormRowView(
                            title: "Start Date",
                            value: DateFormatter.shortDate.string(from: subscriptionData.startDate),
                            showChevron: true
                        )
                    }
                    .buttonStyle(PlainButtonStyle())

                    Divider()
                        .padding(.leading, 20)

                    // Frequency Field
                    Button(action: {
                        showingFrequencySelection = true
                    }) {
                        FormRowView(
                            title: "Frequency",
                            value: subscriptionData.frequency.rawValue,
                            showChevron: true
                        )
                    }
                    .buttonStyle(PlainButtonStyle())

                    Divider()
                        .padding(.leading, 20)

                    // Remind Me Field
                    HStack {
                        Text("Remind Me")
                            .font(.system(size: 16))
                            .foregroundColor(.black)

                        Spacer()

                        Text("2 days before")
                            .font(.system(size: 16))
                            .foregroundColor(.gray)

                        Image(systemName: "chevron.right")
                            .font(.system(size: 14))
                            .foregroundColor(.gray)
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 12)

                    Divider()
                        .padding(.leading, 20)

                    // Active Toggle
                    HStack {
                        Text("Active")
                            .font(.system(size: 16))
                            .foregroundColor(.black)

                        Spacer()

                        Toggle("", isOn: $subscriptionData.isActive)
                            .toggleStyle(SwitchToggleStyle())
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 12)
                }
                .background(Color.white)

                // Delete Button
                Button(action: {
                    // Delete action
                }) {
                    Text("Delete")
                        .font(.system(size: 16))
                        .foregroundColor(.red)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                }
                .background(Color.white)
                .cornerRadius(8)
                .padding(.top, 30)
                .padding(.horizontal, 5)


                Spacer()
            }
            .background(Color(UIColor.systemGray6))
            .padding(10)
            .navigationBarHidden(true)
            .sheet(isPresented: $showingAppSelection) {
                AppSelectionView(subscriptionData: subscriptionData)
                    .presentationDetents([.fraction(0.6)])
                    .presentationDragIndicator(.visible)
            }
            .sheet(isPresented: $showingAmountInput) {
                AmountInputView(subscriptionData: subscriptionData)
                    .presentationDetents([.fraction(0.6)])
                    .presentationDragIndicator(.visible)
            }
            .sheet(isPresented: $showingCategorySelection) {
                CategorySelectionView(subscriptionData: subscriptionData)
                    .presentationDetents([.fraction(0.5)])
                    .presentationDragIndicator(.visible)
            }
            .sheet(isPresented: $showingStartDatePicker) {
                StartDatePickerView(subscriptionData: subscriptionData)
                    .presentationDetents([.fraction(0.36)])
                    .presentationDragIndicator(.visible)
            }
            .sheet(isPresented: $showingFrequencySelection) {
                FrequencySelectionView(subscriptionData: subscriptionData)
                    .presentationDetents([.fraction(0.36)])
                    .presentationDragIndicator(.visible)
            }
        }
        .navigationBarHidden(true)
    }
}

struct FormRowView: View {
    let title: String
    let value: String
    let showChevron: Bool

    var body: some View {
        HStack {
            Text(title)
                .font(.system(size: 16))
                .foregroundColor(.black)

            Spacer()

            Text(value)
                .font(.system(size: 16))
                .foregroundColor(.gray)

            if showChevron {
                Image(systemName: "chevron.right")
                    .font(.system(size: 14))
                    .foregroundColor(.gray)
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
        .contentShape(Rectangle())
    }
}

extension DateFormatter {
    static let shortDate: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM d, yyyy"
        return formatter
    }()
}

#Preview {
    EditSubscriptionView()
}
