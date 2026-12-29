//
//  ClockManager.swift
//  Analog
//

import Foundation

/// Keeps every clock on time.
final class ClockManager {
    static let shared = ClockManager()

    /// iOS makes a new clock view when the wallpaper changes, so there can be more than one for a moment.
    private let clocks = NSHashTable<ClockView>.weakObjects()
    private var timer: Timer?

    private init() { }

    func add(_ clock: ClockView, date: Date?) {
        clocks.add(clock)
        clock.show(timer == nil ? date ?? Date() : Date(), withSeconds: timer != nil)
    }
}

// MARK: - Ticking

extension ClockManager {
    func start() {
        guard timer == nil else { return }
        // On the second, so it changes together with the status bar.
        let nextSecond = Date(timeIntervalSinceReferenceDate: Date().timeIntervalSinceReferenceDate.rounded(.up))
        let timer = Timer(fire: nextSecond, interval: 1, repeats: true) { [weak self] _ in
            self?.showCurrentTime()
        }
        RunLoop.main.add(timer, forMode: .common)
        self.timer = timer
        showCurrentTime()
    }

    func stop() {
        timer?.invalidate()
        timer = nil
    }

    private func showCurrentTime() {
        let date = Date()
        clocks.allObjects.forEach { $0.show(date, withSeconds: true) }
    }
}

// MARK: - Always-On display

extension ClockManager {
    /// iOS draws Always-On frames ahead of time, one for each minute, so use its date and not the current one.
    func update(_ clock: ClockView, to date: Date) {
        guard timer == nil else { return }
        clock.show(date, withSeconds: false)
    }
}
