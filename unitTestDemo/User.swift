//
//  User.swift
//  unitTestDemo
//
//  Created by adham ragap on 19/09/2025.
//

import Foundation
struct User {
    var userName:String
    var passWord :String
    func authenticate () ->Bool {
        if (userName.count > 5 && passWord.count >= 10){
            return true
        }else {
            return false
        }
    }
}
