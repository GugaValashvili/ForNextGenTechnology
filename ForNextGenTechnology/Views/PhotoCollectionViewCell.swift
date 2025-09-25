//
//  PhotoCollectionViewCell.swift
//  ForNextGenTechnology
//
//  Created by Guga Valashvili on 25.09.25.
//

import UIKit
import Kingfisher

final class PhotoCollectionViewCell: UICollectionViewCell {
    static let reuseIdentifier = "PhotoCell"
    
    private let imageView = UIImageView()
    private let infoLabel = UILabel()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        contentView.backgroundColor = .secondarySystemBackground
        contentView.layer.cornerRadius = 8
        contentView.clipsToBounds = true
        
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.translatesAutoresizingMaskIntoConstraints = false
        
        infoLabel.font = .systemFont(ofSize: 8)
        infoLabel.numberOfLines = 0
        infoLabel.translatesAutoresizingMaskIntoConstraints = false
        
        contentView.addSubview(imageView)
        contentView.addSubview(infoLabel)
        
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: contentView.topAnchor),
            imageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            imageView.heightAnchor.constraint(equalTo: contentView.widthAnchor),
            
            infoLabel.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 4),
            infoLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 4),
            infoLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -4),
            infoLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -4)
        ])
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(with photo: Photo) {
        if let urlString = photo.url, let url = URL(string: urlString) {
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
        infoLabel.text = infoText
    }
}
