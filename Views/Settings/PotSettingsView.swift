import SwiftUI

struct PotSettingsView: View {
    @State private var threshold: Double = 30
    @State private var notifications = true
    let cardColor = Color(red: 0.11, green: 0.14, blue: 0.19)

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            VStack(alignment: .leading) {
                Text("Schwellenwerte").font(.headline).foregroundColor(.white)
                HStack {
                    Text("Min. Feuchte: \(Int(threshold))%").foregroundColor(.gray)
                    Slider(value: $threshold, in: 0...100).tint(.green)
                }
            }
            .padding().background(cardColor).cornerRadius(15)
            
            Toggle("Benachrichtigungen", isOn: $notifications)
                .padding().background(cardColor).cornerRadius(15)
                .foregroundColor(.white)
        }
        .padding(.horizontal)
    }
}