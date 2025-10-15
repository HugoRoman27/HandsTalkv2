//
//  SidebarView.swift
//  HandsTalk
//
//  Created by Hugo Roman on 14/10/25.
//

import SwiftUI

struct SidebarView: View {
    @Binding var selectedSignType: SignType
    @Binding var isShowing: Bool
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Header del sidebar
            HStack {
                Text("Lengua de Señas")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.textoPrincipal)
                
                Spacer()
                
                Button(action: {
                    withAnimation(.spring()) {
                        isShowing = false
                    }
                }) {
                    Image(systemName: "xmark.circle.fill")
                        .font(.title2)
                        .foregroundColor(.gray)
                }
            }
            .padding()
            .background(Color.fondoApp)
            
            // Opciones LSM/ASL
            VStack(spacing: 12) {
                ForEach(SignType.allCases, id: \.self) { signType in
                    Button(action: {
                        selectedSignType = signType
                        withAnimation(.spring()) {
                            isShowing = false
                        }
                    }) {
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(signType.rawValue)
                                    .font(.headline)
                                    .fontWeight(.semibold)
                                    .foregroundColor(.textoPrincipal)
                                
                                Text(signType.description)
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                            
                            Spacer()
                            
                            if selectedSignType == signType {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundColor(signType.color)
                                    .font(.title3)
                            }
                        }
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(selectedSignType == signType ?
                                    signType.color.opacity(0.1) : Color.fondoApp)
                                .stroke(selectedSignType == signType ?
                                    signType.color : Color.gray.opacity(0.3), lineWidth: 1)
                        )
                    }
                }
            }
            .padding(.horizontal)
            
            Spacer()
            
            // Footer informativo
            VStack(spacing: 8) {
                Text("Mundial México 2026")
                    .font(.caption)
                    .fontWeight(.medium)
                    .foregroundColor(.verdeAgil)
                
                Text("HandsTalk - Inclusión para Todos")
                    .font(.caption2)
                    .foregroundColor(.gray)
            }
            .padding()
        }
        .frame(width: 280)
        .background(Color(.systemBackground))
        .shadow(color: .black.opacity(0.1), radius: 10, x: 5, y: 0)
    }
}
