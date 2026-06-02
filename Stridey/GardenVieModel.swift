//
//  GardenVieModel.swift
//  Stridey

import SwiftUI
import CoreLocation
@MainActor
struct Garden: Identifiable, Hashable, Equatable {
    let id: UUID
    let name: String
    let coordinate: CLLocationCoordinate2D
    
    static func ==(thisGarden: Garden, otherGarden: Garden) -> Bool {
        return thisGarden.id == otherGarden.id && thisGarden.name == otherGarden.name
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
        hasher.combine(name)
    }
}

class GardenViewModel: ObservableObject {
    @Published var selectedGarden: Garden? = nil

    // Optionally: Add current location, distance, path, etc.
}
extension GardenViewModel {
    static var preview: GardenViewModel {
        let vm = GardenViewModel()
        vm.selectedGarden = Garden(id: UUID(), name: "Preview Garden", coordinate: CLLocationCoordinate2D(latitude: -37.8, longitude: 144.96))
        return vm
    }
}


