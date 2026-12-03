import Foundation
import HMData
import protocol Initializable.InitializableWithoutArguments
import SwiftData

@Model public final class Toy: Sortable {
  /// Orders toys by name.
  public struct Comparator: SortComparator, InitializableWithoutArguments {
    public var order = SortOrder.forward

    public init() {}

    public func compare(_ toy0: Toy, _ toy1: Toy) -> ComparisonResult {
      KeyPathComparator(\Toy.name, order: order).compare(toy0, toy1)
    }
  }

  var name = ""
  var cat: Cat?

  init(_ name: String) {
    self.name = name
  }
}
