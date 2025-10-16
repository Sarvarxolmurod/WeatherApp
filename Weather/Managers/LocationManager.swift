//
//  LocationManager.swift
//  Weather
//
//  Created by Kholmurodov Sarvarbek    on 02/10/25.
//

import Foundation
import CoreLocation
import UIKit

class LocationManager : NSObject, CLLocationManagerDelegate {
    
    static let shared = LocationManager()
    
    private let manager = CLLocationManager()
    private var completion : ((CLLocationCoordinate2D)-> Void)?
    
    private override init() {
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyBest
        manager.requestWhenInUseAuthorization()
        
        manager.startUpdatingLocation()
    }
    func requestUserLocation(complition : @escaping(CLLocationCoordinate2D)-> Void){
        self.completion = complition
        manager.startUpdatingLocation()
    }
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        if let location = locations.last{
            completion?(location.coordinate)
            manager.stopUpdatingLocation()
        }
    }
    func locationManager(_ manager: CLLocationManager, didFailWithError error:  Error) {
        print("Location error \(error.localizedDescription)")
    }
    
    
    
}

