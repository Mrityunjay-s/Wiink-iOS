//
//  SignUpFooter.swift
//  Wink
//
//  Created by Mrityunjay on 04/03/26.
//

import Foundation
import SwiftUI

struct SignUpFooter: View {
    var body: some View {
        HStack(spacing: Theme.Spacing.xs) {
            Text(L10n.Login.noAccount)
                .font(Theme.Typography.bodySmall)
                .foregroundColor(Theme.Colors.labelSecondary)
            NavigationLink(destination: SignUpView()) {
                            Text(L10n.Login.signUp)
                                .font(.system(size: 15, weight: .semibold))
                                .foregroundColor(Theme.Colors.accent)
                        }
                        .simultaneousGesture(TapGesture().onEnded {
                            Theme.Haptics.selection()
                        })
            .font(.system(size: 15, weight: .semibold))
            .foregroundColor(Theme.Colors.accent)
        }
    }
}
