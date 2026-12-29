import Foundation
import StructuredQueries
import StructuredQueriesSQLite
import Testing

struct JSONCodingTests {
  @Test func sortedKeys() {
    let value = ["z": [2, 1], "a": [3]]
    let expected = QueryBinding.text(#"{"a":[3],"z":[2,1]}"#)
    #expect([String: [Int]].JSONRepresentation(queryOutput: value).queryBinding == expected)
    if #available(iOS 26, macOS 26, tvOS 26, watchOS 26, *) {
      #expect([String: [Int]].JSONBRepresentation(queryOutput: value).queryBinding == expected)
    }
  }

  @Test(arguments: [
    "1969-12-31 23:59:59.999",
    "2001-01-01 00:00:00.000",
    "2026-01-01 00:00:00.002",
    "2026-01-01 00:00:00.123",
  ])
  func roundTrip(timestamp: String) throws {
    let data = Data(#"["\#(timestamp)"]"#.utf8)
    let dates = try jsonDecoder.decode([Date].self, from: data)
    #expect(try jsonEncoder.encode(dates) == data)
  }

  @Test func roundsAcrossMidnight() {
    let date = Date(timeIntervalSinceReferenceDate: -0.0001)
    let binding = [Date].JSONRepresentation(queryOutput: [date]).queryBinding
    #expect(binding == .text(#"["2001-01-01 00:00:00.000"]"#))
  }
}
