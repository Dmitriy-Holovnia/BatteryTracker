//
//  AppContainer.swift
//  BatteryTracker
//
//  Created by Dmitriy Holovnia on 07.08.2025.
//

import Foundation

protocol Container {
    var services: ServiceProvider { get }
    var coordinators: CoordinatorFactory { get }
}

final class AppContainer: Container {
    let services: ServiceProvider
    let coordinators: CoordinatorFactory

    init() {
        self.services = AppServiceProvider()
        self.coordinators = AppCoordinatorFactory()
    }
}
