//
//  File.swift
//  
//
//  Created by Emirhan Tunç on 19.01.2026.
//

import Foundation
import MapDomain
import CoreData
import SwiftData

@available(iOS 17,*)
public class MapRepoImpl : MapRepository{
    private let modelContext: ModelContext

    public init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }
    
    public func fetchBookMarks() async throws -> [BookMark] {
        let descriptor = FetchDescriptor<MemoryEntity>(
            sortBy: [SortDescriptor(\MemoryEntity.date, order: .reverse)]
        )
        let entities = try modelContext.fetch(descriptor)
        
        return entities.map { BookMark(id: $0.id, title: $0.title, imageData: $0.imageData, latitude: $0.latitude, longitude: $0.longitude, date: $0.date) }
    }
}
