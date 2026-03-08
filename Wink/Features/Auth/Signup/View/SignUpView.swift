//
//  SignUpView.swift
//  Wink
//
//  Created by Yokogawa on 04/03/26.
//

import SwiftUI

struct SignUpView: View {
    @Environment(\.dismiss) private var dismiss
    @StateObject private var vm = SignUpViewModel()
    
    @State private var logoScale: CGFloat = 0.7
    @State private var contentOffset: CGFloat = 40
    @State private var contentOpacity: Double = 0
    
    var body: some View {
        ZStack {
            Theme.Colors.bgSecondary.ignoresSafeArea()
            RadialGradient(
                colors: [Color(hex: "#6C63FF").opacity(0.12), .clear],
                center: .top, startRadius: 0, endRadius: 380
            ).ignoresSafeArea()
            
            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    Spacer().frame(height: 64)
                    LogoSection(logoScale: logoScale)
                    Spacer().frame(height: 48)
                    SignupFormSection(vm: vm)
                        .padding(.horizontal, Theme.Spacing.base)
                    Spacer().frame(height: 20)
                    
                    if vm.currentStep == .nameEmail {
                        SocialSection()
                            .padding(.horizontal, Theme.Spacing.base)
                            .transition(
                                .asymmetric(
                                    insertion: .opacity.combined(with: .move(edge: .bottom)),
                                    removal: .opacity.combined(with: .move(edge: .bottom))
                                )
                            )
                    }
                    
                    Spacer().frame(height: 32)
                }
                .animation(.easeIn(duration: 0.15), value: vm.currentStep)
            }
            .offset(y: contentOffset)
            .opacity(contentOpacity)
        }
        .onAppear {
            withAnimation(Theme.Animation.bounce) { logoScale = 1.0 }
            withAnimation(Theme.Animation.smooth.delay(0.15)) {
                contentOffset = 0
                contentOpacity = 1
            }
        }
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button {
                    vm.reset()
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left").tint(Theme.Colors.accentDeep)
                    if #available(iOS 26, *) {
                        Text("Create Account")
                    }
                }
            }
        }
    }
}

#Preview("Light") {
    SignUpView()
        .preferredColorScheme(.light)
}

#Preview("Dark") {
    SignUpView()
        .preferredColorScheme(.dark)
}
