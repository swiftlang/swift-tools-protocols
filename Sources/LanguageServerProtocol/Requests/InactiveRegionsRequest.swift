//===----------------------------------------------------------------------===//
//
// This source file is part of the Swift.org open source project
//
// Copyright (c) 2014 - 2026 Apple Inc. and the Swift project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See https://swift.org/LICENSE.txt for license information
// See https://swift.org/CONTRIBUTORS.txt for the list of Swift project authors
//
//===----------------------------------------------------------------------===//

/// A request that returns the regions of a document that are excluded from compilation by conditional compilation
/// directives, such as the bodies of inactive `#if` clauses.
///
/// The client should request inactive regions again when it receives a `workspace/diagnostic/refresh` request,
/// since that indicates that the build settings, and thus the conditions, might have changed.
///
/// **(LSP Extension)**
public struct InactiveRegionsRequest: TextDocumentRequest, Hashable {
  public static let method: String = "sourcekit/textDocument/inactiveRegions"
  public typealias Response = InactiveRegionsResponse

  public var textDocument: TextDocumentIdentifier

  public init(textDocument: TextDocumentIdentifier) {
    self.textDocument = textDocument
  }
}

public struct InactiveRegionsResponse: ResponseType, Hashable {
  /// The inactive regions in the document, in source order.
  @CustomCodable<PositionRangeArray>
  public var regions: [Range<Position>]

  public init(regions: [Range<Position>]) {
    self.regions = regions
  }
}
