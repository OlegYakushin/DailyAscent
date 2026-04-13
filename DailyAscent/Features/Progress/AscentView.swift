//
//  AscentView.swift
//  DailyAscent
//
//  Created by Oleg Yakushin on 13/3/26.
//

import SwiftUI

struct AscentView: View {
    let blocks: [AscentBlock]

    var body: some View {
        ZStack(alignment: .bottom) {
            base

            VStack(spacing: 8) {
                ForEach(blocks.reversed()) { block in
                    AscentBlockView(kind: block.kind)
                        .transition(
                            .asymmetric(
                                insertion: .scale(scale: 0.7, anchor: .bottom).combined(with: .opacity),
                                removal: .move(edge: .bottom).combined(with: .opacity)
                            )
                        )
                }
            }
            .padding(.bottom, 18)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottom)
        .animation(.spring(response: 0.5, dampingFraction: 0.82), value: blocks)
    }

    private var base: some View {
        RoundedRectangle(cornerRadius: 14, style: .continuous)
            .fill(
                LinearGradient(
                    colors: [Theme.cardElevated, Theme.card],
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
            .overlay(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .stroke(Theme.cardBorder, lineWidth: 0.8)
            )
            .frame(width: 168, height: 18)
            .shadow(color: Theme.shadow, radius: 10, x: 0, y: 6)
    }
}

private struct AscentBlockView: View {
    let kind: AscentBlock.Kind

    var body: some View {
        RoundedRectangle(cornerRadius: 12, style: .continuous)
            .fill(blockFill)
            .overlay(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .stroke(Theme.cardBorder, lineWidth: 0.8)
            )
            .frame(width: 132, height: blockHeight)
            .shadow(color: Theme.shadow.opacity(0.8), radius: 6, x: 0, y: 3)
    }

    private var blockHeight: CGFloat {
        kind == .full ? 32 : 18
    }

    private var blockFill: LinearGradient {
        let topColor = Theme.accent.opacity(kind == .full ? 0.96 : 0.76)
        return LinearGradient(
            colors: [topColor, Theme.accentSoft.opacity(kind == .full ? 0.78 : 0.48)],
            startPoint: .top,
            endPoint: .bottom
        )
    }
}

#Preview {
    AscentView(
        blocks: [
            AscentBlock(id: 0, kind: .full),
            AscentBlock(id: 1, kind: .full),
            AscentBlock(id: 2, kind: .half)
        ]
    )
    .padding()
    .frame(height: 320)
    .background(Theme.backgroundTop)
}
