// Copyright 2025-present 650 Industries. All rights reserved.

// The previous names of `JavaScriptBorrowedValue` and of the methods that lend one. Code that `expo-modules-macros`
// 0.42 generates uses them, so keep them until the macros generate the new names. Don't deprecate them: the compiler
// reports a deprecation warning in each macro expansion that uses them.

/// The previous name of ``JavaScriptBorrowedValue``.
public typealias JavaScriptUnownedValue = JavaScriptBorrowedValue

extension JavaScriptValuesBuffer {
  /// The previous name of ``borrowedValue(at:)``.
  @_alwaysEmitIntoClient
  public func unownedValue(at index: Int) -> JavaScriptBorrowedValue {
    return borrowedValue(at: index)
  }
}

extension JavaScriptValue {
  /// The previous name of ``withBorrowedValue(in:_:)``.
  @_alwaysEmitIntoClient
  public func withUnownedValue<R: ~Copyable>(
    in runtime: borrowing JavaScriptRuntime,
    _ body: (borrowing JavaScriptBorrowedValue) throws -> R
  ) rethrows -> R {
    return try withBorrowedValue(in: runtime, body)
  }
}

extension JavaScriptObject {
  /// The previous name of `withBorrowedProperty(_:_:)` with a property name.
  @_alwaysEmitIntoClient
  public func withUnownedProperty<R>(_ name: String, _ body: (borrowing JavaScriptBorrowedValue) throws -> R) rethrows
    -> R
  {
    return try withBorrowedProperty(name, body)
  }

  /// The previous name of `withBorrowedProperty(_:_:)` with a prop name id.
  @_alwaysEmitIntoClient
  public func withUnownedProperty<R>(
    _ propName: JavaScriptPropNameID,
    _ body: (borrowing JavaScriptBorrowedValue) throws -> R
  ) rethrows -> R {
    return try withBorrowedProperty(propName, body)
  }
}
