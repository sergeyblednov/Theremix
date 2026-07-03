//
//  ThereminPad.swift
//  Theremix
//
//  Created by Sergiy Blednov on 7/3/26.
//

import SwiftUI

struct ThereminPad: View {
    let conductor: ThereminConductor

    @State private var trail = [CGPoint]()

    var body: some View {
        GeometryReader { proxy in
            Canvas { context, size in
                context.fill(
                    Path(CGRect(origin: .zero, size: size)),
                    with: .style(.quaternary)
                )

                context.blendMode = .plusLighter
                context.addFilter(.blur(radius: 5))

                for (index, point) in trail.enumerated() {
                    let strength = Double(index + 1) / Double(trail.count)
                    let radius = strength * 16

                    context.fill(
                        Path(ellipseIn: CGRect(
                            x: point.x - radius,
                            y: point.y - radius,
                            width: radius * 2,
                            height: radius * 2
                        )),
                        with: .color(.green.opacity(strength))
                    )
                }
            }
            .gesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { value in
                        trail.append(value.location)

                        if trail.count > 32 {
                            trail.removeFirst()
                        }

                        conductor.play(at: value.location, in: proxy.size)
                    }
                    .onEnded{ _ in
                        trail.removeAll()
                        conductor.mute()
                    }
            )
        }
        .clipShape(.rect(cornerRadius: 8))
        .padding()
    }
}

#Preview {
    ThereminPad(conductor: ThereminConductor())
}
