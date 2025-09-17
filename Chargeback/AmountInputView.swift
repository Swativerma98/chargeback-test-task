//
//  AmountInputView.swift
//  Chargeback
//
//  Created by Swati on 16/09/25.
//

import SwiftUI

struct AmountInputView: View {
    @ObservedObject var subscriptionData: SubscriptionData
    @Environment(\.presentationMode) var presentationMode
    @State private var inputAmount: String = "0"
    

    var body: some View {
        VStack(spacing: 0) {
            // Sheet Header
            HStack {
                Spacer()
                Text("Amount")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(.black)
                Spacer()
                Button(action: {
                    if let amount = Double(inputAmount) {
                        subscriptionData.amount = amount
                    }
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

            Spacer()

            // Amount Input
            HStack {
                HStack {
                    Text("$")
                        .font(.system(size: 16))
                        .foregroundColor(.black)
                        .padding(.leading, 8)

                    TextField("0", text: $inputAmount)
                        .font(.system(size: 16))
                        .keyboardType(.numberPad)
                        .disabled(true)
                }
                .padding(.vertical, 8)
                .background(Color.white)
                .cornerRadius(8)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                )
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 20)

            Spacer()

            // Custom Keypad
            VStack(spacing: 2) {
                // Row 1
                HStack(spacing: 2) {
                    KeypadButton(title: "1", subtitle: "") { addDigit("1") }
                    KeypadButton(title: "2", subtitle: "ABC") { addDigit("2") }
                    KeypadButton(title: "3", subtitle: "DEF") { addDigit("3") }
                }

                // Row 2
                HStack(spacing: 2) {
                    KeypadButton(title: "4", subtitle: "GHI") { addDigit("4") }
                    KeypadButton(title: "5", subtitle: "JKL") { addDigit("5") }
                    KeypadButton(title: "6", subtitle: "MNO") { addDigit("6") }
                }

                // Row 3
                HStack(spacing: 2) {
                    KeypadButton(title: "7", subtitle: "PQRS") { addDigit("7") }
                    KeypadButton(title: "8", subtitle: "TUV") { addDigit("8") }
                    KeypadButton(title: "9", subtitle: "WXYZ") { addDigit("9") }
                }

                // Row 4
                HStack(spacing: 2) {
                    KeypadButton(title: "", subtitle: "") { } // Empty space
                    KeypadButton(title: "0", subtitle: "") { addDigit("0") }
                    KeypadButton(title: "⌫", subtitle: "", isBackspace: true) { deleteDigit() }
                }
            }
            .background(Color(UIColor.systemGray6))
            .padding(.bottom, 20)
        }
        .background(Color.white)
        .onAppear {
            inputAmount = String(format: "%.2f", subscriptionData.amount)
        }
    }

    private func addDigit(_ digit: String) {
        if digit == "." {
            if !inputAmount.contains(".") {
                inputAmount += digit
            }
        } else {
            if inputAmount == "0" {
                inputAmount = digit
            } else {
                inputAmount += digit
            }
        }
    }

    private func deleteDigit() {
        if inputAmount.count > 1 {
            inputAmount.removeLast()
        } else {
            inputAmount = "0"
        }
    }
}

struct KeypadButton: View {
    let title: String
    let subtitle: String
    let isBackspace: Bool
    let action: () -> Void

    init(title: String, subtitle: String = "", isBackspace: Bool = false, action: @escaping () -> Void) {
        self.title = title
        self.subtitle = subtitle
        self.isBackspace = isBackspace
        self.action = action
    }

    var body: some View {
        Button(action: action) {
            ZStack {
                Rectangle()
                    .fill(title.isEmpty ? Color.clear : Color.white)
                    .frame(height: 56)
                    .cornerRadius(8)

                if isBackspace {
                    Image(systemName: "delete.backward.fill")
                        .font(.system(size: 20))
                        .foregroundColor(.gray)
                } else if !title.isEmpty {
                    VStack(spacing: 2) {
                        Text(title)
                            .font(.system(size: 24, weight: .medium))
                            .foregroundColor(.black)

                        if !subtitle.isEmpty {
                            Text(subtitle)
                                .font(.system(size: 10))
                                .foregroundColor(.gray)
                        }
                    }
                }
            }
        }
        .disabled(title.isEmpty)
        .buttonStyle(PlainButtonStyle())
    }
}

#Preview {
    AmountInputView(subscriptionData: SubscriptionData())
}
