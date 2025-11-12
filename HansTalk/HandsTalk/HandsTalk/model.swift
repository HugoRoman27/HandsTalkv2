import Foundation
import SwiftUI

// Modelo para representar una seña individual
struct Sign: Identifiable {
    let id = UUID()
    let word: String
    let imageName: String?
    let videoName: String?
    let isFingerspelling: Bool
    let signType: SignType
}

// Enumeración para los idiomas soportados
enum Language: String, CaseIterable {
    case spanish = "Español"
    case english = "English"
    
    var locale: String {
        switch self {
        case .spanish: return "es"
        case .english: return "en"
        }
    }
}

// Enumeración para tipo de lengua de señas
enum SignType: String, CaseIterable {
    case lsm = "LSM"
    case asl = "ASL"
    
    var description: String {
        switch self {
        case .lsm: return "Lengua de Señas Mexicana"
        case .asl: return "American Sign Language"
        }
    }
    
    var color: Color {
        switch self {
        case .lsm: return .rojoPasion
        case .asl: return .azulConfianza
        }
    }
}

// Gestor principal de traducciones
class SignTranslator: ObservableObject {
    
    // MARK: - Diccionario para ANIMACIONES (HomeView)
    private let animationDictionary: [String: Sign] = [
        // Saludos y Cortesía
        "hola": Sign(word: "hola", imageName: "hand.wave", videoName: "hola_animation", isFingerspelling: false, signType: .lsm),
        "adiós": Sign(word: "adiós", imageName: "hand.wave", videoName: "adios_animation", isFingerspelling: false, signType: .lsm),
        "gracias": Sign(word: "gracias", imageName: "heart", videoName: "gracias_animation", isFingerspelling: false, signType: .lsm),
        "por favor": Sign(word: "por favor", imageName: "person.crop.circle.badge.checkmark", videoName: "porfavor_animation", isFingerspelling: false, signType: .lsm),
        "buenos días": Sign(word: "buenos días", imageName: "sunrise", videoName: "buenosdias_animation", isFingerspelling: false, signType: .lsm),
        "buenas tardes": Sign(word: "buenas tardes", imageName: "sun.max", videoName: "buenastardes_animation", isFingerspelling: false, signType: .lsm),
        "buenas noches": Sign(word: "buenas noches", imageName: "moon", videoName: "buenasnoches_animation", isFingerspelling: false, signType: .lsm),
        "mucho gusto": Sign(word: "mucho gusto", imageName: "person.2", videoName: "muchogusto_animation", isFingerspelling: false, signType: .lsm),
        "disculpa": Sign(word: "disculpa", imageName: "person.bust", videoName: "disculpa_animation", isFingerspelling: false, signType: .lsm),
        "lo siento": Sign(word: "lo siento", imageName: "hand.raised", videoName: "losiento_animation", isFingerspelling: false, signType: .lsm),
        
        // Preguntas Comunes
        "cómo estás": Sign(word: "cómo estás", imageName: "person.crop.circle", videoName: "comestas_animation", isFingerspelling: false, signType: .lsm),
        "dónde está": Sign(word: "dónde está", imageName: "location", videoName: "dondeesta_animation", isFingerspelling: false, signType: .lsm),
        "qué hora es": Sign(word: "qué hora es", imageName: "clock", videoName: "quehoraes_animation", isFingerspelling: false, signType: .lsm),
        "cuánto cuesta": Sign(word: "cuánto cuesta", imageName: "dollarsign.circle", videoName: "cuantocuesta_animation", isFingerspelling: false, signType: .lsm),
        "hablas español": Sign(word: "hablas español", imageName: "bubble", videoName: "hablas_animation", isFingerspelling: false, signType: .lsm),
        
        // Comida y Bebida
        "agua": Sign(word: "agua", imageName: "drop", videoName: "agua_animation", isFingerspelling: false, signType: .lsm),
        "comida": Sign(word: "comida", imageName: "fork.knife", videoName: "comida_animation", isFingerspelling: false, signType: .lsm),
        "restaurante": Sign(word: "restaurante", imageName: "building", videoName: "restaurante_animation", isFingerspelling: false, signType: .lsm),
        "menú": Sign(word: "menú", imageName: "list.bullet", videoName: "menu_animation", isFingerspelling: false, signType: .lsm),
        
        // Lugares y Direcciones
        "baño": Sign(word: "baño", imageName: "toilet", videoName: "bano_animation", isFingerspelling: false, signType: .lsm),
        "hotel": Sign(word: "hotel", imageName: "bed.double", videoName: "hotel_animation", isFingerspelling: false, signType: .lsm),
        "estadio": Sign(word: "estadio", imageName: "sportscourt", videoName: "estadio_animation", isFingerspelling: false, signType: .lsm),
        "aeropuerto": Sign(word: "aeropuerto", imageName: "airplane", videoName: "aeropuerto_animation", isFingerspelling: false, signType: .lsm),
        
        // Emergencias
        "ayuda": Sign(word: "ayuda", imageName: "hand.raised", videoName: "ayuda_animation", isFingerspelling: false, signType: .lsm),
        "hospital": Sign(word: "hospital", imageName: "cross.case", videoName: "hospital_animation", isFingerspelling: false, signType: .lsm),
        "policía": Sign(word: "policía", imageName: "shield", videoName: "policia_animation", isFingerspelling: false, signType: .lsm),
        
        // Deportes
        "gol": Sign(word: "gol", imageName: "soccerball", videoName: "gol_animation", isFingerspelling: false, signType: .lsm),
        "partido": Sign(word: "partido", imageName: "timer", videoName: "partido_animation", isFingerspelling: false, signType: .lsm),
        "equipo": Sign(word: "equipo", imageName: "person.3", videoName: "equipo_animation", isFingerspelling: false, signType: .lsm)
    ]
    
    // MARK: - Diccionario básico para FINGERSPELLING (ContentView)
    private let basicDictionary: [String: Sign] = [
        "hola": Sign(word: "hola", imageName: "hand.wave", videoName: nil, isFingerspelling: false, signType: .lsm),
        "gracias": Sign(word: "gracias", imageName: "heart", videoName: nil, isFingerspelling: false, signType: .lsm),
        "agua": Sign(word: "agua", imageName: "drop", videoName: nil, isFingerspelling: false, signType: .lsm),
        "comida": Sign(word: "comida", imageName: "fork.knife", videoName: nil, isFingerspelling: false, signType: .lsm),
        "baño": Sign(word: "baño", imageName: "toilet", videoName: nil, isFingerspelling: false, signType: .lsm),
        "hello": Sign(word: "hello", imageName: "hand.wave", videoName: nil, isFingerspelling: false, signType: .asl),
        "thank you": Sign(word: "thank you", imageName: "heart", videoName: nil, isFingerspelling: false, signType: .asl),
        "water": Sign(word: "water", imageName: "drop", videoName: nil, isFingerspelling: false, signType: .asl),
        "food": Sign(word: "food", imageName: "fork.knife", videoName: nil, isFingerspelling: false, signType: .asl)
    ]
    
    // MARK: - Alfabeto para FINGERSPELLING (usando tus imágenes)
    private let alphabet: [String: String] = [
        "a": "letra_a", "b": "letra_b", "c": "letra_c", "d": "letra_d", "e": "letra_e",
        "f": "letra_f", "g": "letra_g", "h": "letra_h", "i": "letra_i", "j": "letra_j",
        "k": "letra_k", "l": "letra_l", "m": "letra_m", "n": "letra_n", "o": "letra_o",
        "p": "letra_p", "q": "letra_q", "r": "letra_r", "s": "letra_s", "t": "letra_t",
        "u": "letra_u", "v": "letra_v", "w": "letra_w", "x": "letra_x", "y": "letra_y", "z": "letra_z"
    ]
    
    // MARK: - Métodos de Traducción
    
    // Para HomeView - SOLO ANIMACIONES
    func translateForHomeView(text: String, signType: SignType) -> [Sign] {
        let cleanedText = text.lowercased().trimmingCharacters(in: .whitespacesAndNewlines)
        
        if cleanedText.isEmpty {
            return []
        }
        
        // Busca en el diccionario de animaciones
        if let sign = animationDictionary[cleanedText] {
            return [sign]
        }
        
        // Si no encuentra, muestra animación por defecto
        return [Sign(
            word: cleanedText,
            imageName: "questionmark.circle",
            videoName: "default_animation",
            isFingerspelling: false,
            signType: signType
        )]
    }
    
    // Para ContentView - FINGERSPELLING con tus imágenes
    func translateForContentView(text: String, language: Language, signType: SignType) -> [Sign] {
        let cleanedText = text.lowercased().trimmingCharacters(in: .whitespacesAndNewlines)
        
        if cleanedText.isEmpty {
            return []
        }
        
        // Filtra el diccionario básico por idioma
        let filteredDictionary = basicDictionary.filter {
            language == .spanish ? $0.value.signType == .lsm : $0.value.signType == .asl
        }
        
        // Busca la frase completa primero
        if let sign = filteredDictionary[cleanedText] {
            return [sign]
        }
        
        // Divide en palabras
        let words = cleanedText.components(separatedBy: .whitespacesAndNewlines)
        var signs: [Sign] = []
        
        for word in words {
            if let sign = filteredDictionary[word] {
                signs.append(sign)
            } else {
                // ⚡ USA FINGERSPELLING con tus imágenes
                let letterSigns = fingerspell(word: word, signType: signType)
                signs.append(contentsOf: letterSigns)
            }
        }
        
        return signs
    }
    
    // Método fingerspell - USA TUS IMÁGENES
    private func fingerspell(word: String, signType: SignType) -> [Sign] {
        var letterSigns: [Sign] = []
        
        for character in word {
            let letter = String(character).lowercased()
            if let imageName = alphabet[letter] {
                let sign = Sign(
                    word: letter.uppercased(),
                    imageName: imageName,  // "letra_a", "letra_b", etc.
                    videoName: nil,
                    isFingerspelling: true,  // ⚡ IMPORTANTE: marca como fingerspelling
                    signType: signType
                )
                letterSigns.append(sign)
            }
        }
        
        return letterSigns
    }
}
