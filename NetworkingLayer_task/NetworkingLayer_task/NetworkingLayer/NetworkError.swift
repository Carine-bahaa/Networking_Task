//
//  NetworkError.swift
//  NetworkingLayer_task
//
//  Created by Abdulla Alaa on 02/08/2025.
//

import Foundation

enum NetworkError : Error, LocalizedError{
    
    case unknwon
    case invalidUrl
    case timeOut
    case decodingError(Error)
    case urlSessionError(Error)
    
    var errorDescription: String?{
        switch self{
        case .decodingError(let error):
            return "failed to pare response \(error.localizedDescription)"
        case .invalidUrl:
            return "invalid URL"
        case .timeOut:
            return "Request TimeOut"
        case .unknwon:
            return "Unknown Error"
        case .urlSessionError(let error):
            return error.localizedDescription
        }
    }
}
