import SwiftUI
import Charts

struct PotDetailView: View {
    let bgColor = Color(red: 0.07, green: 0.09, blue: 0.13)
    let cardColor = Color(red: 0.11, green: 0.14, blue: 0.19)
    let accentGreen = Color(red: 0.0, green: 0.7, blue: 0.4)

    var body: some View {
        NavigationStack {
            ZStack {
                bgColor.ignoresSafeArea()
                ScrollView {
                    VStack(spacing: 20) {
                        // Header & Status
                        HeaderSection(accentGreen: accentGreen, cardColor: cardColor)
                        
                        // Grid mit Sensorwerten
                        MetricsGrid(accentGreen: accentGreen, cardColor: cardColor)
                        
                        // Pumpe Button
                        PumpControlCard(accentGreen: accentGreen, cardColor: cardColor)
                        
                        // Diagramm
                        ChartSection(accentGreen: accentGreen, cardColor: cardColor)
                        
                        // Einstellungen/Schwellenwerte (ausgelagert in PotSettingsView)
                        PotSettingsView()
                    }
                    .padding(.vertical)
                }
            }
            .navigationTitle("Topf Details")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

// Hilfs-Views für die Übersichtlichkeit
struct HeaderSection: View {
    var accentGreen: Color
    var cardColor: Color
    var body: some View {
        HStack {
            Image(systemName: "drop.circle.fill").font(.largeTitle).foregroundColor(accentGreen)
            VStack(alignment: .leading) {
                Text("HydroPilot Topf 1").font(.headline).foregroundColor(.white)
                Text("Zuletzt: vor 5 Min.").font(.caption).foregroundColor(.gray)
            }
            Spacer()
        }.padding(.horizontal)
    }
}

struct MetricsGrid: View {
    var accentGreen: Color
    var cardColor: Color
    var body: some View {
        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
            MetricCard(icon: "drop", color: accentGreen, title: "FEUCHTE", value: "45%")
            MetricCard(icon: "thermometer", color: .orange, title: "TEMP", value: "22°C")
            MetricCard(icon: "battery.100", color: .blue, title: "AKKU", value: "92%")
        }.padding(.horizontal)
    }
}

struct MetricCard: View {
    var icon: String; var color: Color; var title: String; var value: String
    var body: some View {
        VStack(alignment: .leading) {
            Image(systemName: icon).foregroundColor(color)
            Text(title).font(.system(size: 10)).foregroundColor(.gray)
            Text(value).font(.headline).foregroundColor(.white)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding().background(Color(red: 0.11, green: 0.14, blue: 0.19)).cornerRadius(12)
    }
}

struct PumpControlCard: View {
    var accentGreen: Color; var cardColor: Color
    var body: some View {
        HStack {
            Text("Manuelle Bewässerung").foregroundColor(.white)
            Spacer()
            Button("Gießen") {}.buttonStyle(.borderedProminent).tint(accentGreen)
        }.padding().background(cardColor).cornerRadius(15).padding(.horizontal)
    }
}

struct ChartSection: View {
    var accentGreen: Color; var cardColor: Color
    var body: some View {
        VStack {
            Text("Verlauf (Bodenfeuchte)").font(.caption).foregroundColor(.gray)
            Chart {
                LineMark(x: .value("h", 1), y: .value("%", 40))
                LineMark(x: .value("h", 2), y: .value("%", 55))
                LineMark(x: .value("h", 3), y: .value("%", 45))
            }
            .frame(height: 120)
            .foregroundColor(accentGreen)
        }.padding().background(cardColor).cornerRadius(15).padding(.horizontal)
    }
}