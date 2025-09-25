//
//  ForNextGenTechnologyTests.swift
//  ForNextGenTechnologyTests
//
//  Created by Guga Valashvili on 25.09.25.
//

import XCTest
@testable import ForNextGenTechnology

final class NASAResponseTests: XCTestCase {
    
    func testDecodeNASAResponse() throws {
        let jsonString = """
        {
          "copyright": "John Doe",
          "date": "2023-01-01",
          "explanation": "Test explanation",
          "hdurl": "https://example.com/hd.jpg",
          "media_type": "image",
          "service_version": "v1",
          "title": "Test Title",
          "url": "https://example.com/image.jpg"
        }
        """
        let jsonData = Data(jsonString.utf8)
        
        let decoded = try JSONDecoder().decode(NASAResponse.self, from: jsonData)
        
        XCTAssertEqual(decoded.title, "Test Title")
        XCTAssertEqual(decoded.url, "https://example.com/image.jpg")
        XCTAssertEqual(decoded.media_type, "image")
        XCTAssertEqual(decoded.date, "2023-01-01")
    }
}
