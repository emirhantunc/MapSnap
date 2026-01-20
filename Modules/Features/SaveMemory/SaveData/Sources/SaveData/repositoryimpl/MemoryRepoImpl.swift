//
//  File.swift
//  
//
//  Created by Emirhan Tunç on 19.01.2026.
//

import Foundation
import SwiftData
import SaveDomain
import CoreData

@available(iOS 17,*)
public class MemoryRepositoryImpl: MemoryRepository {
    private let modelContext: ModelContext

    public init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }

    public func saveMemory(_ memory: Memory) async throws {
        let entity = MemoryEntity(
            id: memory.id,
            title: memory.title,
            imageData: memory.imageData,
            latitude: memory.latitude,
            longitude: memory.longitude,
            date: memory.date
        )
        modelContext.insert(entity)
        try modelContext.save()
    }

    public func fetchMemories() async throws -> [Memory] {
        let descriptor = FetchDescriptor<MemoryEntity>(
            sortBy: [SortDescriptor(\MemoryEntity.date, order: .reverse)]
        )
        let entities = try modelContext.fetch(descriptor)
        
        return entities.map { Memory(id: $0.id, title: $0.title, imageData: $0.imageData, latitude: $0.latitude, longitude: $0.longitude, date: $0.date) }
    }
}
