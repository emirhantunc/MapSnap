import SwiftUI
import MapKit
import PhotosUI

@available(iOS 17.0,*)
public struct SaveView: View {
    @State private var viewModel: SaveViewModel

    public init(viewModel: SaveViewModel) {
        _viewModel = State(wrappedValue: viewModel)
    }

    public var body: some View {
        MapReader { proxy in
            Map()
                .onTapGesture { screenPosition in
                    if let coordinate = proxy.convert(screenPosition, from: .local) {
                        viewModel.selectedCoordinate = coordinate
                        viewModel.isShowingOptions = true
                    }
                }
                .confirmationDialog("Fotoğraf Kaynağı", isPresented: $viewModel.isShowingOptions) {
                    Button("Galeriden Seç") { viewModel.isShowingGallery = true }
                    Button("Kamerayı Aç") { viewModel.isShowingCamera = true }
                    Button("Vazgeç", role: .cancel) { }
                } message: {
                    Text("Bu lokasyona fotoğraf(lar) ekleyin.")
                }
        }
        .photosPicker(
            isPresented: $viewModel.isShowingGallery,
            selection: $viewModel.imageSelections,
            maxSelectionCount: 10,
            matching: .images
        )
        .sheet(isPresented: $viewModel.isShowingCamera) {
            Text("Kamera kullanımı (UIImagePickerController) entegre edilebilir.")
        }
    }
}
