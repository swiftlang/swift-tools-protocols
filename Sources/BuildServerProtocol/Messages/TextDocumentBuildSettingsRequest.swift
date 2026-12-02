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

public import LanguageServerProtocol

/// The `TextDocumentBuildSettingsRequest` request is sent from the client to the server to query for the compiler
/// options necessary to compile a file, optionally in a given target.
///
/// If the client omits the target, the build server picks the file's canonical target and reports it in the response.
///
/// The build settings are considered up-to-date and can be cached by SourceKit-LSP until a
/// `DidChangeBuildTargetNotification` is sent.
///
/// The request returns `nil` if the build server knows no build settings for the file: in the given target, or, if
/// no target is given, in any target. Like settings, that answer holds until a `DidChangeBuildTargetNotification`.
/// A build server that can't currently tell, for example because it hasn't loaded the project yet, fails the request
/// instead.
///
/// The server advertises support for this request with `buildSettingsProvider` in
/// `SourceKitInitializeBuildResponseData`.
///
/// **(BSP Extension)**
public struct TextDocumentBuildSettingsRequest: BSPRequest, Hashable {
  public static let method: String = "sourcekit/textDocument/buildSettings"
  public typealias Response = TextDocumentBuildSettingsResponse?

  /// The URI of the document to get settings for.
  public var textDocument: TextDocumentIdentifier

  /// The target to get settings for. If `nil`, the build server answers for the file's canonical target.
  public var target: BuildTargetIdentifier?

  /// The language with which the document was opened in the editor.
  public var language: Language

  /// What the settings are for, so the build server can tailor how it answers. `nil` if the client doesn't say.
  public var purpose: SourceKitOptionsPurpose?

  /// How soon the client needs the answer. `nil` if the client doesn't say.
  public var priority: SourceKitRequestPriority?

  public init(
    textDocument: TextDocumentIdentifier,
    target: BuildTargetIdentifier? = nil,
    language: Language,
    purpose: SourceKitOptionsPurpose? = nil,
    priority: SourceKitRequestPriority? = nil
  ) {
    self.textDocument = textDocument
    self.target = target
    self.language = language
    self.purpose = purpose
    self.priority = priority
  }
}

public struct TextDocumentBuildSettingsResponse: ResponseType, Hashable {
  /// The compiler options required for the requested file.
  public var compilerArguments: [String]

  /// The working directory for the compile command.
  public var workingDirectory: String?

  /// The target the settings are for: the requested one, or the canonical one if none was requested.
  public var target: BuildTargetIdentifier

  /// The identifier of the toolchain the file's compiler resolves from, or `nil` if it comes from no registered
  /// toolchain.
  public var toolchain: String?

  /// Additional data that will not be interpreted by SourceKit-LSP but made available to clients in the
  /// `workspace/_sourceKitOptions` LSP requests.
  public var data: LSPAny?

  public init(
    compilerArguments: [String],
    workingDirectory: String? = nil,
    target: BuildTargetIdentifier,
    toolchain: String? = nil,
    data: LSPAny? = nil
  ) {
    self.compilerArguments = compilerArguments
    self.workingDirectory = workingDirectory
    self.target = target
    self.toolchain = toolchain
    self.data = data
  }
}
