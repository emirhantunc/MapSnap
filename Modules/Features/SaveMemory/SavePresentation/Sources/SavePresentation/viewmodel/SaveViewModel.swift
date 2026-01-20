import SwiftUI
import PhotosUI
import SaveDomain
import CoreLocation

@available(iOS 17.0,*)
@Observable
public class SaveViewModel {
    public var selectedCoordinate: CLLocationCoordinate2D?
    let router : Router
    public var isShowingOptions = false
    public var isShowingGallery = false
    public var isShowingCamera = false
    
    public var imageSelections: [PhotosPickerItem] = [] {
        didSet {
            if !imageSelections.isEmpty {
                Task { await handleMultipleImageSelection(imageSelections) }
            }
        }
    }

    private let repository: MemoryRepository
    private let groupingThreshold: Double = 50.0

    public init(repository: MemoryRepository,router: Router) {
        self.repository = repository
        self.router = router
    }

    private func handleMultipleImageSelection(_ items: [PhotosPickerItem]) async {
        guard let originalCoord = selectedCoordinate else { return }
        let existingMemories = (try? await repository.fetchMemories()) ?? []
        let finalCoordinate = findBestCoordinate(target: originalCoord, in: existingMemories)
        
        var results: [Data] = []
        for item in items {
            if let data = try? await item.loadTransferable(type: Data.self) {
                results.append(data)
            }
        }
        
        let finalImages = results
        await MainActor.run {
            self.imageSelections = []
            router.navigate(to: SaveRoute.memoryDetail(images: finalImages, coordinate: finalCoordinate))
        }
    }

    private func findBestCoordinate(target: CLLocationCoordinate2D, in memories: [Memory]) -> CLLocationCoordinate2D {
        let targetLocation = CLLocation(latitude: target.latitude, longitude: target.longitude)
        
        for memory in memories {
            let memoryLocation = CLLocation(latitude: memory.latitude, longitude: memory.longitude)
            let distance = targetLocation.distance(from: memoryLocation)
            
            if distance <= groupingThreshold {
                return CLLocationCoordinate2D(latitude: memory.latitude, longitude: memory.longitude)
            }
        }
        
        return target
    }
}
