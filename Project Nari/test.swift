//
//  test.swift
//  Project Nari
//
//  Created by Shantanu Bulbule on 11/6/26.
//

import FoundationModels

func testNari() async {

   let model = SystemLanguageModel.default
   guard case .available = model.availability else {
       print("Apple Foundation Model is unavailable.")
       return
   }
   let session = LanguageModelSession(
       instructions: """
       You are Nari, a helpful personal AI assistant.
       Respond clearly and conversationally.
       """
   )
   do {
       let response = try await session.respond(
           to: "Hello Nari! Introduce yourself."
       )
       print(response.content)
   } catch {
       print("Model error: \(error)")
   }

}


