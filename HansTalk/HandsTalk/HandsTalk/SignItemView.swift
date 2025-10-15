import SwiftUI

struct SignItemView: View {
    let sign: Sign
    @State private var showingAnimation = false
    @State private var isPulsing = false
    
    var body: some View {
        VStack(spacing: 12) {
            // Indicador de ANIMACIÓN DISPONIBLE
            if sign.videoName != nil {
                HStack(spacing: 6) {
                    Image(systemName: "play.circle.fill")
                        .font(.caption2)
                    Text("Animación Disponible")
                        .font(.caption2)
                        .fontWeight(.medium)
                }
                .foregroundColor(.white)
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(Color.verdeAgil)
                .cornerRadius(8)
            }
            
            // Contenedor principal con efecto de pulso para animaciones
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color(.systemBackground))
                    .shadow(color: sign.signType.color.opacity(0.3), radius: 8, x: 0, y: 4)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(
                                sign.videoName != nil ?
                                sign.signType.color.opacity(0.6) :
                                Color.gray.opacity(0.3),
                                lineWidth: sign.videoName != nil ? 3 : 1
                            )
                    )
                    .scaleEffect(isPulsing ? 1.02 : 1.0)
                    .animation(
                        sign.videoName != nil ?
                        Animation.easeInOut(duration: 1.5).repeatForever(autoreverses: true) : .default,
                        value: isPulsing
                    )
                
                VStack(spacing: 16) {
                    // Icono de la seña
                    if let imageName = sign.imageName {
                        Image(systemName: imageName)
                            .resizable()
                            .scaledToFit()
                            .frame(height: 50)
                            .foregroundColor(sign.signType.color)
                            .scaleEffect(isPulsing ? 1.1 : 1.0)
                            .animation(
                                sign.videoName != nil ?
                                Animation.easeInOut(duration: 1.0).repeatForever(autoreverses: true) : .default,
                                value: isPulsing
                            )
                    }
                    
                    // Botón para ver animación (solo si tiene animación)
                    if sign.videoName != nil {
                        Button(action: {
                            showingAnimation = true
                        }) {
                            HStack {
                                Image(systemName: "play.circle.fill")
                                Text("Ver Animación")
                            }
                            .font(.subheadline)
                            .fontWeight(.semibold)
                            .foregroundColor(.white)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .background(
                                LinearGradient(
                                    gradient: Gradient(colors: [sign.signType.color, sign.signType.color.opacity(0.8)]),
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .cornerRadius(10)
                            .shadow(color: sign.signType.color.opacity(0.4), radius: 4, x: 0, y: 2)
                        }
                    } else {
                        // Mensaje cuando no hay animación
                        Text("Animación en desarrollo")
                            .font(.caption)
                            .foregroundColor(.orange)
                            .padding(6)
                            .background(Color.orange.opacity(0.1))
                            .cornerRadius(6)
                    }
                }
                .padding(.vertical, 20)
            }
            .frame(height: 160)
            .onAppear {
                if sign.videoName != nil {
                    isPulsing = true
                }
            }
            
            // Palabra con estilo mejorado
            Text(sign.word.capitalized)
                .font(.title3)
                .fontWeight(.bold)
                .foregroundColor(.textoPrincipal)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 8)
        }
        .padding(.horizontal, 8)
        .sheet(isPresented: $showingAnimation) {
            AnimationDetailView(sign: sign)
        }
    }
}

// Nueva vista para mostrar animaciones
struct AnimationDetailView: View {
    let sign: Sign
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        NavigationView {
            VStack(spacing: 30) {
                // Header informativo
                VStack(spacing: 8) {
                    Text(sign.word.capitalized)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(sign.signType.color)
                    
                    Text(sign.signType.description)
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
                .padding(.top, 20)
                
                // Área de animación
                ZStack {
                    RoundedRectangle(cornerRadius: 25)
                        .fill(
                            LinearGradient(
                                gradient: Gradient(colors: [
                                    sign.signType.color.opacity(0.1),
                                    sign.signType.color.opacity(0.05)
                                ]),
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(height: 300)
                        .overlay(
                            RoundedRectangle(cornerRadius: 25)
                                .stroke(sign.signType.color.opacity(0.3), lineWidth: 2)
                        )
                    
                    VStack(spacing: 25) {
                        // Icono animado
                        Image(systemName: sign.imageName ?? "hand.raised.fill")
                            .font(.system(size: 80))
                            .foregroundColor(sign.signType.color)
                            .scaleEffect(1.2)
                        
                        Text("🎬 Animación: \(sign.videoName ?? "default_animation")")
                            .font(.headline)
                            .foregroundColor(.textoPrincipal)
                        
                        Text("En una versión futura, aquí se reproduciría la animación Lottie o video MP4 de la seña real en \(sign.signType.rawValue)")
                            .font(.body)
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                        
                        // Simulación de controles de reproducción
                        HStack(spacing: 30) {
                            Button(action: {}) {
                                Image(systemName: "backward.fill")
                                    .font(.title2)
                                    .foregroundColor(.white)
                                    .padding()
                                    .background(sign.signType.color)
                                    .clipShape(Circle())
                            }
                            
                            Button(action: {}) {
                                Image(systemName: "play.fill")
                                    .font(.title)
                                    .foregroundColor(.white)
                                    .padding(20)
                                    .background(sign.signType.color)
                                    .clipShape(Circle())
                            }
                            
                            Button(action: {}) {
                                Image(systemName: "forward.fill")
                                    .font(.title2)
                                    .foregroundColor(.white)
                                    .padding()
                                    .background(sign.signType.color)
                                    .clipShape(Circle())
                            }
                        }
                    }
                }
                .padding(.horizontal, 20)
                
                Spacer()
                
                // Pie de página informativo
                VStack(spacing: 12) {
                    Text("💡 Para implementar animaciones reales:")
                        .font(.headline)
                        .foregroundColor(.textoPrincipal)
                    
                    Text("1. Agregar archivos Lottie (.json) o videos MP4\n2. Usar LottieView o AVPlayer\n3. Asignar a cada sign.videoName")
                        .font(.caption)
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                }
                .padding()
                
                Button("Cerrar Vista de Animación") {
                    presentationMode.wrappedValue.dismiss()
                }
                .foregroundColor(.white)
                .padding()
                .frame(maxWidth: .infinity)
                .background(sign.signType.color)
                .cornerRadius(12)
                .padding(.horizontal, 20)
                .padding(.bottom, 10)
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cerrar") {
                        presentationMode.wrappedValue.dismiss()
                    }
                    .foregroundColor(sign.signType.color)
                }
            }
        }
    }
}
