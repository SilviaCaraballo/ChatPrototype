//
//  ContentView.swift
//  ChatPrototype
//
//  Created by Silvia Caraballo Fernandez on 26/5/24.
//

import SwiftUI

struct ChatMessage {
    let text: String
    let color: Color
    let shadowColor: Color
}

struct ContentView: View {
    let messages: [ChatMessage] = [
        ChatMessage(text: "Hola Bienvenido a mi chat!", color: .yellow, shadowColor: .orange),
        ChatMessage(text: "¿Hay alguien ahi?", color: .teal, shadowColor: .blue),
        ChatMessage(text: "Hola me llamo Ana, soy de Londres, y estoy estudiando en la universidad", color: .gray, shadowColor: .black),
        ChatMessage(text: "Hola me llamo Daniel, soy Español, y trabajo como desarrollador aqui en España", color: .red, shadowColor: .indigo)
    ]

    var body: some View {
        // espacio entre las burbujas
        VStack(spacing: 30) {
            ForEach(messages, id: \.text) { message in
                Text(message.text)
                    .padding()
                    // damos a la burbuja de chat un color y una forma
                    .background(message.color, in: RoundedRectangle(cornerRadius: 8))
                    .shadow(color: message.shadowColor, radius: 12, x: 0.1, y: 0.2)
                    .accessibilityLabel(message.text)
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
