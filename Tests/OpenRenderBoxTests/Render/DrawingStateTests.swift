//
//  DrawingStateTests.swift
//  OpenRenderBoxTests

import OpenRenderBox
import Testing

struct DrawingStateTests {
    @Test
    func copiedStateKeepsItsDisplayListAlive() {
        weak var owner: ORBDisplayList?
        let state = {
            let list = ORBDisplayList()
            owner = list
            return list.state.copy()
        }()
        defer { state.destroy() }

        #expect(owner != nil)
        #expect(state.displayList === owner)
        let layer = state.beginLayer(flags: 0)
        let context = layer.beginCGContext(alpha: 1, flags: 0)
        withExtendedLifetime(context) { layer.endCGContext() }
        state.draw(layer: layer, alpha: 1, blendMode: .init(rawValue: 0))
    }
}
