//
//  Theme.swift
//  DailyAscent
//
//  Created by Oleg Yakushin on 13/3/26.
//

import SwiftUI

enum Theme {
    static let backgroundTop = Color(red: 0.05, green: 0.12, blue: 0.16)
    static let backgroundBottom = Color(red: 0.01, green: 0.05, blue: 0.08)
    static let backgroundGlow = Color(red: 0.95, green: 0.61, blue: 0.34)
    static let backgroundMist = Color(red: 0.36, green: 0.63, blue: 0.62)

    static let card = Color(red: 0.08, green: 0.17, blue: 0.21)
    static let cardElevated = Color(red: 0.11, green: 0.22, blue: 0.27)
    static let cardBorder = Color(red: 0.78, green: 0.89, blue: 0.88).opacity(0.14)

    static let accent = Color(red: 0.95, green: 0.61, blue: 0.34)
    static let accentSoft = Color(red: 0.60, green: 0.80, blue: 0.74)
    static let neutral = Color(red: 0.14, green: 0.27, blue: 0.31)
    static let success = Color(red: 0.45, green: 0.80, blue: 0.62)
    static let failure = Color(red: 0.87, green: 0.42, blue: 0.39)

    static let shadow = Color.black.opacity(0.22)
}
