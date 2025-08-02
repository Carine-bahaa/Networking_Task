//
//  NetworkClient.swift
//  NetworkingLayer_task
//
//  Created by Abdulla Alaa on 02/08/2025.
//

import Foundation

protocol NetworkClientProtocol {
    
    func request<T : Codable>(_ endpoint : APIendPoint , responseType : T.Type) async throws -> T
}

class NetworkClient : NetworkClientProtocol {
    
    private let configuration : APIConfiguration
    private let urlSession : URLSession
    
    init(configuration: APIConfiguration, urlSession: URLSession) {
        self.configuration = configuration
        self.urlSession = urlSession
    }
    
    func request<T>(_ endpoint: any APIendPoint, responseType: T.Type) async throws -> T where T : Decodable, T : Encodable {
        
        guard let url = buildURL(for: endpoint) else{
            throw NetworkError.unknwon
        }
        let request = try buildURLrequest(url: url, endpoint: endpoint)
        let (data , response) = try await urlSession.data(for: request)
        try validateResponse(response)
        
        return try decodingData(data: data,to: responseType)
        
    }
    
   private func buildURL(for endpoint : APIendPoint) -> URL?{
        return configuration.baseURL.appendingPathComponent(endpoint.path)
    }
    
    private func buildURLrequest(url : URL , endpoint : APIendPoint ) throws -> URLRequest{
        var request = URLRequest(url: url)
        request.httpMethod = endpoint.httpMethod.rawValue
        request.timeoutInterval = configuration.TimeOutInterval
        if let parameters = endpoint.parameters{
            do{
                request.httpBody = try JSONSerialization.data(withJSONObject: parameters , options: [])
            }catch{
                throw NetworkError.invalidUrl
            }
        }
        
        
        return request
    }
    
    private func validateResponse(_ response : URLResponse) throws {
        guard let httpResponse = response as? HTTPURLResponse else{
            throw NetworkError.unknwon
        }
        
        guard 200...299 ~= httpResponse.statusCode else{
            throw NetworkError.unknwon
        }
    }
    
    private func decodingData<T: Codable>(data: Data , to type: T.Type) throws -> T{
        do{
            let decoder = JSONDecoder()
            return try decoder.decode(T.self, from: data)
        }catch{
            throw NetworkError.decodingError(error)
        }
    }
    
}
