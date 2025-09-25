//
//  PhotosViewModel.swift
//  ForNextGenTechnology
//
//  Created by Guga Valashvili on 25.09.25.
//

import Foundation

final class PhotosViewModel {
    private let service = NASAService()
    private(set) var photos: [Photo] = []
    private var currentPage = 1
    private var isLoading = false
    var onUpdate: (() -> Void)?
    var onError: ((Error) -> Void)?
    
    func refresh() {
        photos.removeAll()
        currentPage = 1
        onUpdate?()
        loadPhotos(page: 1)
    }
    
    func loadMoreIfNeeded(currentIndex: Int) {
        guard !isLoading, currentIndex >= photos.count - 3 else { return }
        loadPhotos(page: currentPage + 1)
    }
    
    private func loadPhotos(page: Int) {
        isLoading = true
        service.fetchPhotos(page: page) { [weak self] result in
            guard let self = self else { return }
            self.isLoading = false
            switch result {
            case .success(let newPhotos):
                if page == 1 {
                    self.photos = newPhotos
                } else {
                    self.photos.append(contentsOf: newPhotos)
                }
                self.currentPage = page
                DispatchQueue.main.async {
                    self.onUpdate?()
                }
            case .failure(let error):
                DispatchQueue.main.async {
                    self.onError?(error)
                }
            }
        }
    }
}
