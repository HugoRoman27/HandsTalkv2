import SwiftUI

struct SignItemView: View {
    let sign: Sign
    
    var body: some View {
        VStack(spacing: 12) {
            // Indicador de FINGERSPELLING (solo para ContentView)
            if sign.isFingerspelling {
                Text("Fingerspelling")
                    .font(.caption2)
                    .fontWeight(.medium)
                    .foregroundColor(.white)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.violetaUnion)
                    .cornerRadius(8)
            }
            
            // Contenedor principal
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color(.systemBackground))
                    .shadow(color: .black.opacity(0.1), radius: 4, x: 0, y: 2)
                
                VStack(spacing: 8) {
                    // Imagen - COMPORTAMIENTO DIFERENTE
                    if let imageName = sign.imageName {
                        if sign.isFingerspelling {
                            // ⚡ FINGERSPELLING: Usa tus imágenes PNG
                            Image(imageName)
                                .resizable()
                                .scaledToFit()
                                .frame(height: 80)
                                .padding(.horizontal, 8)
                        } else {
                            // ANIMACIONES: Usa SF Symbols
                            Image(systemName: imageName)
                                .resizable()
                                .scaledToFit()
                                .frame(height: 60)
                                .foregroundColor(sign.signType.color)
                                .padding(.horizontal, 8)
                        }
                    } else {
                        // Fallback
                        Image(systemName: "hand.raised.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 50)
                            .foregroundColor(.gray)
                            .padding(.horizontal, 8)
                    }
                }
                .padding(.vertical, 16)
            }
            .frame(height: sign.isFingerspelling ? 140 : 120)
            
            // Palabra
            Text(sign.word.capitalized)
                .font(sign.isFingerspelling ? .title2 : .headline)
                .fontWeight(sign.isFingerspelling ? .bold : .regular)
                .foregroundColor(.primary)
                .multilineTextAlignment(.center)
        }
        .padding(.horizontal, 8)
    }
}
