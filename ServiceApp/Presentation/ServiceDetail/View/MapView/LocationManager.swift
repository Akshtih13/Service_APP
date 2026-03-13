//
//  LocationManager.swift
//  ServiceApp
//
//  Created by akshith kumar on 13/03/26.
//

import Foundation
import Combine
import CoreLocation

class LocationManager: NSObject, ObservableObject {
    
    private let manager = CLLocationManager()
    
    @Published var location: CLLocation?
    @Published var coordinate: CLLocationCoordinate2D?
    
    private var cancellables: Set<AnyCancellable> = []

    override init() {
        super.init()
        manager.delegate = self
        requestLocation()
    }
    
    func requestLocation() {
        manager.requestWhenInUseAuthorization()
    }

}

extension LocationManager: CLLocationManagerDelegate {
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        
        switch manager.authorizationStatus {
            
        case .authorizedWhenInUse, .authorizedAlways:
            manager.startUpdatingLocation()
            
        case .denied, .restricted:
            print("Location permission denied")
            
        case .notDetermined:
            manager.requestWhenInUseAuthorization()
            
        @unknown default:
            break
        }
    }
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        location = locations.first
        coordinate = self.location?.coordinate
        if let co = self.location?.coordinate {
            print("coordinates --------------- \n \(co) \n \(co.latitude) \n \(co.longitude)")
        }
        manager.stopUpdatingLocation()
    }
}
