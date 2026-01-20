//
//  File.swift
//  
//
//  Created by Emirhan Tunç on 20.01.2026.
//

import Foundation
import CoreLocation


extension CLLocationCoordinate2D: Hashable {
    public static func == (lhs: CLLocationCoordinate2D, rhs: CLLocationCoordinate2D) -> Bool {
        lhs.latitude == rhs.latitude && lhs.longitude == rhs.longitude
    }

    public func hash(into hasher: inout Hasher) {
        hasher.combine(latitude)
        hasher.combine(longitude)
    }
}

public enum SaveRoute: Hashable {
    case map
    case memoryDetail(images: [Data], coordinate: CLLocationCoordinate2D)
}
