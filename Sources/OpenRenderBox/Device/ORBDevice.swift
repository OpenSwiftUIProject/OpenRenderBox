//
//  ORBDevice.swift
//  OpenRenderBox

#if !canImport(ObjectiveC)
#if canImport(Dispatch)
public import Dispatch
#endif
public import Foundation

public class ORBDevice: NSObject {
    public class func sharedDefault() -> ORBDevice? { nil }

    public class func allDevices() -> [ORBDevice] { [] }

    public class func isSupported() -> Bool { false }

    #if canImport(Dispatch)
    public func compileShader(
        _ shader: ORBShader,
        completionQueue queue: DispatchQueue?,
        handler: ((Error?) -> Void)? = nil
    ) {
        guard let handler else { return }
        (queue ?? .main).async {
            handler(CocoaError(.featureUnsupported))
        }
    }
    #endif

    public func compileShader(_ shader: ORBShader) throws {
        throw CocoaError(.featureUnsupported)
    }
}
#endif
