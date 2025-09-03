import SwiftUI

struct ThankYouView: View {
    let plan: String
    let price: Int
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea(.all)
                
                VStack(spacing: 30) {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 80))
                        .foregroundStyle(.green)
                    
                    Text("Thank You!")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundStyle(.white)
                    
                    VStack(spacing: 15) {
                        Text("Subscription Details")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundStyle(.white)
                        
                        VStack(spacing: 10) {
                            HStack {
                                Text("Plan:")
                                    .foregroundStyle(.gray)
                                Spacer()
                                Text(plan)
                                    .foregroundStyle(.white)
                                    .fontWeight(.semibold)
                            }
                            
                            HStack {
                                Text("Amount Paid:")
                                    .foregroundStyle(.gray)
                                Spacer()
                                Text("$\(price)")
                                    .foregroundStyle(.white)
                                    .fontWeight(.semibold)
                            }
                            
                            HStack {
                                Text("Billing Cycle:")
                                    .foregroundStyle(.gray)
                                Spacer()
                                Text("Monthly")
                                    .foregroundStyle(.white)
                                    .fontWeight(.semibold)
                            }
                        }
                        .padding()
                        .background(.white.opacity(0.1))
                        .cornerRadius(15)
                    }
                    
                    Button(action: {
                        dismiss()
                    }) {
                        Text("Done")
                            .font(.title2)
                            .foregroundStyle(.white)
                            .frame(minWidth: 200, minHeight: 50)
                            .background(.blue)
                            .cornerRadius(15)
                    }
                }
                .padding()
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Close") {
                        dismiss()
                    }
                    .foregroundStyle(.white)
                }
            }
        }
    }
}

#Preview {
    ThankYouView(plan: "Gold", price: 69)
}
