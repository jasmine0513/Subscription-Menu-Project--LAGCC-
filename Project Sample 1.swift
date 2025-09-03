import SwiftUI

struct ContentView: View {
    @State private var selectedPlan: String = ""
    @State private var selectedPrice: Int = 0
    @State private var showingThankYou = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea(.all)

                VStack {
                    Text("Choose your subscription")
                        .foregroundStyle(.white)
                        .font(.title2)
                        .fontWeight(.bold)

                    HStack {
                        Button(action: {
                            selectedPlan = "Basic"
                            selectedPrice = 9
                        }) {
                            VStack {
                                Text("Basic")
                                    .fontWeight(.bold)
                                    .foregroundStyle(.black)
                                Text("$9")
                                    .foregroundStyle(.black)
                                Text("per month")
                                    .foregroundStyle(.black)
                                    .font(.caption)
                            }
                            .frame(minWidth: 165, minHeight: 165)
                            .background(selectedPlan == "Basic" ? .blue.opacity(0.3) : .white)
                            .cornerRadius(20)
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(selectedPlan == "Basic" ? .blue : .clear, lineWidth: 3)
                            )
                        }

                        Button(action: {
                            selectedPlan = "Gold"
                            selectedPrice = 69
                        }) {
                            VStack {
                                Text("Gold")
                                    .fontWeight(.bold)
                                    .foregroundStyle(.black)
                                Text("$69")
                                    .foregroundStyle(.black)
                                Text("per month")
                                    .foregroundStyle(.black)
                                    .font(.caption)
                            }
                            .frame(minWidth: 165, minHeight: 165)
                            .background(selectedPlan == "Gold" ? .blue.opacity(0.3) : .yellow)
                            .cornerRadius(20)
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(selectedPlan == "Gold" ? .blue : .clear, lineWidth: 3)
                            )
                        }
                    }

                    VStack(spacing: 30) {
                        Button(action: {
                            selectedPlan = "Titanium"
                            selectedPrice = 100
                        }) {
                            VStack {
                                Text("Titanium")
                                    .fontWeight(.bold)
                                    .foregroundStyle(.white)
                                Text("$100")
                                    .foregroundStyle(.white)
                                Text("per month")
                                    .foregroundStyle(.white)
                                    .font(.caption)
                            }
                            .frame(minWidth: 340, minHeight: 165)
                            .background(selectedPlan == "Titanium" ? .blue.opacity(0.3) : .gray)
                            .cornerRadius(20)
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(selectedPlan == "Titanium" ? .blue : .clear, lineWidth: 3)
                            )
                        }

                        Button(action: {
                            if !selectedPlan.isEmpty {
                                showingThankYou = true
                            }
                        }) {
                            Text("Subscribe")
                                .font(.title2)
                                .foregroundStyle(.white)
                                .frame(minWidth: 300, minHeight: 55)
                                .background(selectedPlan.isEmpty ? .gray : .blue)
                                .cornerRadius(20)
                        }
                        .disabled(selectedPlan.isEmpty)
                    }

                    Button(action: {}) {
                        VStack {
                            Text("Maybe next time")
                                .font(.title2)
                                .foregroundStyle(.white)
                        }
                        .frame(minWidth: 300, minHeight: 55)
                        .background(.red)
                        .cornerRadius(20)
                    }
                }
                .padding()
            }
        }
        .sheet(isPresented: $showingThankYou) {
            ThankYouView(plan: selectedPlan, price: selectedPrice)
        }
    }
}

#Preview {
    ContentView()
}