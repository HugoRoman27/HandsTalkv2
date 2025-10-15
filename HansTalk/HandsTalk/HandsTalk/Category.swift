//
//  Category.swift
//  HandsTalk
//
//  Created by Hugo Roman on 14/10/25.
//

import Foundation
import SwiftUI

// Modelo para categorías
struct Category: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let iconName: String
    let color: Color
    let phrases: [Phrase]
}

// Modelo para frases predefinidas
struct Phrase: Identifiable {
    let id = UUID()
    let text: String
    let translation: String
}

// Gestor de categorías
class CategoryManager: ObservableObject {
    @Published var categories: [Category] = []
    
    init() {
        loadCategories()
    }
    
    private func loadCategories() {
        categories = [
            Category(
                title: "Saludos y Cortesía",
                subtitle: "Interacciones sociales básicas",
                iconName: "hand.wave.fill",
                color: .verdeAgil,
                phrases: [
                    Phrase(text: "Hola", translation: "Hello"),
                    Phrase(text: "Gracias", translation: "Thank you"),
                    Phrase(text: "Por favor", translation: "Please"),
                    Phrase(text: "Buenos días", translation: "Good morning"),
                    Phrase(text: "Buenas tardes", translation: "Good afternoon"),
                    Phrase(text: "Buenas noches", translation: "Good night"),
                    Phrase(text: "Mucho gusto", translation: "Nice to meet you"),
                    Phrase(text: "Disculpa", translation: "Excuse me"),
                    Phrase(text: "Lo siento", translation: "I'm sorry")
                ]
            ),
            
            Category(
                title: "Preguntas Comunes",
                subtitle: "Diálogo e información básica",
                iconName: "questionmark.circle.fill",
                color: .azulConfianza,
                phrases: [
                    Phrase(text: "¿Cómo estás?", translation: "How are you?"),
                    Phrase(text: "¿Dónde está el baño?", translation: "Where is the bathroom?"),
                    Phrase(text: "¿Qué hora es?", translation: "What time is it?"),
                    Phrase(text: "¿Cuánto cuesta?", translation: "How much does it cost?"),
                    Phrase(text: "¿Hablas español?", translation: "Do you speak Spanish?"),
                    Phrase(text: "¿Hablas inglés?", translation: "Do you speak English?"),
                    Phrase(text: "¿Cómo te llamas?", translation: "What's your name?"),
                    Phrase(text: "¿De dónde eres?", translation: "Where are you from?")
                ]
            ),
            
            Category(
                title: "Direcciones y Transporte",
                subtitle: "Moverse por la ciudad",
                iconName: "map.fill",
                color: .rojoPasion,
                phrases: [
                    Phrase(text: "Estadio", translation: "Stadium"),
                    Phrase(text: "Hotel", translation: "Hotel"),
                    Phrase(text: "Aeropuerto", translation: "Airport"),
                    Phrase(text: "Metro", translation: "Subway"),
                    Phrase(text: "Taxi", translation: "Taxi"),
                    Phrase(text: "Autobús", translation: "Bus"),
                    Phrase(text: "Izquierda", translation: "Left"),
                    Phrase(text: "Derecha", translation: "Right"),
                    Phrase(text: "Recto", translation: "Straight ahead")
                ]
            ),
            
            Category(
                title: "Comida y Bebida",
                subtitle: "Restaurantes y alimentación",
                iconName: "fork.knife",
                color: .amarilloAlegria,
                phrases: [
                    Phrase(text: "Agua", translation: "Water"),
                    Phrase(text: "Comida", translation: "Food"),
                    Phrase(text: "Restaurante", translation: "Restaurant"),
                    Phrase(text: "Menú", translation: "Menu"),
                    Phrase(text: "Desayuno", translation: "Breakfast"),
                    Phrase(text: "Almuerzo", translation: "Lunch"),
                    Phrase(text: "Cena", translation: "Dinner"),
                    Phrase(text: "Sin picante", translation: "Not spicy"),
                    Phrase(text: "Vegetariano", translation: "Vegetarian")
                ]
            ),
            
            Category(
                title: "Deportes y Eventos",
                subtitle: "Contexto del Mundial",
                iconName: "soccerball",
                color: .violetaUnion,
                phrases: [
                    Phrase(text: "Gol", translation: "Goal"),
                    Phrase(text: "Partido", translation: "Match"),
                    Phrase(text: "Equipo", translation: "Team"),
                    Phrase(text: "Jugador", translation: "Player"),
                    Phrase(text: "Árbitro", translation: "Referee"),
                    Phrase(text: "Estadio", translation: "Stadium"),
                    Phrase(text: "Bandera", translation: "Flag"),
                    Phrase(text: "Ganar", translation: "Win"),
                    Phrase(text: "Perder", translation: "Lose")
                ]
            ),
            
            Category(
                title: "Salud y Emergencias",
                subtitle: "Situaciones críticas",
                iconName: "cross.case.fill",
                color: .rojoPasion,
                phrases: [
                    Phrase(text: "Ayuda", translation: "Help"),
                    Phrase(text: "Hospital", translation: "Hospital"),
                    Phrase(text: "Médico", translation: "Doctor"),
                    Phrase(text: "Policía", translation: "Police"),
                    Phrase(text: "Ambulancia", translation: "Ambulance"),
                    Phrase(text: "Dolor", translation: "Pain"),
                    Phrase(text: "Accidente", translation: "Accident"),
                    Phrase(text: "Emergencia", translation: "Emergency"),
                    Phrase(text: "Medicamento", translation: "Medicine")
                ]
            )
        ]
    }
    
    func getPhrases(for category: Category) -> [Phrase] {
        return category.phrases
    }
}
