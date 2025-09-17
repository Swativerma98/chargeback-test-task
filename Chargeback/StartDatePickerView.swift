import SwiftUI

struct StartDatePickerView: View {
    @ObservedObject var subscriptionData: SubscriptionData
    @Environment(\.presentationMode) var presentationMode

    var body: some View {
        VStack(spacing: 0) {
            // Sheet Header
            HStack {
                Spacer()
                Text("Start Date")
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

            // Date Picker
            DatePicker("Start Date", selection: $subscriptionData.startDate, displayedComponents: .date)
                .datePickerStyle(WheelDatePickerStyle())
                .labelsHidden()
                .padding(.horizontal, 20)

            Spacer()
        }
        .background(Color.white)
        .navigationBarHidden(true)
    }
}
