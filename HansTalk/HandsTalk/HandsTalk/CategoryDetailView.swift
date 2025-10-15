//
//  CategoryDetailView.swift
//  HandsTalk
//
//  Created by Hugo Roman on 14/10/25.
//

import SwiftUI

struct CategoryDetailView: View {
    let category: Category
    @StateObject private var translator = SignTranslator()
    @State private var selectedPhrase: Phrase?
    @State private var showingSignView = false
    @State private var selectedSignType: SignType = .lsm
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        ZStack {
            Color.fondoApp.ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Header
                HStack {
                    Button(action: {
                        presentationMode.wrappedValue.dismiss()
                    }) {
                        Image(systemName: "chevron.left")
                            .font(.headline)
                            .foregroundColor(.textoPrincipal)
                    }
                    
                    Spacer()
                    
                    VStack(spacing: 4) {
                        Text(category.title)
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.textoPrincipal)
                        
                        Text(category.subtitle)
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                    
                    Spacer()
                    
                    // Selector LSM/ASL
                    Menu {
                        Picker("Selecciona lengua", selection: $selectedSignType) {
                            ForEach(SignType.allCases, id: \.self) { type in
                                Label(type.rawValue, systemImage: "hand.raised.fill")
                                    .tag(type)
                            }
                        }
                    } label: {
                        HStack(spacing: 6) {
                            Circle()
                                .fill(selectedSignType.color)
                                .frame(width: 8, height: 8)
                            Text(selectedSignType.rawValue)
                                .font(.caption)
                                .fontWeight(.medium)
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(selectedSignType.color.opacity(0.1))
                        .cornerRadius(8)
                    }
                }
                .padding()
                .background(Color(.systemBackground))
                .shadow(color: .black.opacity(0.05), radius: 2, x: 0, y: 2)
                
                // Lista de frases
                ScrollView {
                    LazyVStack(spacing: 12) {
                        ForEach(category.phrases) { phrase in
                            PhraseRowView(
                                phrase: phrase,
                                categoryColor: category.color,
                                action: {
                                    selectedPhrase = phrase
                                    showingSignView = true
                                }
                            )
                        }
                    }
                    .padding()
                }
            }
            
            // Vista de seña
            if let phrase = selectedPhrase, showingSignView {
                SignOverlayView(
                    phrase: phrase,
                    signType: selectedSignType,
                    categoryColor: category.color,
                    isShowing: $showingSignView
                )
            }
        }
        .navigationBarHidden(true)
    }
}

// Fila de frase
struct PhraseRowView: View {
    let phrase: Phrase
    let categoryColor: Color
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 16) {
                // Indicador visual
                RoundedRectangle(cornerRadius: 4)
                    .fill(categoryColor)
                    .frame(width: 4)
                    .frame(height: 40)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(phrase.text)
                        .font(.body)
                        .fontWeight(.medium)
                        .foregroundColor(.textoPrincipal)
                    
                    Text(phrase.translation)
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                
                Spacer()
                
                Image(systemName: "hand.raised.fill")
                    .font(.headline)
                    .foregroundColor(categoryColor)
            }
            .padding()
            .background(Color(.systemBackground))
            .cornerRadius(12)
            .shadow(color: .black.opacity(0.05), radius: 2, x: 0, y: 1)
        }
        .buttonStyle(ScaleButtonStyle())
    }
}

// Overlay para mostrar la seña
struct SignOverlayView: View {
    let phrase: Phrase
    let signType: SignType
    let categoryColor: Color
    @Binding var isShowing: Bool
    @StateObject private var translator = SignTranslator()
    @State private var translatedSigns: [Sign] = []
    
    var body: some View {
        ZStack {
            // Fondo semitransparente
            Color.black.opacity(0.4)
                .ignoresSafeArea()
                .onTapGesture {
                    isShowing = false
                }
            
            // Tarjeta de seña
            VStack(spacing: 20) {
                // Header
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(phrase.text)
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.textoPrincipal)
                        
                        Text(phrase.translation)
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                    
                    Spacer()
                    
                    Button(action: {
                        isShowing = false
                    }) {
                        Image(systemName: "xmark.circle.fill")
                            .font(.title2)
                            .foregroundColor(.gray)
                    }
                }
                
                // Señas traducidas
                if !translatedSigns.isEmpty {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 16) {
                            ForEach(translatedSigns) { sign in
                                VStack(spacing: 8) {
                                    if let imageName = sign.imageName {
                                        if sign.isFingerspelling {
                                            Image(imageName)
                                                .resizable()
                                                .scaledToFit()
                                                .frame(height: 80)
                                        } else {
                                            Image(systemName: imageName)
                                                .resizable()
                                                .scaledToFit()
                                                .frame(height: 60)
                                                .foregroundColor(signType.color)
                                        }
                                    }
                                    
                                    Text(sign.word.capitalized)
                                        .font(.caption)
                                        .fontWeight(.medium)
                                        .foregroundColor(.textoPrincipal)
                                }
                                .padding()
                                .background(Color(.systemBackground))
                                .cornerRadius(12)
                                .shadow(color: .black.opacity(0.1), radius: 3, x: 0, y: 2)
                            }
                        }
                    }
                } else {
                    ProgressView()
                        .scaleEffect(1.2)
                }
                
                // Información
                HStack {
                    Image(systemName: "info.circle.fill")
                        .foregroundColor(categoryColor)
                    
                    Text("Mostrando señas en \(signType.rawValue)")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
            }
            .padding()
            .background(Color(.systemBackground))
            .cornerRadius(20)
            .padding(.horizontal, 20)
            .onAppear {
                translatePhrase()
            }
        }
    }
    
    // En el método translatePhrase() de CategoryDetailView:
    private func translatePhrase() {
        let language: Language = phrase.text.contains("¿") || phrase.text.contains("á") ? .spanish : .english
        translatedSigns = translator.translateForHomeView(  // ⚡ CAMBIA AQUÍ
            text: phrase.text,
            language: language,
            signType: signType
        )
    }
    
    struct CategoryDetailView_Previews: PreviewProvider {
        static var previews: some View {
            let sampleCategory = Category(
                title: "Saludos",
                subtitle: "Frases básicas",
                iconName: "hand.wave",
                color: .blue,
                phrases: [Phrase(text: "Hola", translation: "Hello")]
            )
            return CategoryDetailView(category: sampleCategory)
        }
    }
}
