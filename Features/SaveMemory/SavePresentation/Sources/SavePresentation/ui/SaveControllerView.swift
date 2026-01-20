//
//  File.swift
//  
//
//  Created by Emirhan Tunç on 20.01.2026.
//

import SwiftUI
import SaveDomain

public struct SaveControllerView: View {
    @State private var router = Router()
    @State private var saveViewModel: SaveViewModel
    private let repository: MemoryRepository

    public init(repository: MemoryRepository) {
        let initialRouter = Router()
        self.repository = repository
        self._router = State(wrappedValue: initialRouter)
        self._saveViewModel = State(wrappedValue: SaveViewModel(repository: repository, router: initialRouter))
    }
    
    public var body: some View {
        NavigationStack(path: $router.path) {
            SaveView(viewModel: saveViewModel)
                .navigationDestination(for: SaveRoute.self) { route in
                    switch route {
                    case .map:
                        EmptyView()
                        
                    case .memoryDetail(let images, let coordinate):
                      
                        let detailVM = DetailViewModel(
                            images: images,
                            coordinate: coordinate,
                            repository: repository
                        )
                        
                       
                        DetailSaveView(viewModel: detailVM)
                    }
                }
        }
        .environment(router)
    }
}
