//
//  NetworkError.swift
//  ANZCodingTask
//
//  Created by Neeraj Sonaro on 09/08/25.
//

import Foundation


enum NetworkError: Error, LocalizedError {
    
    case badURL
    case decodingError(Error)
    case requestFailed(Error)
    case serverError(statusCode: Int)
    case unknown

    var errorDescription: String? {
        switch self {
        case .badURL:
            return "Invalid URL"
        case .decodingError(let e):
            return "Failed to parse the response: \(e.localizedDescription)"
        case .requestFailed(let e):
            return "Network request failed: \(e.localizedDescription)"
        case .serverError(let code):
            return "Server returned status code \(code)."
        case .unknown:
            return "Unknown error occurred"
        }
    }
}
