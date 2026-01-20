//
//  File.swift
//  
//
//  Created by Emirhan Tunç on 19.01.2026.
//

import Foundation


@available(iOS 17.0, *)
public protocol MemoryRepository {
    func saveMemory(_ memory: Memory) async throws
    func fetchMemories() async throws -> [Memory]
}
