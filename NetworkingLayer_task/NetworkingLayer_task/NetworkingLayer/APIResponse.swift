//
//  APIResponse.swift
//  NetworkingLayer_task
//
//  Created by Abdulla Alaa on 02/08/2025.
//

import Foundation

struct APIResponse<T: Codable> : Codable{
    
    let data : T
    let message : String?
    let sucsses : Bool?
    
    init(data: T, message: String? = nil, sucsses: Bool? = nil) {
        self.data = data
        self.message = message
        self.sucsses = sucsses
    }
    
}
