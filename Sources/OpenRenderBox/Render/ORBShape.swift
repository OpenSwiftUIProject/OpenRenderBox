//
//  ORBShape.swift
//  OpenRenderBox

#if !canImport(ObjectiveC)
public import Foundation
public import OpenCoreGraphicsShims

public class ORBShape: NSObject {
    public var eoFill = false
    public var isAntialiased = false

    public func setRect(_ rect: CGRect) {}
    public func setEllipse(in rect: CGRect) {}
    public func setPath(_ path: CGPath) {}
}
#endif
