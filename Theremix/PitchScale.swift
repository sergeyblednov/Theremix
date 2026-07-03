//
//  PitchScale.swift
//  Theremix
//
//  Created by Sergiy Blednov on 7/3/26.
//

import Foundation

enum PitchScale: String, CaseIterable {
    case none = "None"
    case pentatonic = "Pentatonic"
    case major = "Major"

    var notes: [Int] {
        switch self {
        case .none: []
        case .pentatonic: [0, 2, 4, 7, 9]
        case .major: [0, 2, 4, 5, 7, 9, 11]
        }
    }
}
