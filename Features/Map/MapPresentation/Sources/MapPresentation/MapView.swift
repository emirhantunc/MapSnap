import SwiftUI
import MapKit

@available(iOS 17.0, *)
public struct MapView: View {
    @State private var viewModel: MapViewModel
    
    public init(viewModel: MapViewModel) {
        _viewModel = State(wrappedValue: viewModel)
    }
    
    public var body: some View {
        MapReader { proxy in
            Map(selection: $viewModel.selectedMarker) {
                ForEach(viewModel.markers) { marker in
                    Marker(marker.name, coordinate: marker.coordinate)
                        .tag(marker)
                        .tint(.blue)
                }
                
                UserAnnotation()
            }
            .mapControls {
                MapUserLocationButton()
                MapCompass()
            }
        }
        .edgesIgnoringSafeArea(.bottom)
        .sheet(item: $viewModel.selectedMarker) { marker in
            VStack(spacing: 0) {
                Capsule()
                    .fill(Color.secondary.opacity(0.3))
                    .frame(width: 40, height: 6)
                    .padding(.vertical, 12)

                Text(marker.name)
                    .font(.headline)
                    .padding(.bottom, 10)

                ScrollView(.vertical, showsIndicators: false) {
                    LazyVStack(spacing: 15) {
                        ForEach(marker.imagesData, id: \.self) { data in
                            if let uiImage = UIImage(data: data) {
                                Image(uiImage: uiImage)
                                    .resizable()
                                    .scaledToFill()
                                    .frame(maxWidth: UIScreen.main.bounds.width - 40)
                                    .frame(minHeight: 200, maxHeight: 400)
                                    .clipShape(RoundedRectangle(cornerRadius: 15))
                                    .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 2)
                            }
                        }
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 20)
                }
            }
            .presentationDetents([.medium, .large])
            .presentationDragIndicator(.visible)
        }
        .task {
            await viewModel.fetchMemories()
        }
    }
}
