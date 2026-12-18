//
//  ChatMessage.swift
//  Project Nari
//  Description: Defines the data shape for one message
//  Created by Shantanu Bulbule on 11/9/26.
//

import Foundation
// Identifiable lets SwiftUI track each message by id
// Equatable makes state transitions easy to test
nonisolated struct ChatMessage: Identifiable, Equatable {
    enum Role: Equatable {
        case user
        case assistant
    }
    // id is a stored constant so it remains stable when streamed text changes
    let id: UUID
    // role describles who created the message without introducing Foundation Models types into the UI model
    let role: Role
    // text is mutable because an assistant message will grow during streaming
    var text: String
    
    init(
        id: UUID = UUID(),
        role: Role,
        text: String
    ) {
        self.id = id
        self.role = role
        self.text = text
    }
}
