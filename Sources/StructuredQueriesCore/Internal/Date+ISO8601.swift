public import Foundation

extension Date {
  var jsonTimestamp: String {
    // Formatting a fractional second can truncate a decoded millisecond to its predecessor.
    // Format the whole second and its millisecond remainder separately.
    let milliseconds = (timeIntervalSinceReferenceDate * 1_000).rounded()
    let seconds = (milliseconds / 1_000).rounded(.down)
    let date = Date(timeIntervalSinceReferenceDate: seconds)
    let timestamp = date.formatted(.iso8601.currentTimestamp(includingFractionalSeconds: false))
    let fraction = (milliseconds - seconds * 1_000).magnitude
    return timestamp + String(format: ".%03.0f", fraction)
  }

  package var iso8601String: String {
    formatted(.iso8601.currentTimestamp(includingFractionalSeconds: true))
  }
}

extension Date {
  @usableFromInline
  package init(iso8601String: String) throws {
    do {
      try self.init(
        iso8601String.queryOutput,
        strategy: .iso8601.currentTimestamp(includingFractionalSeconds: true)
      )
    } catch {
      try self.init(
        iso8601String.queryOutput,
        strategy: .iso8601.currentTimestamp(includingFractionalSeconds: false)
      )
    }
  }
}

extension Date.ISO8601FormatStyle {
  fileprivate func currentTimestamp(includingFractionalSeconds: Bool) -> Self {
    year().month().day()
      .dateTimeSeparator(.space)
      .time(includingFractionalSeconds: includingFractionalSeconds)
  }
}
