
import SwiftUI

struct LoginView: View {

    @StateObject private var vm = LoginViewModel()
    
    @State private var logoScale: CGFloat      = 0.7
    @State private var contentOffset: CGFloat  = 40
    @State private var contentOpacity: Double  = 0

    var body: some View {
        ZStack {
            Theme.Colors.bgSecondary.ignoresSafeArea()
            RadialGradient(
                colors:
                    [Color(hex:"#6C63FF").opacity(0.12), .clear],
                    center: .top, startRadius: 0, endRadius: 380
            ).ignoresSafeArea()
            
            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    Spacer().frame(height: 64)
                    LogoSection(logoScale: logoScale)
                    Spacer().frame(height: 48)
                    LoginFormSection(vm: vm).padding(.horizontal,Theme.Spacing.base)
                    Spacer().frame(height: 20)
                    SocialSection().padding(.horizontal, Theme.Spacing.base)
                    Spacer().frame(height: 32)
                    SignUpFooter()
                    Spacer().frame(height: 40)
                }
            }
            .offset(y: contentOffset)
            .opacity(contentOpacity)
        }.onAppear {
            withAnimation(Theme.Animation.bounce) {logoScale = 1.0 }
            withAnimation(Theme.Animation.smooth.delay(0.15)) {
                contentOffset = 0
                contentOpacity = 1
            }
        }
    }

}

// ─────────────────────────────────────────────
// MARK: - Preview
// ─────────────────────────────────────────────

#Preview("Light") {
    LoginView()
        .preferredColorScheme(.light)
}

#Preview("Dark") {
    LoginView()
        .preferredColorScheme(.dark)
}
