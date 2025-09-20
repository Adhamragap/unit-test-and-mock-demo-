//
//  unitTestDemoTests.swift
//  unitTestDemoTests
//
//  Created by adham ragap on 19/09/2025.
//

import XCTest
@testable import unitTestDemo
class unitTestDemoTests: XCTestCase {
    
    override func setUpWithError() throws {
        
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    func testExample() throws {
        // This is an example of a functional test case.
        // Use XCTAssert and related functions to verify your tests produce the correct results.
    }

    func testPerformanceExample() throws {
        // This is an example of a performance test case.
        measure {
            // Put the code you want to measure the time of here.
        }
    }
    func testUserAuthSucsseValidate (){
        // Given
        let user = User(userName: "adhamR", passWord: "1234567890")
        // When
        let result = user.authenticate()
        // then
        XCTAssertTrue(result, "true when username >5 and password ≥10")
    }
    func testUserAuthFailValidateShortUserName (){
        // Given
        let user = User(userName: "adham", passWord: "1234567890")
        // When
        let result = user.authenticate()
        // then
        XCTAssertFalse(result, "false when username = 5")
    }
    func testUserAuthFailValidateShortPassword (){
        // Given
        let user = User(userName: "adhamR", passWord: "123456")
        // When
        let result = user.authenticate()
        // then
        XCTAssertFalse(result, "false when password < 10 ")
    }
    func testUserValid (){
        // Given
        let user = User(userName: "adhamR", passWord: "1234568901")
        // When
        let validUser = user.authenticate()
        //then
        XCTAssertEqual(validUser,true)
    }
//    func testGrossSalarynil (){
//        let emp = Employee(name: "adham")
//        if emp.grossSalary == nil {
//            XCTFail("grossSalary is nil ")
//        }
//        //XCTAssertNil(emp.grossSalary, "grossSalary should be nil when not set")
//
//    }
    func testEmpAnnualSalaryGreaterThanMinimunAnnual(){
        let emp = Employee(name: "Adham")
        emp.grossSalary = 10_000
        
        
        emp.calcNetSalary()
        
        XCTAssertGreaterThan(emp.annualNetSalary, emp.minAnnualNetSalary,"the annual net salary shoud be greater than minimun annual salary")
    }
    func testEmpAnnualSalarysmallerThanMaxiuiAnnual(){
        let emp = Employee(name: "Adham")
        emp.grossSalary = 10_000
        
        
        emp.calcNetSalary()
        
        XCTAssertLessThan(emp.annualNetSalary, emp.maxAnnualNetSalary,"the annual net salary shoud be smaller than maximum annual salary")
    }
    func testEmpDeductionPercentege(){
        let emp = Employee(name: "Adham")
        emp.grossSalary = 5000
        
        
        emp.calcNetSalary()
        
        XCTAssertEqual(emp.deductionsPersentage,5)
       
    }
    func testFetchData(){
        let exp = expectation(description: "fetch Data from Api")
        ApiHandler.getData(url: "https://dummyjson.com/users") { (user:UsersManager?, err )in
            if let err = err {
                print(err.localizedDescription)
                XCTFail()
            }
            guard let user = user else {return}
            XCTAssert(user.users.count > 0,"Users array should not be empty")
            exp.fulfill()
           
        }
        self.waitForExpectations(timeout: 5)
    }
    func testMockNetwork(){
        var fackNetwork = FakeNetwork(shoudReturnError: false)
        fackNetwork.getMockData(url: "https://dummyjson.com/users") { user, error in
            if let error = error {
                XCTFail()
            }
            guard let user = user else {
                return
            }
            XCTAssert(user.users.isEmpty != nil, "shoud have users")
        }
    }
    
    
}
