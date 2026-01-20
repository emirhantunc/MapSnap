//
//  File.swift
//  
//
//  Created by Emirhan Tunç on 20.01.2026.
//

import SaveDomain
import Observation
import CoreLocation

@available(iOS 17.0, *)
@Observable
public class DetailViewModel {
    public var selectedImages: [Data]
    private let coordinate: CLLocationCoordinate2D
    private let repository: MemoryRepository
    
    public var isSaving: Bool = false
    public var errorMessage: String? = nil
    
    public init(images: [Data], coordinate: CLLocationCoordinate2D, repository: MemoryRepository) {
        self.selectedImages = images
        self.coordinate = coordinate
        self.repository = repository
    }
    
    public func removeImage(at index: Int) {
        guard selectedImages.indices.contains(index) else { return }
        selectedImages.remove(at: index)
    }
    
    @MainActor
    public func saveAll(completion: @escaping () -> Void) async {
        isSaving = true
        errorMessage = nil
        
        do {
            for data in selectedImages {
                let newMemory = Memory(
                    title: "Yeni Anı",
                    imageData: data,
                    latitude: coordinate.latitude,
                    longitude: coordinate.longitude
                )
                try await repository.saveMemory(newMemory)
            }
            isSaving = false
            completion()
        } catch {
            isSaving = false
            errorMessage = "Kayıt sırasında bir hata oluştu: \(error.localizedDescription)"
        }
    }
}
