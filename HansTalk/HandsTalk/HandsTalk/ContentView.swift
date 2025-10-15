import SwiftUI

struct ContentView: View {
    @StateObject private var translator = SignTranslator()
    @State private var inputText = ""
    @State private var selectedLanguage: Language = .spanish
    @State private var selectedSignType: SignType = .lsm
    @State private var translatedSigns: [Sign] = []
    @State private var isTranslating = false
    @State private var showingSidebar = false
    @State private var showingCamera = false
    @State private var cameraResult = ""
    
    var body: some View {
        ZStack {
            // Fondo de la aplicación
            Color.fondoApp.ignoresSafeArea()
            
            // Contenido principal
            VStack(spacing: 0) {
                // Header mejorado
                headerView
                
                // Contenido desplazable
                ScrollView {
                    VStack(spacing: 20) {
                        // Selector de idioma
                        languageSelectorView
                        
                        // Campo de texto con cámara
                        textInputWithCameraView
                        
                        // Botón de traducción
                        translateButtonView
                        
                        // Resultados
                        resultsView
                    }
                    .padding(.vertical, 20)
                }
            }
            
            // Sidebar overlay
            if showingSidebar {
                Color.black.opacity(0.3)
                    .ignoresSafeArea()
                    .onTapGesture {
                        withAnimation(.spring()) {
                            showingSidebar = false
                        }
                    }
                
                HStack {
                    SidebarView(selectedSignType: $selectedSignType, isShowing: $showingSidebar)
                    Spacer()
                }
                .transition(.move(edge: .leading))
            }
        }
        .gesture(
            DragGesture()
                .onEnded { gesture in
                    if gesture.translation.width > 100 {
                        withAnimation(.spring()) {
                            showingSidebar = true
                        }
                    }
                }
        )
        .sheet(isPresented: $showingCamera) {
            CameraSimulatorView(resultText: $cameraResult)
        }
        .onChange(of: cameraResult) { newValue in
            if !newValue.isEmpty {
                inputText = newValue
            }
        }
    }
    
    // MARK: - Componentes de la UI
    
    private var headerView: some View {
        ZStack {
            // Fondo con gradiente México 2026
            LinearGradient(
                gradient: Gradient(colors: [.verdeAgil, .azulConfianza]),
                startPoint: .leading,
                endPoint: .trailing
            )
            .ignoresSafeArea(edges: .top)
            .frame(height: 120)
            
            VStack(spacing: 12) {
                HStack {
                    Button(action: {
                        withAnimation(.spring()) {
                            showingSidebar.toggle()
                        }
                    }) {
                        Image(systemName: "line.3.horizontal")
                            .font(.title2)
                            .foregroundColor(.white)
                    }
                    
                    Spacer()
                    
                    VStack(spacing: 4) {
                        HStack(spacing: 8) {
                            Image(systemName: "hand.raised.fill")
                                .font(.title3)
                            Text("Traductor Completo")
                                .font(.title2)
                                .fontWeight(.bold)
                        }
                        .foregroundColor(.white)
                        
                        Text(selectedSignType.description)
                            .font(.caption)
                            .foregroundColor(.white.opacity(0.9))
                    }
                    
                    Spacer()
                    
                    // Espacio balanceado
                    Image(systemName: "line.3.horizontal")
                        .font(.title2)
                        .foregroundColor(.clear)
                }
                .padding(.horizontal)
            }
            .padding(.top, 50)
        }
        .frame(height: 120)
    }
    
    private var languageSelectorView: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Idioma de Entrada")
                    .font(.headline)
                    .foregroundColor(.textoPrincipal)
                
                Spacer()
                
                // Indicador del tipo de seña seleccionado
                HStack(spacing: 6) {
                    Circle()
                        .fill(selectedSignType.color)
                        .frame(width: 8, height: 8)
                    Text(selectedSignType.rawValue)
                        .font(.caption)
                        .fontWeight(.medium)
                        .foregroundColor(selectedSignType.color)
                }
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(selectedSignType.color.opacity(0.1))
                .cornerRadius(6)
            }
            
            Picker("Idioma", selection: $selectedLanguage) {
                ForEach(Language.allCases, id: \.self) { language in
                    Text(language.rawValue).tag(language)
                }
            }
            .pickerStyle(SegmentedPickerStyle())
        }
        .padding(.horizontal)
    }
    
    private var textInputWithCameraView: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Texto a Traducir")
                    .font(.headline)
                    .foregroundColor(.textoPrincipal)
                
                Spacer()
                
                // Botón de cámara
                Button(action: {
                    showingCamera = true
                }) {
                    HStack(spacing: 6) {
                        Image(systemName: "camera.fill")
                        Text("Cámara")
                    }
                    .font(.caption)
                    .fontWeight(.medium)
                    .foregroundColor(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(Color.violetaUnion)
                    .cornerRadius(8)
                }
            }
            
            ZStack(alignment: .topLeading) {
                TextEditor(text: $inputText)
                    .frame(height: 120)
                    .padding(12)
                    .background(Color(.systemBackground))
                    .cornerRadius(16)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(Color.azulConfianza.opacity(0.3), lineWidth: 2)
                    )
                    .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 2)
                
                if inputText.isEmpty {
                    Text("Escribe, pega o usa la cámara...")
                        .foregroundColor(.gray)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 20)
                        .allowsHitTesting(false)
                }
            }
        }
        .padding(.horizontal)
    }
    
    private var translateButtonView: some View {
        Button(action: translateText) {
            HStack {
                if isTranslating {
                    ProgressView()
                        .scaleEffect(0.8)
                        .tint(.white)
                } else {
                    Image(systemName: "hand.raised.fill")
                }
                Text("Traducir a \(selectedSignType.rawValue)")
                    .fontWeight(.semibold)
            }
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .padding()
            .background(
                LinearGradient(
                    gradient: Gradient(colors: [.verdeAgil, .azulConfianza]),
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
            .cornerRadius(16)
            .shadow(color: .azulConfianza.opacity(0.4), radius: 8, x: 0, y: 4)
        }
        .padding(.horizontal)
        .disabled(inputText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty || isTranslating)
    }
    
    private var resultsView: some View {
        Group {
            if !translatedSigns.isEmpty {
                VStack(alignment: .leading, spacing: 16) {
                    HStack {
                        Text("Señas Traducidas")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.textoPrincipal)
                        
                        Spacer()
                        
                        Text("\(translatedSigns.count)")
                            .font(.caption)
                            .fontWeight(.medium)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(Color.amarilloAlegria.opacity(0.2))
                            .foregroundColor(.textoPrincipal)
                            .cornerRadius(8)
                    }
                    
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 160))], spacing: 20) {
                        ForEach(translatedSigns) { sign in
                            SignItemView(sign: sign)
                        }
                    }
                }
                .padding(.horizontal)
            } else if isTranslating {
                VStack(spacing: 20) {
                    ProgressView()
                        .scaleEffect(1.5)
                        .tint(.azulConfianza)
                    
                    VStack(spacing: 8) {
                        Text("Traduciendo...")
                            .font(.headline)
                            .foregroundColor(.textoPrincipal)
                        
                        Text("a \(selectedSignType.description)")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                }
                .padding()
            }
        }
    }
    
    // MARK: - Funciones
    //lamada al traductor
    // En el método translateText() de ContentView:
    private func translateText() {
        isTranslating = true
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
            let signs = translator.translateForContentView(  // ⚡ CAMBIA AQUÍ
                text: inputText,
                language: selectedLanguage,
                signType: selectedSignType
            )
            translatedSigns = signs
            isTranslating = false
        }
    }
}
