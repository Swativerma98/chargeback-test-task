import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationView {
            ZStack {
                Color.white
                    .ignoresSafeArea()

                VStack(spacing: 30) {
                    Image(systemName: "creditcard.fill")
                        .font(.system(size: 80))
                        .foregroundColor(.blue)

                    Text("Chargeback")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.black)

                    Text("Welcome to your subscription management app!")
                        .font(.title2)
                        .multilineTextAlignment(.center)
                        .foregroundColor(.gray)
                        .padding(.horizontal, 40)

                    NavigationLink(destination: EditSubscriptionView()) {
                        Text("Get Started")
                            .font(.headline)
                            .foregroundColor(.white)
                            .padding(.vertical, 15)
                            .padding(.horizontal, 50)
                            .background(Color.blue)
                            .cornerRadius(25)
                    }
                    .padding(.top, 20)

                    Spacer()
                }
                .padding(.top, 100)
            }
            .navigationBarHidden(true)
        }
    }
}

#Preview {
    ContentView()
}
