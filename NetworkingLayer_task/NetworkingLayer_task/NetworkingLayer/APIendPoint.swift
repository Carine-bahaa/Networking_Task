//
//  APIendPoint.swift
//  NetworkingLayer_task
//
//  Created by Abdulla Alaa on 02/08/2025.
//

import Foundation

protocol APIendPoint{
    var path : String {get}
    var httpMethod : HTTPMethod {get}
    var parameters : [String : Any]? {get}
    var headers : [String : String]? {get}
}




enum UserAPI : APIendPoint {
    
    case getUsers
    case getUserDetails(id : Int)
    case createUser(user : User)
    case updateUser(id : Int)
    case deleteUser(id : Int)
    
    
    var path: String {
        switch self{
        case .getUsers:
            return "/Users"
        case .getUserDetails(let id):
            return "/Users/\(id)"
        case .createUser:
            return "/User"
        case .updateUser:
            return "/User"
        case .deleteUser:
            return "/User"
        }
    }
    
    
    var httpMethod: HTTPMethod {
        switch self{
        case .getUsers:
            return .get
        case .getUserDetails:
            return .get
        case .createUser:
            return .post
        case .updateUser:
            return .put
        case .deleteUser:
            return .delete
        }
    }
    
    var parameters: [String : Any]? {
        switch self{
        case .createUser(let user):
            return ["username":user.username , "id":user.id , "email":user.email , "company name":user.company.name, "company bs":user.company.bs , "company catch phrase":user.company.catchPhrase ,"phone":user.phone , "name":user.name , "website":user.website , "city":user.address.city , "street":user.address.street , "suite":user.address.suite , "zipcode":user.address.zipcode , "geo lat":user.address.geo.lat , "geo lng":user.address.geo.lng ]
        default:
            return nil
            
        }
    }
    
    var headers: [String : String]?{
        switch self{
        case .getUsers:
            return ["platform":"ios"]
        default:
            return nil
            
        }
    }
    
    
}
