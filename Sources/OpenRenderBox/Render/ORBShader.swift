//
//  ORBShader.swift
//  OpenRenderBox

#if !canImport(ObjectiveC)
public import Foundation
public import OpenRenderBoxCxx

public class ORBShaderLibrary: NSObject {
    public static let standard = ORBShaderLibrary()
    public static func inBundle(_ bundle: Bundle) -> ORBShaderLibrary { ORBShaderLibrary() }
    public static func from(data: Data) -> ORBShaderLibrary { ORBShaderLibrary() }
    public static func from(url: URL) -> ORBShaderLibrary { ORBShaderLibrary() }
}

public struct ORBShaderArgument {
    public var type: UInt32 = 0
    public var flags: UInt32 = 0
    public var count: UInt = 0
    public var bytes: UnsafeMutableRawPointer?
    public var colorSpace: Int32 = 0
}

public class ORBShader: NSObject, NSCopying {
    public var type: Int32 = 0
    public var numberOfArguments: UInt { 0 }

    public init(library: ORBShaderLibrary, function: String) {}

    private override init() {}

    public func copy(with zone: NSZone?) -> Any {
        let copy = ORBShader()
        copy.type = type
        return copy
    }

    public func argument(at index: UInt) -> ORBShaderArgument { ORBShaderArgument() }
    public func setBytes(_ bytes: UnsafeRawPointer?, at index: UInt, type: UInt32, count: UInt, flags: UInt32) {}
    public func setData(_ data: Data, at index: UInt, type: UInt32, flags: UInt32) {}
    public func setColorSpace(_ space: ORBColor.ColorSpace, at index: UInt) {}

    public func encodedData(for delegate: (any ORBEncoderDelegate)?) throws -> Data {
        throw CocoaError(.featureUnsupported)
    }

    public static func decodedObject(with data: Data, delegate: (any ORBDecoderDelegate)?) throws -> Any {
        throw CocoaError(.featureUnsupported)
    }
}

public protocol ORBEncoderDelegate: AnyObject {}
public protocol ORBDecoderDelegate: AnyObject {}

private final class EmptyArchiveDelegate: ORBEncoderDelegate, ORBDecoderDelegate {}

public func ORBArchiveDelegate(_ flags: UInt32) -> any ORBEncoderDelegate & ORBDecoderDelegate {
    EmptyArchiveDelegate()
}
#endif
