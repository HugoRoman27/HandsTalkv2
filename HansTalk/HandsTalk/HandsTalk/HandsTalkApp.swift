//
//  HandsTalkApp.swift
//  HandsTalk
//
//  Created by Hugo Roman on 12/10/25.
//

import SwiftUI

@main
struct HandsTalkApp: App {
    var body: some Scene {
        WindowGroup {
            HomeView() // Cambiar ContentView() por HomeView()
                .preferredColorScheme(.light)
        }
    }
}

// Extensión para la paleta de colores
extension Color {
    // Paleta México 2026 - Colores vibrantes
    static let verdeAgil = Color(red: 0.0, green: 0.66, blue: 0.42)        // #00A86B
    static let rojoPasion = Color(red: 0.89, green: 0.02, blue: 0.07)      // #E30613
    static let azulConfianza = Color(red: 0.0, green: 0.46, blue: 1.0)     // #0076FF
    static let amarilloAlegria = Color(red: 1.0, green: 0.78, blue: 0.17)  // #FFC72C
    static let violetaUnion = Color(red: 0.56, green: 0.34, blue: 0.75)    // #8F57D1
    
    // Colores secundarios
    static let fondoApp = Color(red: 0.97, green: 0.97, blue: 0.98)       // Fondo claro
    static let textoPrincipal = Color(red: 0.13, green: 0.13, blue: 0.13) // Texto oscuro
}
