//
//  FakeNetwork.swift
//  unitTestDemoTests
//
//  Created by adham ragap on 20/09/2025.
//

import Foundation
@testable import unitTestDemo
import UIKit
class FakeNetwork {
    var shoudReturnError:Bool
    let userJsonResponse: [Users] =  [Users(firstName: "adham", lastName: "ragap", maidenName: "ali")]
    init(shoudReturnError:Bool){
        self.shoudReturnError = shoudReturnError
    }
    enum ResponseWithError:Error {
        case responseError
    }
}
extension FakeNetwork{
    func getMockData(url: String,complationHandler: @escaping (UsersManager?, Error?)->Void){
        
        if shoudReturnError {
            complationHandler(nil,ResponseWithError.responseError )
        }else {
           // var userArray = [Users]()
            complationHandler(UsersManager.init(users: userJsonResponse),nil)
        }
        
    }
}
