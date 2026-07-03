//
//  ThereminConductor.swift
//  Theremix
//
//  Created by Sergiy Blednov on 7/3/26.
//

import Foundation

import AudioKit
import AVFAudio
import DunneAudioKit
import SoundpipeAudioKit
import SwiftUI

@MainActor @Observable
class ThereminConductor {
    private var engine = AudioEngine()
    private let oscillator = DynamicOscillator(waveform: Table(.sine), frequency: 440, amplitude: 0)

    private let lowPitch = 65.41
    private let highPitch = 1_046.5


    var scale = PitchScale.none
    private let octaveCount = 4

    private let reverb: Reverb
    private let delay: Delay
    private let chorus: Chorus
    private let distortion: AppleDistortion

    var waveform = OscillatorWaveform.sine {
        didSet {
            oscillator.setWaveform(waveform.table)
        }
    }

    var reverbMix = 0.25 {
        didSet {
            reverb.dryWetMix = Float(reverbMix)
        }
    }

    var delayTime = 0.2 {
        didSet {
            delay.time = Float(delayTime)
        }
    }

    var delayFeedback = 0.25 {
        didSet {
            delay.feedback = Float(delayFeedback * 100)
        }
    }

    var delayMix = 0.0 {
        didSet {
            delay.dryWetMix = Float(delayMix * 100)
        }
    }

    var chorusDepth = 0.25 {
        didSet {
            chorus.depth = Float(chorusDepth)
        }
    }

    var chorusFrequency = 0.25 {
        didSet {
            chorus.frequency = Float(chorusFrequency)
        }
    }

    var chorusFeedback = 0.1 {
        didSet {
            chorus.feedback = Float(chorusFeedback)
        }
    }

    var chorusMix = 0.0 {
        didSet {
            chorus.dryWetMix = Float(chorusMix)
        }
    }

    var distortionGain = 10.0 {
        didSet {
            distortion.preGain = AUValue(distortionGain)
        }
    }

    var distortionMix = 0.0 {
        didSet {
            distortion.dryWetMix = Float(distortionMix * 100)
        }
    }

    init () {
        delay = Delay(oscillator, time: 0.2, feedback: 0.25, dryWetMix: 0)

        chorus = Chorus(delay)
        chorus.depth = 0.25
        chorus.frequency = 0.25
        chorus.feedback = 0.1
        chorus.dryWetMix = 0.0

        distortion = AppleDistortion(chorus)
        distortion.preGain = 10.0
        distortion.dryWetMix = 0.0

        reverb = Reverb(distortion)
        reverb.dryWetMix = 0.25
        reverb.loadFactoryPreset(.cathedral)

        engine.output = reverb
    }

    func start() {
        oscillator.start()
        try? engine.start()
    }

    func stop() {
        oscillator.stop()
        engine.stop()
    }

    func mute() {
        oscillator.amplitude = 0
    }

    private func pitch(for x: Double) -> Double {
        if scale == .none {
            return lowPitch + (x * (highPitch - lowPitch))
        } else {
            let noteCount = (scale.notes.count * octaveCount) + 1
            let step = min(Int(x * Double(noteCount)), noteCount - 1)
            if step == noteCount - 1 {
                return highPitch
            } else {
                let octave = step / scale.notes.count
                let note = step % scale.notes.count
                let semitones = (octave * 12) + scale.notes[note]
                return lowPitch * pow(2, Double(semitones) / 12)
            }
        }
    }

    func play(at location: CGPoint, in size: CGSize) {
        guard size.width > 0, size.height > 0 else { return }

        let x = min(max(Double(location.x / size.width), 0), 1)
        let y = min(max(Double(location.y / size.height), 0), 1)

        oscillator.frequency = Float(pitch(for: x))
        oscillator.amplitude = Float(1 - y)
    }
}

