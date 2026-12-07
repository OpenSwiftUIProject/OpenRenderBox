//
//  ORBDisplayListPredicate.swift
//  OpenRenderBox

#if !canImport(ObjectiveC)
public import Foundation

public class ORBDisplayListPredicate: NSObject {
    public var invertsResult: Bool = false

    public func removeAll() {}

    public func addCondition(withFill color: ORBColor, colorSpace: ORBColor.ColorSpace) {}

    public func copyFilteredDisplayList(_ list: any ORBDisplayListContents) -> any ORBDisplayListContents {
        list
    }
}
#endif
