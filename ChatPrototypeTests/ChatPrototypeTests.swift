//
//  ChatPrototypeTests.swift
//  ChatPrototypeTests
//
//  Created by Silvia Caraballo Fernandez on 26/5/24.
//

import XCTest
@testable import ChatPrototype

final class ChatPrototypeTests: XCTestCase {

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    func testMessagesAreNotEmpty() throws {
        let view = ContentView()
        XCTAssertFalse(view.messages.isEmpty, "La lista de mensajes no debe estar vacía")
    }

    func testMessageCount() throws {
        let view = ContentView()
        XCTAssertEqual(view.messages.count, 4, "Debe haber exactamente 4 mensajes")
    }

    func testMessageTextsAreNotEmpty() throws {
        let view = ContentView()
        for message in view.messages {
            XCTAssertFalse(message.text.isEmpty, "El texto de cada mensaje no debe estar vacío")
        }
    }

    func testPerformanceExample() throws {
        self.measure {
            _ = ContentView()
        }
    }
}
