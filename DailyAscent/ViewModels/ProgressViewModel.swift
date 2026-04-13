//
//  ProgressViewModel.swift
//  DailyAscent
//
//  Created by Oleg Yakushin on 13/3/26.
//

import Foundation
import Combine

struct AscentBlock: Identifiable, Equatable {
    enum Kind: Equatable {
        case full
        case half
    }

    let id: Int
    let kind: Kind
}

final class ProgressViewModel: ObservableObject {
    @Published private(set) var blocks: [AscentBlock] = []
    @Published private(set) var currentStreak = 0

    private let store: HabitStore
    private var cancellables: Set<AnyCancellable> = []
    private let milestones: [(days: Int, message: String)] = [
        (30, "Summit energy"),
        (15, "Locked-in momentum"),
        (10, "Strong climb"),
        (5, "Great rhythm"),
        (3, "Solid start")
    ]

    init(store: HabitStore) {
        self.store = store

        store.objectWillChange
            .sink { [weak self] _ in
                DispatchQueue.main.async {
                    self?.rebuild()
                    self?.objectWillChange.send()
                }
            }
            .store(in: &cancellables)

        rebuild()
    }

    var title: String {
        if blocks.isEmpty {
            return "Start your first climb"
        }
        return "Your routine is gaining altitude"
    }

    var subtitle: String {
        if store.goals.isEmpty {
            return "Create goals in Goals, then review each day in Calendar."
        }
        return "Full days add one step. Partial days add half."
    }

    var streakLabel: String {
        let dayLabel = currentStreak == 1 ? "day" : "days"
        return "\(currentStreak) \(dayLabel) in a row"
    }

    var milestoneMessage: String? {
        milestones.first(where: { currentStreak >= $0.days })?.message
    }

    private func rebuild() {
        let today = Date()
        guard let startDate = store.trackingStartDate(relativeTo: today) else {
            blocks = []
            currentStreak = 0
            return
        }

        let dates = DateUtils.days(from: startDate, through: today)

        var height = 0.0
        for date in dates {
            let delta = store.status(for: date).progressDelta
            height = max(0, height + delta)
        }

        blocks = makeBlocks(height: height)
        currentStreak = store.currentStreak(relativeTo: today)
    }

    private func makeBlocks(height: Double) -> [AscentBlock] {
        let fullCount = Int(height.rounded(.down))
        let hasHalfBlock = height - Double(fullCount) >= 0.5

        var result = (0..<fullCount).map { AscentBlock(id: $0, kind: .full) }
        if hasHalfBlock {
            result.append(AscentBlock(id: result.count, kind: .half))
        }
        return result
    }
}
