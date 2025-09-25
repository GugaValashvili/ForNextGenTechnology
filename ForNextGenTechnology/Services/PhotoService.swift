//
//  PhotoService.swift
//  ForNextGenTechnology
//
//  Created by Guga Valashvili on 25.09.25.
//

import Foundation

struct NASAResponse: Codable {
    let copyright: String?
    let date: String?
    let explanation: String?
    let hdurl: String?
    let media_type: String?
    let service_version: String?
    let title: String?
    let url: String?
}

final class NASAService {
    private let apiKey = "KDjdXSLc3adiIYaHdIYg3Y6SPVy8YJQFiLLnsKXk"
    
    func fetchPhotos(page: Int, completion: @escaping (Result<[Photo], Error>) -> Void) {
        let date = Calendar.current.date(byAdding: .day, value: -page, to: Date())!
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        
        let urlString = "https://api.nasa.gov/planetary/apod?api_key=\(apiKey)&date=\(formatter.string(from: date))"
        
        guard let url = URL(string: urlString) else { return }
        
        URLSession.shared.dataTask(with: url) { data, _, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            guard let data = data else { return }
            
            do {
                let decoded = try JSONDecoder().decode(NASAResponse.self, from: data)
                let photo = Photo(copyright: decoded.copyright, date: decoded.date, explanation: decoded.explanation, hdurl: decoded.hdurl, media_type: decoded.media_type, service_version: decoded.service_version, title: decoded.title, url: decoded.url )
                completion(.success([photo]))
            } catch {
                completion(.failure(error))
            }
        }.resume()
    }
}
