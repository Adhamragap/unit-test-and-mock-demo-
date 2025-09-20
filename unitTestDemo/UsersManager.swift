//
//  Users.swift
//  unitTestDemo
//
//  Created by adham ragap on 20/09/2025.
//

import Foundation
struct UsersManager:Codable{
   
    var users: [Users]
}
struct Users :Codable{
    var firstName:String
    var lastName:String
    var maidenName:String
}
