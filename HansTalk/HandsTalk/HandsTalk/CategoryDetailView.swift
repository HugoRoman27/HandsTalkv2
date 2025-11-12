import SwiftUI

struct CategoryDetailView: View {
    let category: Category
    @StateObject private var translator = SignTranslator()
    @State private var selectedPhrase: Phrase?
    @State private var showingSignView = false
    @State private var selectedSignType: SignType = .lsm
    @State private var translatedSigns: [Sign] = []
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
                                    translateAndShowPhrase(phrase)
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
                    signs: translatedSigns,
                    categoryColor: category.color,
                    isShowing: $showingSignView
                )
            }
        }
        .navigationBarHidden(true)
    }
    
    private func translateAndShowPhrase(_ phrase: Phrase) {
        // ⚡ USA EL MÉTODO PARA HOMEVIEW (ANIMACIONES)
        translatedSigns = translator.translateForHomeView(
            text: phrase.text,
            signType: selectedSignType
        )
        showingSignView = true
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
    let signs: [Sign]
    let categoryColor: Color
    @Binding var isShowing: Bool
    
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
                if !signs.isEmpty {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 16) {
                            ForEach(signs) { sign in
                                VStack(spacing: 8) {
                                    if let imageName = sign.imageName {
                                        if sign.isFingerspelling {
                                            // Para fingerspelling - imágenes PNG
                                            Image(imageName)
                                                .resizable()
                                                .scaledToFit()
                                                .frame(height: 80)
                                        } else {
                                            // Para animaciones - SF Symbols
                                            Image(systemName: imageName)
                                                .resizable()
                                                .scaledToFit()
                                                .frame(height: 60)
                                                .foregroundColor(sign.signType.color)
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
                    
                    Text("Mostrando animación de la seña")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
            }
            .padding()
            .background(Color(.systemBackground))
            .cornerRadius(20)
            .padding(.horizontal, 20)
        }
    }
}
