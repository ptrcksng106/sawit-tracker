//
//  Toast.swift
//  SawitTracker
//
//  Created by Patrick Samuel Owen Saritua Sinaga on 24/12/25.
//

import SwiftUI

struct Toast: View {
    let message: String
    let backgroundColor: Color
    var textColor: Color = .deepBlueGray
    
    var body: some View {
        Text(message)
            .font(.regular(size: 16))
            .foregroundStyle(textColor)
            .padding(.vertical, 12)
            .padding(.horizontal, 16)
            .background(
                Capsule()
                    .fill(backgroundColor)
            )
            .shadow(radius: 4)
            .transition(.move(edge: .top).combined(with: .opacity))
    }
}

struct ToastModifier: ViewModifier {
    @Binding var isPresented: Bool
    let message: String
    let backgroundColor: Color
    var textColor: Color = .deepBlueGray
    let duration: Double
    
    func body(content: Content) -> some View {
        ZStack {
            content
            
            if isPresented {
                VStack {
                    Toast(
                        message: message,
                        backgroundColor: backgroundColor,
                        textColor: textColor
                    )
                    Spacer()
                }
                .onAppear {
                    DispatchQueue.main.asyncAfter(deadline: .now() + duration) {
                        withAnimation {
                            isPresented = false
                        }
                    }
                }
            }
        }
        .animation(.easeInOut, value: isPresented)
    }
}
