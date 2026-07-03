//
//  OscillatorControls.swift
//  Theremix
//
//  Created by Sergiy Blednov on 7/3/26.
//

import SwiftUI

struct OscillatorControls: View {
    @Bindable var conductor: ThereminConductor

    var body: some View {
        Form {
            Section("Oscillator") {
                Picker("Waveform", selection: $conductor.waveform) {
                    ForEach(OscillatorWaveform.allCases, id: \.self) { waveform in
                        Text(waveform.rawValue)
                    }
                }

                Picker("Scale", selection: $conductor.scale) {
                    ForEach(PitchScale.allCases, id: \.self) { scale in
                        Text(scale.rawValue)
                    }
                }
            }

            Section("Delay") {
                LabeledContent("Time") {
                    Slider(value: $conductor.delayTime, in: 0...2)
                }

                LabeledContent("Feedback") {
                    Slider(value: $conductor.delayFeedback)
                }

                LabeledContent("Mix") {
                    Slider(value: $conductor.delayMix)
                }
            }

            Section("Chorus") {
                LabeledContent("Depth") {
                    Slider(value: $conductor.chorusDepth)
                }

                LabeledContent("Frequency") {
                    Slider(value: $conductor.chorusFrequency, in: 0...10)
                }

                LabeledContent("Feedback") {
                    Slider(value: $conductor.chorusFeedback)
                }

                LabeledContent("Mix") {
                    Slider(value: $conductor.chorusMix)
                }
            }

            Section("Distortion") {
                LabeledContent("Gain") {
                    Slider(value: $conductor.distortionGain, in: -20...20)
                }

                LabeledContent("Mix") {
                    Slider(value: $conductor.distortionMix)
                }
            }

            Section("Reverb") {
                LabeledContent("Mix") {
                    Slider(value: $conductor.reverbMix)
                }
            }
        }
        .formStyle(.grouped)
    }
}

#Preview {
    OscillatorControls(conductor: ThereminConductor())
}
