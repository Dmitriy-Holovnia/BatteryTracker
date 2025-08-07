//
//  AppServiceProvider.swift
//  BatteryTracker
//
//  Created by Dmitriy Holovnia on 07.08.2025.
//

import Foundation

protocol ServiceProvider {
    var batteryService: BatteryService { get }
}

final class AppServiceProvider: ServiceProvider {
    let batteryService: BatteryService

    init() {
        self.batteryService = BatteryService()
    }
}
