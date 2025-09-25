//
//  PhotoDetailViewController.swift
//  ForNextGenTechnology
//
//  Created by Guga Valashvili on 25.09.25.
//

import UIKit
import Kingfisher

final class PhotoDetailViewController: UIViewController {
    private let photo: Photo
    private let imageView = UIImageView()
    private let label = UILabel()
    
    init(photo: Photo) {
        self.photo = photo
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        label.translatesAutoresizingMaskIntoConstraints = false
        label.numberOfLines = 0
        label.textAlignment = .center
        
        view.addSubview(imageView)
        view.addSubview(label)
        
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            imageView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            imageView.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.6),
            
            
            label.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 16),
            label.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            label.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16)
        ])
        
        if let url = URL(string: photo.url ?? "") {
            imageView.kf.setImage(with: url)
        }
        var infoText = ""
        if let author = photo.copyright {
            infoText += "Author: \(author)\n"
        }
        if let date = photo.date {
            infoText += "Date: \(date)\n"
        }
        if let hdurl = photo.hdurl {
            infoText += "HD URL: \(hdurl)\n"
        }
        if let media_type = photo.media_type {
            infoText += "Media Type: \(media_type)\n"
        }
        if let service_version = photo.service_version {
            infoText += "Service Version: \(service_version)\n"
        }
        if let title = photo.title {
            infoText += "Title: \(title)\n"
        }
        if let url = photo.url {
            infoText += "URL: \(url)"
        }
        label.text = infoText
    }
}
