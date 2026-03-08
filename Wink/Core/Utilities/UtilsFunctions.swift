//
//  UtilsFunctions.swift
//  Wink
//
//  Created by Yokogawa on 04/03/26.
//

import SwiftUI
import Combine

func isValidEmail(_ email: String) -> Bool {
    let pattern = #"^[A-Za-z0-9._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,}$"#
    return email.range(of: pattern, options: .regularExpression) != nil
}
