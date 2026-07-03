//
//  ContentView.swift
//  Theremix
//
//  Created by Sergiy Blednov on 7/3/26.
//

import SwiftUI

struct ContentView: View {
    @State private var conductor = ThereminConductor()

    var body: some View {
        NavigationSplitView {
            OscillatorControls(conductor: conductor)
                .frame(minWidth: 300)
        } detail: {
            ThereminPad(conductor: conductor)
                .onAppear {
                    conductor.start()
                }
                .onDisappear {
                    conductor.stop()
                }
        }
    }
}

#Preview {
    ContentView()
}
