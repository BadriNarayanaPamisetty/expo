// Copyright 2026-present 650 Industries. All rights reserved.

// The previous shape of the async host function closure, without the runtime. The code that
// `expo-modules-macros` 0.42 generates for `async` functions passes closures of this shape to
// `setProperty(_:function:)`, so keep it until the macros generate the new shape. Don't deprecate it:
// the compiler reports a deprecation warning in each macro expansion that uses it.

extension JavaScriptRuntime {
  /// The previous shape of ``AsyncHostFunctionClosure``, without the runtime.
  public typealias AsyncFunctionClosure =
    @JavaScriptActor (
      _ this: borrowing JavaScriptBorrowedValue,
      _ arguments: consuming JavaScriptValuesBuffer
    ) throws -> AsyncFunctionBody
}

extension JavaScriptObject {
  /// `setProperty(_:function:)` for an ``JavaScriptRuntime/AsyncFunctionClosure``, the previous shape of
  /// ``JavaScriptRuntime/AsyncHostFunctionClosure``.
  @_alwaysEmitIntoClient
  @JavaScriptActor
  public func setProperty(_ name: String, function: sending @escaping JavaScriptRuntime.AsyncFunctionClosure) {
    setProperty(name) {
      (
        this: borrowing JavaScriptBorrowedValue,
        arguments: consuming JavaScriptValuesBuffer,
        runtime: borrowing JavaScriptRuntime
      ) in
      try function(this, arguments)
    }
  }

  /// `setProperty(_:function:)` with a symbol key for an ``JavaScriptRuntime/AsyncFunctionClosure``, the
  /// previous shape of ``JavaScriptRuntime/AsyncHostFunctionClosure``.
  @_alwaysEmitIntoClient
  @JavaScriptActor
  public func setProperty(
    _ symbol: borrowing JavaScriptSymbol,
    function: sending @escaping JavaScriptRuntime.AsyncFunctionClosure
  ) {
    setProperty(symbol) {
      (
        this: borrowing JavaScriptBorrowedValue,
        arguments: consuming JavaScriptValuesBuffer,
        runtime: borrowing JavaScriptRuntime
      ) in
      try function(this, arguments)
    }
  }
}
