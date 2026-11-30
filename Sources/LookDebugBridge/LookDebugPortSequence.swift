import Foundation

/// Produces the finite local-port sequence used when an App cannot bind its preferred bridge port.
struct LookDebugPortSequence {
    private let startPort: UInt16
    private let attemptCount: Int
    private var nextOffset = 0

    init(startPort: UInt16, attemptCount: Int) {
        self.startPort = startPort
        self.attemptCount = max(0, min(attemptCount, Int(UInt16.max) - Int(startPort) + 1))
    }

    mutating func next() -> UInt16? {
        guard nextOffset < attemptCount else {
            return nil
        }
        let candidate = UInt16(Int(startPort) + nextOffset)
        nextOffset += 1
        return candidate
    }
}
