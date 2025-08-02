//
//  APIConfiguration.swift
//  NetworkingLayer_task
//
//  Created by Abdulla Alaa on 02/08/2025.
//

import Foundation

protocol APIConfiguration{
    var baseURL : URL {get}
    var defaultHeaders : [String : String] {get}
    var TimeOutInterval : TimeInterval {get}
}



struct DefaultAPIConfiguration : APIConfiguration{
    var baseURL: URL
    
    var defaultHeaders: [String : String]
    
    var TimeOutInterval: TimeInterval
    
    init(baseURL: URL, defaultHeaders: [String : String], TimeOutInterval: TimeInterval) {
        self.baseURL = baseURL
        self.defaultHeaders = defaultHeaders
        self.TimeOutInterval = TimeOutInterval
    }
    
}
