//===----------------------------------------------------------------------===//
//
// This source file is part of the Swift.org open source project
//
// Copyright (c) 2026 Apple Inc. and the Swift project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See https://swift.org/LICENSE.txt for license information
// See https://swift.org/CONTRIBUTORS.txt for the list of Swift project authors
//
//===----------------------------------------------------------------------===//

/// How soon the client needs the answer to a request, so the build server can schedule the work it causes.
///
/// Unlike `SourceKitOptionsPurpose`, the priority doesn't change the answer.
///
/// **(BSP Extension)**
public struct SourceKitRequestPriority: RawRepresentable, Hashable, Codable, Sendable {
  public let rawValue: String

  public init(rawValue: String) {
    self.rawValue = rawValue
  }

  /// A user is waiting on the answer, eg. for an open document.
  public static let interactive = SourceKitRequestPriority(rawValue: "interactive")

  /// The answer feeds background work such as indexing.
  public static let background = SourceKitRequestPriority(rawValue: "background")
}
