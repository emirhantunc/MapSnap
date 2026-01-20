//
//  SwiftUIView.swift
//  
//
//  Created by Emirhan Tunç on 20.01.2026.
//

import SwiftUI
import SaveDomain
import Foundation
import CoreLocation


@available(iOS 17.0, *)
struct DetailSaveView: View {
    @Environment(Router.self) private var router
    @State private var viewModel: DetailViewModel
    
    @State private var isShowingSheet = false
    @State private var selectedIndex: Int? = nil

    init(viewModel: DetailViewModel) {
        _viewModel = State(wrappedValue: viewModel)
    }

    var body: some View {
        ZStack {
            ScrollView {
                LazyVStack(spacing: 15) {
                    ForEach(Array(viewModel.selectedImages.enumerated()), id: \.offset) { index, data in
                        if let uiImage = UIImage(data: data) {
                            Image(uiImage: uiImage)
                                .resizable()
                                .scaledToFill()
                                .frame(maxWidth: .infinity)
                                .frame(height: 250)
                                .clipShape(RoundedRectangle(cornerRadius: 15))
                                .onTapGesture {
                                    selectedIndex = index
                                    isShowingSheet = true
                                }
                        }
                    }
                }
                .padding()
            }
            
            if viewModel.isSaving {
                Color.black.opacity(0.3).ignoresSafeArea()
                ProgressView("Kaydediliyor...")
                    .padding()
                    .background(.ultraThinMaterial)
                    .cornerRadius(10)
            }
        }
        .navigationTitle("Detayları Onayla")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    Task {
                        await viewModel.saveAll {
                            router.popToRoot()
                        }
                    }
                } label: {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.title3)
                }
                .disabled(viewModel.isSaving || viewModel.selectedImages.isEmpty)
            }
        }
        .confirmationDialog("Resim Seçenekleri", isPresented: $isShowingSheet) {
            Button("Not Ekle") {  }
            Button("Sil", role: .destructive) {
                if let index = selectedIndex {
                    viewModel.removeImage(at: index)
                }
            }
            Button("Vazgeç", role: .cancel) { }
        }
    }
}
