//
//  MapSnapApp.swift
//  MapSnap
//
//  Created by Emirhan Tunç on 19.01.2026.
//

import SwiftUI
import SwiftData
import MapPresentation
import SavePresentation
import SaveData
import SaveDomain
import CoreData
import MapDomain
import MapData

@main
struct MapSnapApp: App {
    let container: ModelContainer

    init() {
        do {
            container = try ModelContainer(for: MemoryEntity.self)
        } catch {
            fatalError("Veritabanı başlatılamadı: \(error)")
        }
    }

    var body: some Scene {
        WindowGroup {
            let memoryRepo = MemoryRepositoryImpl(modelContext: container.mainContext)
            let mapRepo = MapRepoImpl(modelContext: container.mainContext)
            TabView {
                let mapViewModel = MapViewModel(repository: mapRepo)
                MapView(viewModel: mapViewModel)
                    .tabItem {
                        Label("Anılar", systemImage: "photo.stack.fill")
                    }
            
            
                SaveControllerView(repository: memoryRepo)
                    .tabItem {
                        Label("Keşfet", systemImage: "plus.circle.fill")
                    }
                }
                        .tint(.blue)
            }
                    .modelContainer(container)
    }
}
