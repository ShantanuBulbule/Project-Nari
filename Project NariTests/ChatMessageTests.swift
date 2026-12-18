//
//  ChatMessageTests.swift
//  Project Nari
//
//  Created by Shantanu Bulbule on 11/9/26.
//

import Foundation
import Testing
@testable import Project_Nari

struct ChatMessageTests {
    @Test("Stores the supplied message values")
    func storesValues() {
        let id = UUID()
        
        let message = ChatMessage(
            id: id,
            role: .user,
            text: "Hello, Nari!"
        )
        #expect(message.id == id)
        #expect(message.role == .user)
        #expect(message.text == "Hello, Nari!")
    }
    
    @Test("Identity remains stable when streamed text changes")
    func preservesIdentityWhenTextChanges() {
        let id = UUID()
        var message = ChatMessage(
            id: id,
            role: .assistant,
            text: ""
        )
        
        message.text = "Hello"
        message.text = "Hello! How can I help?"
        
        #expect(message.id == id)
        #expect(message.text == "Hello! How can I help?")
    }
    
    @Test("Default Identifiers are unique")
    func createsUniqueDefaultIdentifiers(){
        let first = ChatMessage(role: .user, text: "First")
        let second = ChatMessage(role: .user, text: "Second")
        
        #expect(first.id != second.id)
    }
}
