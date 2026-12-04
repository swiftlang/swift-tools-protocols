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

/// Request to look up symbols by USR in the index of every workspace.
///
/// The response contains one ``WorkspaceSymbol`` for each USR found at its primary definition or declaration, in
/// the order of `usrs`; USRs the index doesn't know are omitted. Every symbol carries a
/// ``SourceKitWorkspaceSymbolData`` with its USR in `data`. Source symbols have a `Location`. When the client
/// supports `workspace/getReferenceDocument` and `workspaceSymbol/resolve`, symbols declared in a module interface
/// have a URI-only location pointing at a `sourcekit-lsp://generated-swift-interface` reference document, whose
/// range `workspaceSymbol/resolve` fills in; otherwise they are located in the module file.
///
/// **(LSP Extension)**
public struct WorkspaceSymbolsForUSRsRequest: LSPRequest, Hashable {
  public static let method: String = "sourcekit/workspace/symbolsForUSRs"
  public typealias Response = [WorkspaceSymbol]

  /// The USRs of the symbols to look up.
  public var usrs: [String]

  public init(usrs: [String]) {
    self.usrs = usrs
  }
}
