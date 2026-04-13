//
//  AscentBackgroundView.swift
//  DailyAscent
//
//  Created by Oleg Yakushin on 13/3/26.
//

import SwiftUI

struct AscentBackgroundView: View {
    private let lightPoints: [CGPoint] = [
        .init(x: 0.12, y: 0.11), .init(x: 0.22, y: 0.18), .init(x: 0.34, y: 0.10),
        .init(x: 0.50, y: 0.07), .init(x: 0.73, y: 0.15), .init(x: 0.86, y: 0.12),
        .init(x: 0.64, y: 0.24), .init(x: 0.42, y: 0.21)
    ]

    var body: some View {
        GeometryReader { proxy in
            ZStack {
                LinearGradient(
                    colors: [Theme.backgroundTop, Theme.backgroundBottom],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()

                RadialGradient(
                    colors: [Theme.backgroundGlow.opacity(0.45), .clear],
                    center: .topTrailing,
                    startRadius: 12,
                    endRadius: proxy.size.width * 0.55
                )
                .offset(x: proxy.size.width * 0.1, y: -proxy.size.height * 0.02)
                .ignoresSafeArea()

                RadialGradient(
                    colors: [Theme.backgroundMist.opacity(0.24), .clear],
                    center: .bottomLeading,
                    startRadius: 20,
                    endRadius: proxy.size.width * 0.5
                )
                .offset(x: -proxy.size.width * 0.08, y: proxy.size.height * 0.12)
                .ignoresSafeArea()

                ForEach(0..<lightPoints.count, id: \.self) { index in
                    Circle()
                        .fill(Color.white.opacity(0.45))
                        .frame(width: 2.5, height: 2.5)
                        .position(
                            x: lightPoints[index].x * proxy.size.width,
                            y: lightPoints[index].y * proxy.size.height
                        )
                }

                FarRidgeShape()
                    .fill(Theme.neutral.opacity(0.38))
                    .frame(height: proxy.size.height * 0.28)
                    .position(x: proxy.size.width / 2, y: proxy.size.height * 0.69)

                TrailShape()
                    .fill(Theme.accentSoft.opacity(0.12))
                    .frame(width: proxy.size.width * 0.52, height: proxy.size.height * 0.28)
                    .position(x: proxy.size.width * 0.56, y: proxy.size.height * 0.8)

                NearRidgeShape()
                    .fill(Color.black.opacity(0.34))
                    .frame(height: proxy.size.height * 0.34)
                    .position(x: proxy.size.width / 2, y: proxy.size.height * 0.82)
            }
        }
    }
}

private struct FarRidgeShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: 0, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.width * 0.14, y: rect.height * 0.58))
        path.addLine(to: CGPoint(x: rect.width * 0.3, y: rect.height * 0.32))
        path.addLine(to: CGPoint(x: rect.width * 0.48, y: rect.height * 0.54))
        path.addLine(to: CGPoint(x: rect.width * 0.67, y: rect.height * 0.22))
        path.addLine(to: CGPoint(x: rect.width * 0.84, y: rect.height * 0.48))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.height * 0.34))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.closeSubpath()
        return path
    }
}

private struct NearRidgeShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: 0, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.width * 0.08, y: rect.height * 0.58))
        path.addLine(to: CGPoint(x: rect.width * 0.2, y: rect.height * 0.66))
        path.addLine(to: CGPoint(x: rect.width * 0.37, y: rect.height * 0.44))
        path.addLine(to: CGPoint(x: rect.width * 0.54, y: rect.height * 0.7))
        path.addLine(to: CGPoint(x: rect.width * 0.7, y: rect.height * 0.36))
        path.addLine(to: CGPoint(x: rect.width * 0.86, y: rect.height * 0.62))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.height * 0.46))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.closeSubpath()
        return path
    }
}

private struct TrailShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.width * 0.3, y: rect.maxY))
        path.addCurve(
            to: CGPoint(x: rect.width * 0.52, y: rect.height * 0.12),
            control1: CGPoint(x: rect.width * 0.34, y: rect.height * 0.58),
            control2: CGPoint(x: rect.width * 0.7, y: rect.height * 0.48)
        )
        path.addCurve(
            to: CGPoint(x: rect.width * 0.43, y: rect.maxY),
            control1: CGPoint(x: rect.width * 0.46, y: rect.height * 0.26),
            control2: CGPoint(x: rect.width * 0.55, y: rect.height * 0.72)
        )
        path.closeSubpath()
        return path
    }
}

#Preview {
    AscentBackgroundView()
}
