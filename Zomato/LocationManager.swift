//
//  LocationManager.swift
//  Zomato
//
//  Created by Mohd Nafishuddin on 15/06/26.
//

import Foundation
import CoreLocation

@Observable
class LocationManager: NSObject, CLLocationManagerDelegate {
    private let manager = CLLocationManager()
    private let geocoder = CLGeocoder()

    var location: CLLocationCoordinate2D?
    var addressText: String = "Detecting location..."
    var isAuthorizationDenied = false

    override init() {
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyBest
    }

    func requestPermission() {
        manager.requestWhenInUseAuthorization()
    }

    func fetchLocation() {
        manager.requestLocation()
    }

    // Called automatically when GPS returns coordinates
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let coordinate = locations.first?.coordinate else { return }
        self.location = coordinate
        reverseGeocode(coordinate: coordinate)  // ← NEW
    }

    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print("Location error: \(error.localizedDescription)")
        addressText = "Location unavailable"
    }

    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        switch manager.authorizationStatus {
        case .authorizedWhenInUse, .authorizedAlways:
            isAuthorizationDenied = false
            fetchLocation()
        case .denied, .restricted:
            isAuthorizationDenied = true
            addressText = "Location access denied"
        default:
            break
        }
    }

    // Converts coordinates → "Koramangala, Bengaluru"
    private func reverseGeocode(coordinate: CLLocationCoordinate2D) {
        let clLocation = CLLocation(
            latitude: coordinate.latitude,
            longitude: coordinate.longitude
        )

        geocoder.reverseGeocodeLocation(clLocation) { [weak self] placemarks, error in
            guard let self else { return }

            if let error {
                print("Geocoding error: \(error.localizedDescription)")
                self.addressText = "Unknown location"
                return
            }

            if let placemark = placemarks?.first {
                let parts = [
                    placemark.subLocality,   // e.g. "Koramangala"
                    placemark.locality       // e.g. "Bengaluru"
                ]
                .compactMap { $0 }

                self.addressText = parts.isEmpty ? "Unknown location" : parts.joined(separator: ", ")
            }
        }
    }
}
