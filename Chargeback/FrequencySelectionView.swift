//
//  FrequencySelectionView.swift
//  Chargeback
//
//  Created by Swati on 16/09/25.
//

import SwiftUI

struct FrequencySelectionView: View {
    @ObservedObject var subscriptionData: SubscriptionData
    @Environment(\.presentationMode) var presentationMode

    var body: some View {
        VStack(spacing: 0) {
            // Sheet Header
            HStack {
                Spacer()
                Text("Frequency")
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

            // Frequency Options
            VStack(spacing: 0) {
                ForEach(Frequency.allCases) { frequency in
                    Button(action: {
                        subscriptionData.frequency = frequency
                        presentationMode.wrappedValue.dismiss()
                    }) {
                        HStack {
                            Text(frequency.rawValue)
                                .font(.system(size: 16))
                                .foregroundColor(.black)

                            Spacer()

                            if frequency == subscriptionData.frequency {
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

                    if frequency != Frequency.allCases.last {
                        Divider()
                            .padding(.horizontal, 20)
                    }
                }
            }
            .padding(.top, 8)

            Spacer()
        }
        .background(Color.white)
        .navigationBarHidden(true)
    }
}

#Preview {
    FrequencySelectionView(subscriptionData: SubscriptionData())
}
