//
//  File.swift
//  
//
//  Created by Emirhan Tunç on 20.01.2026.
//

import Foundation
import SwiftUI
import CoreLocation
import Observation

@available(iOS 17.0, *)
@Observable
public class Router {
    public var path = NavigationPath()
    
    public init() {}
    
    public func navigate(to route: SaveRoute) {
        path.append(route)
    }
    
    public func pop() {
        path.removeLast()
    }
    
    public func popToRoot() {
        path.removeLast(path.count)
    }
}
