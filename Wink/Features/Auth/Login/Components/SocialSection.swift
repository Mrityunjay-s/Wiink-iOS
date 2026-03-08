//
//  SocialSection.swift
//  Wink
//
//  Created by Mrityunjay on 04/03/26.
//

import Foundation
import SwiftUI

struct SocialSection: View {
    var body: some View {
        VStack(spacing: Theme.Spacing.lg) {
            HStack(spacing: Theme.Spacing.md) {
                Rectangle().frame(height: 1).foregroundColor(Theme.Colors.separator)
                Text(L10n.Login.orContinue)
                    .font(Theme.Typography.labelXSmall)
                    .foregroundColor(Theme.Colors.labelTertiary)
                    .fixedSize()
                Rectangle().frame(height: 1).foregroundColor(Theme.Colors.separator)
            }

            HStack(spacing: Theme.Spacing.md) {
                SocialButton(label: "Apple",  icon: "apple.logo")  { Theme.Haptics.selection() }
                SocialButton(label: "Google", icon: "g.circle.fill") { Theme.Haptics.selection() }
            }
        }
    }
}
