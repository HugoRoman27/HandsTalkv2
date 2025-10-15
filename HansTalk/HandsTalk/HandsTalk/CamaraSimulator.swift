//
//  CamaraSimulator.swift
//  HandsTalk
//
//  Created by Hugo Roman on 14/10/25.
//

import SwiftUI

struct CameraSimulatorView: View {
    @Binding var resultText: String
    @Environment(\.presentationMode) var presentationMode
    @State private var recognizedText = ""
    @State private var isScanning = false
    @State private var showExamples = false
    
    // Textos de ejemplo que simulan lo que vería la cámara
    let exampleTexts = [
        "Hola, ¿dónde está el estadio?",
        "Necesito ayuda por favor",
        "¿Cuánto cuesta la entrada?",
        "Quiero comida mexicana",
        "¿Dónde está el baño más cercano?",
        "Mi nombre es Carlos, mucho gusto",
        "¿A qué hora empieza el partido?",
        "Necesito un taxi para el hotel"
    ]
    
    var body: some View {
        NavigationView {
            ZStack {
                // Simulación de vista de cámara
                VStack(spacing: 0) {
                    // Header de cámara
                    HStack {
                        Text("Cámara OCR")
                            .font(.headline)
                            .foregroundColor(.white)
                        
                        Spacer()
                        
                        Button(action: {
                            presentationMode.wrappedValue.dismiss()
                        }) {
                            Image(systemName: "xmark.circle.fill")
                                .font(.title2)
                                .foregroundColor(.white)
                        }
                    }
                    .padding()
                    .background(Color.black)
                    
                    // Área de vista de cámara simulada
                    ZStack {
                        Rectangle()
                            .fill(Color.black)
                            .overlay(
                                // Simulación de vista de cámara
                                VStack {
                                    Spacer()
                                    
                                    if isScanning {
                                        VStack(spacing: 20) {
                                            ProgressView()
                                                .scaleEffect(1.5)
                                                .tint(.white)
                                            
                                            Text("Escaneando texto...")
                                                .font(.headline)
                                                .foregroundColor(.white)
                                        }
                                    } else {
                                        VStack(spacing: 16) {
                                            Image(systemName: "text.viewfinder")
                                                .font(.system(size: 60))
                                                .foregroundColor(.white.opacity(0.7))
                                            
                                            Text("Apunte la cámara hacia el texto")
                                                .font(.headline)
                                                .foregroundColor(.white)
                                            
                                            Text("En una versión real, aquí se usaría Vision Framework para reconocimiento de texto")
                                                .font(.caption)
                                                .foregroundColor(.white.opacity(0.6))
                                                .multilineTextAlignment(.center)
                                                .padding(.horizontal)
                                        }
                                    }
                                    
                                    Spacer()
                                }
                            )
                        
                        // Marco de escaneo
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.verdeAgil, lineWidth: 3)
                            .frame(width: 250, height: 100)
                            .overlay(
                                Text("Área de texto")
                                    .font(.caption)
                                    .foregroundColor(.verdeAgil)
                                    .padding(4)
                                    .background(Color.black)
                                    .offset(y: -25)
                            )
                    }
                    .frame(height: 400)
                    
                    // Controles
                    VStack(spacing: 20) {
                        if !recognizedText.isEmpty {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Texto reconocido:")
                                    .font(.headline)
                                    .foregroundColor(.textoPrincipal)
                                
                                Text(recognizedText)
                                    .font(.body)
                                    .foregroundColor(.textoPrincipal)
                                    .padding()
                                    .background(Color.gray.opacity(0.1))
                                    .cornerRadius(8)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                            }
                            .padding(.horizontal)
                        }
                        
                        HStack(spacing: 16) {
                            // Botón para simular escaneo
                            Button(action: simulateScanning) {
                                HStack {
                                    Image(systemName: isScanning ? "circle.dashed" : "camera.viewfinder")
                                    Text(isScanning ? "Escaneando..." : "Escanear Texto")
                                }
                                .foregroundColor(.white)
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(isScanning ? Color.orange : Color.verdeAgil)
                                .cornerRadius(12)
                            }
                            .disabled(isScanning)
                            
                            // Botón para usar texto reconocido
                            if !recognizedText.isEmpty {
                                Button(action: useRecognizedText) {
                                    HStack {
                                        Image(systemName: "checkmark.circle.fill")
                                        Text("Usar Texto")
                                    }
                                    .foregroundColor(.white)
                                    .padding()
                                    .frame(maxWidth: .infinity)
                                    .background(Color.azulConfianza)
                                    .cornerRadius(12)
                                }
                            }
                        }
                        .padding(.horizontal)
                        
                        // Ejemplos de texto
                        Button(action: {
                            showExamples.toggle()
                        }) {
                            HStack {
                                Image(systemName: "text.bubble.fill")
                                Text("Ver Ejemplos")
                                Spacer()
                                Image(systemName: "chevron.down")
                                    .rotationEffect(.degrees(showExamples ? 180 : 0))
                            }
                            .foregroundColor(.violetaUnion)
                            .padding()
                        }
                        
                        if showExamples {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Ejemplos de texto que puedes usar:")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                                
                                ScrollView {
                                    LazyVStack(alignment: .leading, spacing: 8) {
                                        ForEach(exampleTexts, id: \.self) { example in
                                            Button(action: {
                                                recognizedText = example
                                            }) {
                                                Text(example)
                                                    .font(.caption)
                                                    .foregroundColor(.textoPrincipal)
                                                    .padding(8)
                                                    .frame(maxWidth: .infinity, alignment: .leading)
                                                    .background(Color.gray.opacity(0.1))
                                                    .cornerRadius(6)
                                            }
                                        }
                                    }
                                }
                                .frame(maxHeight: 150)
                            }
                            .padding(.horizontal)
                        }
                    }
                    .padding(.vertical)
                    .background(Color(.systemGroupedBackground))
                }
            }
            .navigationBarHidden(true)
        }
    }
    
    private func simulateScanning() {
        isScanning = true
        
        // Simula el proceso de escaneo
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            isScanning = false
            // Selecciona un texto aleatorio de los ejemplos
            recognizedText = exampleTexts.randomElement() ?? "Texto de ejemplo reconocido"
        }
    }
    
    private func useRecognizedText() {
        resultText = recognizedText
        presentationMode.wrappedValue.dismiss()
    }
}

struct CameraSimulatorView_Previews: PreviewProvider {
    static var previews: some View {
        CameraSimulatorView(resultText: .constant(""))
    }
}
