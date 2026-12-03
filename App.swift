import SwiftUI

@main
struct MyCustomApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    @State private var toggle1 = false
    @State private var toggle2 = false
    @State private var sliderValue = 50.0

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Bảng điều khiển tiện ích")) {
                    Toggle("Nhẹ", isOn: $toggle1)
                    Toggle("Bám2", isOn: $toggle2)
Toggle("Sensi", isOn: $toggle1)

                }
                Section(header: Text("Tùy chỉnh thông số: \(Int(sliderValue))")) {
                    Slider(value: $sliderValue, in: 0...100)
                }
            }
            .navigationTitle("MyApp")
        }
    }
}
