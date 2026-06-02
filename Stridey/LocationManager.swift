//
//  LocationManager.swift
//  Stridey


import SwiftUI
import CoreLocation
import Foundation

class LocationManager: NSObject, ObservableObject, CLLocationManagerDelegate {
    private var locationManager = CLLocationManager()
    private var lastLocation: CLLocation?

    @Published var userLocation: CLLocationCoordinate2D?
    @Published var totalDistance: Double = 0.0

    override init() {
        super.init()
        locationManager.delegate = self
        locationManager.desiredAccuracy = kCLLocationAccuracyBest
        locationManager.requestWhenInUseAuthorization()
        locationManager.startUpdatingLocation()
    }

    func startUpdatingLocation() {
        locationManager.startUpdatingLocation()
    }

    func stopUpdatingLocation() {
        locationManager.stopUpdatingLocation()
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let newLocation = locations.last else { return }

        // ✅ Update userLocation (for garden distance display)
        userLocation = newLocation.coordinate

        // ✅ Continue calculating total distance moved
        if let last = lastLocation {
            let distance = newLocation.distance(from: last)
            totalDistance += distance
        }

        lastLocation = newLocation
    }
}

extension LocationManager {
    static var preview: LocationManager {
        let manager = LocationManager()
        manager.userLocation = CLLocationCoordinate2D(latitude: -37.8136, longitude: 144.9631)
        manager.totalDistance = 0.0
        return manager
    }
}


