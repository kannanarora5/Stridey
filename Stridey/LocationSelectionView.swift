//
//  LocationSelectionView.swift
//  Stridey2
//

import SwiftUI
import MapKit
import CoreLocation

struct LocationSelectionView: View {
    @EnvironmentObject var viewModel: GardenViewModel
    @EnvironmentObject var locationManager: LocationManager
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: -37.8136, longitude: 144.9631),
        span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
    )
    @State private var isNavigating = false
    
    let gardenLocations = [
        Garden(id: UUID(), name: "Carlton Garden", coordinate: CLLocationCoordinate2D(latitude: -37.8064, longitude: 144.9718)),
        Garden(id: UUID(), name: "Fitzroy Garden", coordinate: CLLocationCoordinate2D(latitude: -37.8138, longitude: 144.983)),
        Garden(id: UUID(), name: "Flagstaff Garden", coordinate: CLLocationCoordinate2D(latitude: -37.8100, longitude: 144.9556)),
        Garden(id: UUID(), name: "Lincoln Square", coordinate: CLLocationCoordinate2D(latitude: -37.806, longitude: 144.963))
    ]
    
    // Helper: distance in KM from user location
    func distanceFromUser(to garden: Garden) -> String {
        guard let userLocation = locationManager.userLocation else { return "...km" }
        
        let userLoc = CLLocation(latitude: userLocation.latitude, longitude: userLocation.longitude)
        let gardenLoc = CLLocation(latitude: garden.coordinate.latitude, longitude: garden.coordinate.longitude)
        
        let distanceInMeters = userLoc.distance(from: gardenLoc)
        let distanceInKm = distanceInMeters / 1000
        
        return String(format: "%.2f km", distanceInKm)
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(red: 0.616, green: 0.769, blue: 0.710)
                    .ignoresSafeArea()
//                Image("cloudbg")
//                    .resizable()
//                    .scaledToFit()
//                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 10) {
                        Text("Choice of your Location")
                            .font(.system(size: 36, weight: .semibold))
                            .foregroundColor(Color(red: 0.055, green: 0.153, blue: 0.145))

                        Map {

                        }
                        .frame(width: 330, height: 300)
                        .cornerRadius(15)

                        ForEach(gardenLocations) { garden in
                            Button {
                                viewModel.selectedGarden = garden
                                isNavigating = true
                                //                                print("\(viewModel.selectedGarden?.id ?? "Nothing")")
                            } label: {
                                ZStack {
                                    RoundedRectangle(cornerRadius: 8)
                                        .foregroundStyle(viewModel.selectedGarden?.id == garden.id ? Color(red: 0.85, green: 0.82, blue: 0.76) : Color(red: 0.937, green: 0.898, blue: 0.847))
                                    //                                        .animation(.easeInOut, value: viewModel.GardenViewModel)
                                        .frame(width: 350, height: 60)

                                    HStack(spacing: 8) {
                                        Image(systemName: "flag.pattern.checkered")
                                            .foregroundColor(Color(red: 0.055, green: 0.153, blue: 0.145))
                                            .padding(.leading,12)

                                        Text(garden.name)
                                            .font(.system(size: 18))
                                            .foregroundColor(Color(red: 0.055, green: 0.153, blue: 0.145))
                                            .fontWeight(.semibold)

                                        Text(distanceFromUser(to: garden))
                                            .font(.system(size: 24))
                                            .foregroundColor(.gray)

                                        Spacer()
                                    }
                                }
                            }
                            .padding(.horizontal, 10)
                        }
                        .padding(.horizontal)
                    }
                    NavigationLink(value: viewModel.selectedGarden) {
                        Text("GO")
                            .font(.system(size: 24))
                            .fontWeight(.semibold)
                            .frame(width: 80, height: 35)
                            .padding(.horizontal, 32)
                            .padding(.vertical, 10)
                            .background(Color(red: 0.282, green: 0.506, blue: 0.118))
                            .foregroundStyle(Color(red: 0.937, green: 0.898, blue: 0.847))
                            .background(Color.strideyCream)
                            .cornerRadius(6)
                            .shadow(radius: 2)
                    }
                }
            }
            .navigationDestination(for: Garden.self) { garden in
                ActivityView(selectedLocation: garden)
            }
            .navigationBarHidden(true)
        }
    }
}


#Preview {
    NavigationStack {
        LocationSelectionView()
            .environmentObject(GardenViewModel())
            .environmentObject(LocationManager.preview)  // ✅ Use your extension safely
    }
}





