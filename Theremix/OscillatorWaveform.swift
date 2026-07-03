//
//  OscillatorWaveform.swift
//  Theremix
//
//  Created by Sergiy Blednov on 7/3/26.
//

import AudioKit

enum OscillatorWaveform: String, CaseIterable {
    case sine = "Sine"
    case triangle = "Triangle"
    case square = "Square"
    case sawtooth = "Sawtooth"

    var table: Table {
        switch self {
        case .sine: Table(.sine)
        case .triangle: Table(.triangle)
        case .square: Table(.square)
        case .sawtooth: Table(.sawtooth)
        }
    }
}
