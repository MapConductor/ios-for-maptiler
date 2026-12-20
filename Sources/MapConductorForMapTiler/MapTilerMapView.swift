import Combine
import Foundation
import MapConductorCore
import MapLibre
import SwiftUI
import UIKit

public struct MapTilerMapView: View {
    @ObservedObject private var state: MapTilerViewState

    private let apiKey: String?
    private let handlers: MapViewHandlers<MapTilerViewState>
    private let cameraRestriction: CameraRestriction?
    private let style: MapViewStyle?
    private let onStyleDiagnostics: (([String]) -> Void)?
    private let content: () -> MapViewContent

    /// - Parameter apiKey: MapTiler Cloud API key. If `nil`, it is read from the
    ///   app's Info.plist under the `MapTilerAPIKey` key.
    public init(
        state: MapTilerViewState,
        apiKey: String? = nil,
        cameraRestriction: CameraRestriction? = nil,
        onMapLoaded: OnMapLoadedHandler<MapTilerViewState>? = nil,
        onMapClick: OnMapEventHandler? = nil,
        onMapLongClick: OnMapEventHandler? = nil,
        onCameraMoveStart: OnCameraMoveHandler? = nil,
        onCameraMove: OnCameraMoveHandler? = nil,
        onCameraMoveEnd: OnCameraMoveHandler? = nil,
        sdkInitialize: (() -> Void)? = nil,
        /// How the map looks, when the app states it rather than naming a
        /// design. `MapConductorVectorStyle` builds one; what happens
        /// underneath depends on this backend and the app does not have to
        /// know.
        style: MapViewStyle? = nil,
        onStyleDiagnostics: (([String]) -> Void)? = nil,
        @MapViewContentBuilder content: @escaping () -> MapViewContent = { MapViewContent() }
    ) {
        self.state = state
        self.apiKey = apiKey
        self.handlers = MapViewHandlers(
            onMapLoaded: onMapLoaded,
            onMapClick: onMapClick,
            onMapLongClick: onMapLongClick,
            onCameraMoveStart: onCameraMoveStart,
            onCameraMove: onCameraMove,
            onCameraMoveEnd: onCameraMoveEnd,
            sdkInitialize: sdkInitialize
        )
        self.cameraRestriction = cameraRestriction
        self.style = style
        self.onStyleDiagnostics = onStyleDiagnostics
        self.content = content
    }

    public var body: some View {
        // The provider's registry is in scope only while content is being assembled —
        // the same window in which Compose provides `LocalMapServiceRegistry` around the
        // content lambda. Bracketing the pass lets a removed plugin be noticed.
        let support = state.serviceRegistry.get(MarkerRenderingSupportKey.self)
        support?.beginContentPass()
        let mapContent = MapServiceRegistryScope.with(state.serviceRegistry) { content() }
        support?.endContentPass()
        return MapViewBase(
            attributionRules: state.mapDesignType.attributionRules,
            camera: state.cameraPosition,
            content: mapContent
        ) {
            MapTilerMapViewRepresentable(
                state: state,
                cameraRestriction: cameraRestriction,
                apiKey: apiKey,
                handlers: handlers,
                style: style,
                onStyleDiagnostics: onStyleDiagnostics,
                content: mapContent
            )
        }
    }
}

/// SwiftUI 側は薄いラッパー。実装は `MapTilerMapHost` にあり、
/// `reactnative-for-maptiler` も同じホストを使う。**手順を二重に持たないこと。**
private struct MapTilerMapViewRepresentable: UIViewRepresentable {
    @ObservedObject var state: MapTilerViewState
    let cameraRestriction: CameraRestriction?

    let apiKey: String?
    let handlers: MapViewHandlers<MapTilerViewState>
    let style: MapViewStyle?
    let onStyleDiagnostics: (([String]) -> Void)?
    let content: MapViewContent

    func makeCoordinator() -> MapTilerMapHost {
        MapTilerMapHost(state: state, handlers: handlers)
    }

    func makeUIView(context: Context) -> MapHostView<MLNMapView> {
        // The bubbles go over the map as a sibling, not inside it: see MapHostView.
        MapHostView(
            map: context.coordinator.makeMapView(
                apiKey: apiKey,
                cameraRestriction: cameraRestriction,
                content: content
            ),
            coordinator: context.coordinator
        )
    }

    func updateUIView(_ uiView: MapHostView<MLNMapView>, context: Context) {
        // Every evaluation of the app's `body` lands here; most calls do
        // nothing. See `MapViewStyleHost.apply`.
        context.coordinator.applyStyle(style, onDiagnostics: onStyleDiagnostics)
        context.coordinator.syncNativeViewSettings(cameraRestriction: cameraRestriction)
        MCLog.map("MapTilerMapView.updateUIView updateContent markers=\(content.markers.count) bubbles=\(content.infoBubbles.count)")
        context.coordinator.updateContent(content)
        context.coordinator.updateInfoBubbleLayouts()
    }

    static func dismantleUIView(_ uiView: MapHostView<MLNMapView>, coordinator: MapTilerMapHost) {
        coordinator.disposeStyle()
        coordinator.unbind()
        uiView.map.delegate = nil
    }
}
