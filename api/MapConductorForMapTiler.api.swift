import Combine
import CoreGraphics
import CoreLocation
import Foundation
import MapConductorCore
import MapLibre
import QuartzCore
import Swift
import SwiftUI
import UIKit
import _Concurrency
import _StringProcessing
import _SwiftConcurrencyShims
public protocol MapTilerMapDesignTypeProtocol : MapConductorFoundation::MapDesignTypeProtocol where Self.Identifier == Swift::String {
  var styleId: Swift::String { get }
  var styleURL: Swift::String? { get }
}
extension MapConductorForMapTiler::MapTilerMapDesignTypeProtocol {
  public var styleURL: Swift::String? {
    get
  }
}
public typealias MapTilerMapDesignType = any MapConductorForMapTiler::MapTilerMapDesignTypeProtocol
public struct MapTilerDesign : MapConductorForMapTiler::MapTilerMapDesignTypeProtocol, Swift::Hashable {
  public let id: Swift::String
  public let styleId: Swift::String
  public let styleURL: Swift::String?
  public let attributionRules: [MapConductorFoundation::AttributionRule]
  public init(id: Swift::String, styleId: Swift::String, styleURL: Swift::String? = nil, attributionRules: [MapConductorFoundation::AttributionRule] = [])
  public func getValue() -> Swift::String
  public static let None: MapConductorForMapTiler::MapTilerDesign
  public static let Streets: MapConductorForMapTiler::MapTilerDesign
  public static let StreetsDark: MapConductorForMapTiler::MapTilerDesign
  public static let StreetsLight: MapConductorForMapTiler::MapTilerDesign
  public static let Basic: MapConductorForMapTiler::MapTilerDesign
  public static let Bright: MapConductorForMapTiler::MapTilerDesign
  public static let Satellite: MapConductorForMapTiler::MapTilerDesign
  public static let Outdoor: MapConductorForMapTiler::MapTilerDesign
  public static let Winter: MapConductorForMapTiler::MapTilerDesign
  public static let Topo: MapConductorForMapTiler::MapTilerDesign
  public static let Toner: MapConductorForMapTiler::MapTilerDesign
  public static let Dataviz: MapConductorForMapTiler::MapTilerDesign
  public static let Backdrop: MapConductorForMapTiler::MapTilerDesign
  public static let Ocean: MapConductorForMapTiler::MapTilerDesign
  public static let Landscape: MapConductorForMapTiler::MapTilerDesign
  public static let Aquarelle: MapConductorForMapTiler::MapTilerDesign
  public static let OpenStreetMap: MapConductorForMapTiler::MapTilerDesign
  public static let all: [MapConductorForMapTiler::MapTilerDesign]
  public static func fromId(_ id: Swift::String?) -> MapConductorForMapTiler::MapTilerDesign
  public static func == (a: MapConductorForMapTiler::MapTilerDesign, b: MapConductorForMapTiler::MapTilerDesign) -> Swift::Bool
  public typealias Identifier = Swift::String
  public func hash(into hasher: inout Swift::Hasher)
  public var hashValue: Swift::Int {
    get
  }
}
@_Concurrency::MainActor @preconcurrency public struct MapTilerMapView : SwiftUICore::View {
  @_Concurrency::MainActor @preconcurrency public init(state: MapConductorForMapTiler::MapTilerViewState, apiKey: Swift::String? = nil, cameraRestriction: MapConductorFoundation::CameraRestriction? = nil, onMapLoaded: MapConductorFoundation::OnMapLoadedHandler<MapConductorForMapTiler::MapTilerViewState>? = nil, onMapClick: MapConductorFoundation::OnMapEventHandler? = nil, onMapLongClick: MapConductorFoundation::OnMapEventHandler? = nil, onCameraMoveStart: MapConductorFoundation::OnCameraMoveHandler? = nil, onCameraMove: MapConductorFoundation::OnCameraMoveHandler? = nil, onCameraMoveEnd: MapConductorFoundation::OnCameraMoveHandler? = nil, sdkInitialize: (() -> Swift::Void)? = nil, style: (any MapConductorFoundation::MapViewStyle)? = nil, onStyleDiagnostics: (([Swift::String]) -> Swift::Void)? = nil, @MapConductorSwiftUI::MapViewContentBuilder content: @escaping () -> MapConductorSwiftUI::MapViewContent = { MapViewContent() })
  @_Concurrency::MainActor @preconcurrency public var body: some SwiftUICore::View {
    get
  }
  public typealias Body = @_opaqueReturnTypeOf("$s015MapConductorForA5Tiler0adA4ViewV4bodyQrvp", 0) __
}
public typealias MapTilerActualMarker = MapLibre::MLNPointFeature
public typealias MapTilerActualPolyline = MapLibre::MLNPolyline
public typealias MapTilerActualCircle = MapLibre::MLNPolygon
public typealias MapTilerActualPolygon = MapLibre::MLNPolygon
final public class MapTilerViewState : MapConductorFoundation::MapViewState<MapConductorForMapTiler::MapTilerMapDesignType> {
  final public var mapViewHolder: MapConductorForMapTiler::MapTilerMapViewHolder? {
    get
  }
  override final public var mapDesignType: MapConductorForMapTiler::MapTilerMapDesignType {
    get
    set
  }
  public init(id: Swift::String, mapDesignType: MapConductorForMapTiler::MapTilerMapDesignType = MapTilerDesign.Streets, cameraPosition: MapConductorFoundation::MapCameraPosition = .Default, uiSettings: MapConductorFoundation::MapUISettings = MapUISettings())
  convenience public init(mapDesignType: MapConductorForMapTiler::MapTilerMapDesignType = MapTilerDesign.Streets, cameraPosition: MapConductorFoundation::MapCameraPosition = .Default, uiSettings: MapConductorFoundation::MapUISettings = MapUISettings())
  override final public func getMapViewHolder() -> MapConductorFoundation::AnyMapViewHolder?
  @objc deinit
}
@_hasMissingDesignatedInitializers final public class MapTilerMapViewHolder : MapConductorFoundation::MapViewHolderProtocol {
  final public let mapView: MapLibre::MLNMapView
  final public let map: MapLibre::MLNMapView
  final public func toScreenOffset(position: any MapConductorFoundation::GeoPointProtocol) -> CoreFoundation::CGPoint?
  final public func fromScreenOffsetSync(offset: CoreFoundation::CGPoint) -> MapConductorFoundation::GeoPoint?
  public typealias ActualMap = MapLibre::MLNMapView
  public typealias ActualMapView = MapLibre::MLNMapView
  @objc deinit
}
extension MapConductorForMapTiler::MapTilerMapView : Swift::Sendable {}
