//
//  File.swift
//  
//
//  Created by Emirhan Tunç on 19.01.2026.
//

import Foundation
import MapKit
import Observation
import _MapKit_SwiftUI
import MapDomain

@available(iOS 17.0, *)
@Observable
public class MapViewModel {
    public var markers: [MapMarker] = []
    private let repository: MapRepository
    public var cameraPosition: MapCameraPosition = .automatic
    public var selectedMarker: MapMarker? = nil
    
    public init(repository: MapRepository) {
        self.repository = repository
    }
    
    @MainActor
    public func fetchMemories() async {
        do {
            let memories = try await repository.fetchBookMarks()
            
            let groupedDictionary = Dictionary(grouping: memories) { memory in
                "\(memory.latitude)-\(memory.longitude)"
            }
            
            self.markers = groupedDictionary.map { (key, group) in
                let first = group.first!
                return MapMarker(
                    id: key,
                    name: group.count > 1 ? "\(first.title) (\(group.count) Fotoğraf)" : first.title,
                    coordinate: .init(latitude: first.latitude, longitude: first.longitude),
                    imagesData: group.compactMap { $0.imageData }
                )
            }
        } catch {
            print("Veriler çekilemedi: \(error)")
        }
    }
}

public struct MapMarker: Identifiable, Hashable {
    public let id: String
    public let name: String
    public let coordinate: CLLocationCoordinate2D
    public let imagesData: [Data]
    
    public func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
    public static func == (lhs: MapMarker, rhs: MapMarker) -> Bool {
        lhs.id == rhs.id
    }
}
