import SwiftUI
import CoreLocation

@main
struct Stridey2App: App {
    @StateObject private var gardenViewModel = GardenViewModel()
    @StateObject private var locationManager = LocationManager()

    var body: some Scene {
        WindowGroup {
            NavigationStack {
                WelcomeView()
                    .environmentObject(gardenViewModel)
                    .environmentObject(locationManager)
            }
        }
    }
}
