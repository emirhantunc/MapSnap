//
//  File.swift
//  
//
//  Created by Emirhan Tunç on 19.01.2026.
//

import Foundation


public struct BookMark: Identifiable {
    public let id: UUID
    public let title: String
    public let imageData: Data?
    public let latitude: Double
    public let longitude: Double
    public let date: Date
    
    public init(id: UUID = UUID(), title: String, imageData: Data?, latitude: Double, longitude: Double, date: Date = Date()) {
        self.id = id
        self.title = title
        self.imageData = imageData
        self.latitude = latitude
        self.longitude = longitude
        self.date = date
    }
}
