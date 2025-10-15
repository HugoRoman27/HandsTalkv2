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
    
    // MARK: - Diccionarios para Animaciones (HomeView)
    
    // Diccionario reducido SOLO para animaciones en HomeView
    private let animationDictionary: [String: Sign] = [
        // Saludos y Cortesía
        "hola": Sign(word: "hola", imageName: "hand.wave", videoName: "hola_animation", isFingerspelling: false, signType: .lsm),
        "adiós": Sign(word: "adiós", imageName: "hand.wave", videoName: "adios_animation", isFingerspelling: false, signType: .lsm),
        "gracias": Sign(word: "gracias", imageName: "heart", videoName: "gracias_animation", isFingerspelling: false, signType: .lsm),
        "por favor": Sign(word: "por favor", imageName: "person.crop.circle.badge.checkmark", videoName: "porfavor_animation", isFingerspelling: false, signType: .lsm),
        "buenos días": Sign(word: "buenos días", imageName: "sunrise", videoName: "buenosdias_animation", isFingerspelling: false, signType: .lsm),
        
        // Preguntas Comunes
        "cómo estás": Sign(word: "cómo estás", imageName: "person.crop.circle", videoName: "comestas_animation", isFingerspelling: false, signType: .lsm),
        "dónde está": Sign(word: "dónde está", imageName: "location", videoName: "dondeesta_animation", isFingerspelling: false, signType: .lsm),
        
        // Comida y Bebida
        "agua": Sign(word: "agua", imageName: "drop", videoName: "agua_animation", isFingerspelling: false, signType: .lsm),
        "comida": Sign(word: "comida", imageName: "fork.knife", videoName: "comida_animation", isFingerspelling: false, signType: .lsm),
        
        // Lugares
        "baño": Sign(word: "baño", imageName: "toilet", videoName: "bano_animation", isFingerspelling: false, signType: .lsm),
        "hotel": Sign(word: "hotel", imageName: "bed.double", videoName: "hotel_animation", isFingerspelling: false, signType: .lsm),
        
        // Emergencias
        "ayuda": Sign(word: "ayuda", imageName: "hand.raised", videoName: "ayuda_animation", isFingerspelling: false, signType: .lsm),
        "hospital": Sign(word: "hospital", imageName: "cross.case", videoName: "hospital_animation", isFingerspelling: false, signType: .lsm)
    ]
    
    // MARK: - Alfabeto para Fingerspelling (ContentView)
    
    // Basado en tu implementación original que SÍ funciona
    private let lsmAlphabet: [String: String] = [
        "a": "letra_a", "b": "letra_b", "c": "letra_c", "d": "letra_d", "e": "letra_e",
        "f": "letra_f", "g": "letra_g", "h": "letra_h", "i": "letra_i", "j": "letra_j",
        "k": "letra_k", "l": "letra_l", "m": "letra_m", "n": "letra_n", "o": "letra_o",
        "p": "letra_p", "q": "letra_q", "r": "letra_r", "s": "letra_s", "t": "letra_t",
        "u": "letra_u", "v": "letra_v", "w": "letra_w", "x": "letra_x", "y": "letra_y", "z": "letra_z"
    ]
    
    private let aslAlphabet: [String: String] = [
        "a": "letra_a", "b": "letra_b", "c": "letra_c", "d": "letra_d", "e": "letra_e",
        "f": "letra_f", "g": "letra_g", "h": "letra_h", "i": "letra_i", "j": "letra_j",
        "k": "letra_k", "l": "letra_l", "m": "letra_m", "n": "letra_n", "o": "letra_o",
        "p": "letra_p", "q": "letra_q", "r": "letra_r", "s": "letra_s", "t": "letra_t",
        "u": "letra_u", "v": "letra_v", "w": "letra_w", "x": "letra_x", "y": "letra_y", "z": "letra_z"
    ]
    
    // MARK: - Métodos de Traducción
    
    // Para HomeView - Solo usa animaciones
    func translateForHomeView(text: String, language: Language, signType: SignType) -> [Sign] {
        let cleanedText = text.lowercased().trimmingCharacters(in: .whitespacesAndNewlines)
        
        if cleanedText.isEmpty {
            return []
        }
        
        // Solo busca en el diccionario de animaciones
        if let sign = animationDictionary[cleanedText] {
            return [sign]
        }
        
        // Para palabras no encontradas, muestra animación por defecto
        let defaultSign = Sign(
            word: cleanedText,
            imageName: "questionmark.circle",
            videoName: "default_animation",
            isFingerspelling: false,
            signType: signType
        )
        return [defaultSign]
    }
    
    // Para ContentView - Usa fingerspelling como en tu versión original
    func translateForContentView(text: String, language: Language, signType: SignType) -> [Sign] {
        let cleanedText = text.lowercased().trimmingCharacters(in: .whitespacesAndNewlines)
        
        if cleanedText.isEmpty {
            return []
        }
        
        // Diccionario básico para palabras comunes (igual que tu versión original)
        let basicDictionary: [String: Sign] = [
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
        
        let dictionary = (language == .spanish) ?
            basicDictionary.filter { $0.value.signType == .lsm } :
            basicDictionary.filter { $0.value.signType == .asl }
        
        let alphabet = (signType == .lsm) ? lsmAlphabet : aslAlphabet
        
        // Busca coincidencias exactas primero
        if let sign = dictionary[cleanedText] {
            return [sign]
        }
        
        // Divide en palabras y procesa cada una (COMO TU VERSIÓN ORIGINAL)
        let words = cleanedText.components(separatedBy: .whitespacesAndNewlines)
        var signs: [Sign] = []
        
        for word in words {
            if let sign = dictionary[word] {
                signs.append(sign)
            } else {
                // ⚡ USA FINGERSPELLING CON TUS IMÁGENES - igual que tu versión original
                let letterSigns = fingerspell(word: word, alphabet: alphabet, signType: signType)
                signs.append(contentsOf: letterSigns)
            }
        }
        
        return signs
    }
    
    // Método fingerspell - IDÉNTICO a tu versión original que SÍ funciona
    private func fingerspell(word: String, alphabet: [String: String], signType: SignType) -> [Sign] {
        var letterSigns: [Sign] = []
        
        for character in word {
            let letter = String(character).lowercased()
            if alphabet.keys.contains(letter) {
                let sign = Sign(
                    word: letter.uppercased(),
                    imageName: alphabet[letter],  // ⚡ Esto usa "letra_a", "letra_b", etc.
                    videoName: nil,
                    isFingerspelling: true,
                    signType: signType
                )
                letterSigns.append(sign)
            }
        }
        
        return letterSigns
    }
}
