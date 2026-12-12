//
//  ImageRendererTests.swift
//  OpenRenderBoxCompatibilityTests

import Foundation
import Testing
#if canImport(Dispatch)
import Dispatch
#endif

struct ImageRendererTests {
    @Test
    func scaledDisplayList() {
        let device: any ORBImageRenderer = ORBNullDevice.shared()
        let rect = CGRect(x: 3, y: 4, width: 4.25, height: 5.25)
        let options: [ORBImageRendererProperty: Any] = [
            .scale: CGFloat(2),
            .colorMode: Int32(1),
            .opaque: true,
            .backgroundGPUMode: Int32(1),
        ]
        var calls = 0
        _ = device.renderImage(in: rect, options: options) { list in
            calls += 1
            #expect(list.contentRect == CGRect(x: 0, y: 0, width: 9, height: 11))
            #expect(list.deviceScale == 1)
            #expect(list.defaultColorSpace == .linearSRGB)
            #expect(list.linearColors)
            #if canImport(ObjectiveC)
            let transform = list.ctm
            #else
            let transform = list.CTM
            #endif
            #expect(transform.a == 2 && transform.d == 2)
            #expect(transform.tx == -6 && transform.ty == -8)
        }
        #expect(calls == 1)
    }

    @Test
    func invalidScaleSkipsDrawing() {
        let rect = CGRect(x: 0, y: 0, width: 4, height: 5)
        let image = ORBNullDevice.shared().renderImage(in: rect, options: [.scale: 0]) { _ in
            Issue.record("Unexpected drawing callback")
        }
        #expect(image == nil)
    }

    #if canImport(Dispatch)
    @Test(arguments: [CGRect.zero, CGRect(x: 0, y: 0, width: 4, height: 5)])
    func completesOnRequestedQueue(rect: CGRect) {
        let queue = DispatchQueue(label: "org.openswiftuiproject.openswiftui.image-renderer-test")
        let key = DispatchSpecificKey<Bool>()
        queue.setSpecific(key: key, value: true)
        let done = DispatchSemaphore(value: 0)
        var calls = 0
        ORBNullDevice.shared().renderImage(in: rect, options: nil, renderer: { list in
            calls += 1
            #expect(list.contentRect == rect)
            #expect(list.defaultColorSpace == .SRGB)
        }, completionQueue: queue) { image in
            #expect(DispatchQueue.getSpecific(key: key) == true)
            if rect.isEmpty {
                #expect(image == nil)
            }
            done.signal()
        }
        #expect(calls == (rect.isEmpty ? 0 : 1))
        #expect(done.wait(timeout: .now() + 5) == .success)
    }
    #endif
}
