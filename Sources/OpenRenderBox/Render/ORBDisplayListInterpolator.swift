//
//  ORBDisplayListInterpolator.swift
//  OpenRenderBox
//

#if !canImport(ObjectiveC)
public import Foundation
public import OpenCoreGraphicsShims
public import OpenRenderBoxCxx

public struct ORBDisplayListInterpolatorOptionKey: RawRepresentable, Hashable, Sendable {
    public let rawValue: String

    public init(_ rawValue: String) {
        self.rawValue = rawValue
    }

    public init(rawValue: String) {
        self.rawValue = rawValue
    }

    public static let transition = ORBDisplayListInterpolatorOptionKey(rawValue: "transition")
    public static let animation = ORBDisplayListInterpolatorOptionKey(rawValue: "animation")
    public static let fadeInOutFraction = ORBDisplayListInterpolatorOptionKey(rawValue: "fadeInOutFraction")
}

public class ORBDisplayListInterpolator: NSObject, NSCopying {
    // MARK: - Properties

    public var from: any ORBDisplayListContents {
        get { _openRenderBoxUnimplementedFailure() }
        set { _openRenderBoxUnimplementedFailure() }
    }

    public private(set) var to: any ORBDisplayListContents {
        get { _openRenderBoxUnimplementedFailure() }
        set { }
    }

    public private(set) var options: [ORBDisplayListInterpolatorOptionKey: Any]? = nil
    public private(set) var isIdentity: Bool = false
    public private(set) var onlyFades: Bool = false
    public private(set) var activeDuration: Double = 0

    // MARK: - Init

    public convenience init(
        from: any ORBDisplayListContents,
        to: any ORBDisplayListContents,
        options: [ORBDisplayListInterpolatorOptionKey: Any]? = nil
    ) {
        self.init()
        _openRenderBoxUnimplementedFailure()
    }

    public class func newInterpolatorWith(
        from: any ORBDisplayListContents,
        to: any ORBDisplayListContents,
        options: [ORBDisplayListInterpolatorOptionKey: Any]? = nil
    ) -> Self {
        _openRenderBoxUnimplementedFailure()
    }

    // MARK: - NSCopying

    public func copy(with zone: NSZone? = nil) -> Any {
        _openRenderBoxUnimplementedFailure()
    }

    // MARK: - Methods

    public func draw(in state: ORBDrawingState, by fraction: Float) {}

    public func boundingRect(withProgress progress: Float) -> CGRect {
        _openRenderBoxUnimplementedFailure()
    }

    public func contents(withProgress progress: Float) -> any ORBDisplayListContents {
        _openRenderBoxUnimplementedFailure()
    }

    public func copyContents(withProgress progress: Float) -> any ORBDisplayListContents {
        _openRenderBoxUnimplementedFailure()
    }

    public func maxAbsoluteVelocity(withProgress progress: Float) -> Double {
        _openRenderBoxUnimplementedFailure()
    }
}
#endif
