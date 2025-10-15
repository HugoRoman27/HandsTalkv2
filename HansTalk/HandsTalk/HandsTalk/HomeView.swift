//
//  HomeView.swift
//  HandsTalk
//
//  Created by Hugo Roman on 14/10/25.
//

import SwiftUI

struct HomeView: View {
    @StateObject private var categoryManager = CategoryManager()
    @State private var selectedCategory: Category?
    @State private var showingCategoryDetail = false
    @State private var navigateToTranslator = false
    
    var body: some View {
        NavigationView {
            ZStack {
                // Fondo de la aplicación
                Color.fondoApp.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 20) {
                        // Header
                        headerView
                        
                        // Categorías en grid
                        categoriesGridView
                        
                        // Acceso rápido al traductor
                        quickAccessView
                    }
                    .padding(.vertical, 20)
                }
                
                // Navegación
                NavigationLink(
                    destination: CategoryDetailView(category: selectedCategory ?? categoryManager.categories[0]),
                    isActive: $showingCategoryDetail
                ) { EmptyView() }
                
                NavigationLink(
                    destination: ContentView(),
                    isActive: $navigateToTranslator
                ) { EmptyView() }
            }
            .navigationBarHidden(true)
        }
    }
    
    // MARK: - Componentes
    
    private var headerView: some View {
        VStack(spacing: 16) {
            HStack(spacing: 12) {
                Image(systemName: "hand.raised.fill")
                    .font(.title)
                    .foregroundColor(.verdeAgil)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text("HandsTalk")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.textoPrincipal)
                    
                    Text("Mundial México 2026 - Inclusión para Todos")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                
                Spacer()
            }
            .padding(.horizontal)
            
            Text("Selecciona una categoría para frases rápidas")
                .font(.subheadline)
                .foregroundColor(.gray)
                .padding(.horizontal)
        }
    }
    
    private var categoriesGridView: some View {
        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
            ForEach(categoryManager.categories) { category in
                CategoryCardView(category: category) {
                    selectedCategory = category
                    showingCategoryDetail = true
                }
            }
        }
        .padding(.horizontal)
    }
    
    private var quickAccessView: some View {
        VStack(spacing: 16) {
            Text("¿Necesitas algo específico?")
                .font(.headline)
                .foregroundColor(.textoPrincipal)
            
            Button(action: {
                navigateToTranslator = true
            }) {
                HStack {
                    Image(systemName: "text.bubble.fill")
                    Text("Traductor Completo")
                    Spacer()
                    Image(systemName: "chevron.right")
                }
                .foregroundColor(.white)
                .padding()
                .background(
                    LinearGradient(
                        gradient: Gradient(colors: [.verdeAgil, .azulConfianza]),
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .cornerRadius(12)
                .shadow(color: .azulConfianza.opacity(0.3), radius: 5, x: 0, y: 2)
            }
            .padding(.horizontal)
        }
    }
}

// Tarjeta de categoría
struct CategoryCardView: View {
    let category: Category
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Image(systemName: category.iconName)
                        .font(.title2)
                        .foregroundColor(.white)
                    
                    Spacer()
                    
                    Text("\(category.phrases.count)")
                        .font(.caption)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .padding(6)
                        .background(Color.white.opacity(0.2))
                        .clipShape(Circle())
                }
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(category.title)
                        .font(.headline)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .lineLimit(2)
                    
                    Text(category.subtitle)
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.9))
                        .lineLimit(2)
                }
            }
            .padding()
            .frame(height: 120)
            .background(
                LinearGradient(
                    gradient: Gradient(colors: [category.color, category.color.opacity(0.8)]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .cornerRadius(16)
            .shadow(color: category.color.opacity(0.3), radius: 5, x: 0, y: 3)
        }
        .buttonStyle(ScaleButtonStyle())
    }
}

// Efecto de escala al presionar
struct ScaleButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
            .animation(.easeInOut(duration: 0.1), value: configuration.isPressed)
    }
}

struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        HomeView()
    }
}
