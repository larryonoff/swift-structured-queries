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
}
