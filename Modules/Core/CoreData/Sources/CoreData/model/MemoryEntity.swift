//
//  File.swift
//  
//
//  Created by Emirhan Tunç on 19.01.2026.
//

import Foundation
import SwiftData


@available(iOS 17,*)
@Model
public final class MemoryEntity {
    @Attribute(.unique) public var id: UUID
    public var title: String
    @Attribute(.externalStorage) public var imageData: Data?
    public var latitude: Double
    public var longitude: Double
    public var date: Date
    
    public init(id: UUID, title: String, imageData: Data?, latitude: Double, longitude: Double, date: Date) {
        self.id = id
        self.title = title
        self.imageData = imageData
        self.latitude = latitude
        self.longitude = longitude
        self.date = date
    }
}
