//
//  HomeViewModel.swift
//  BatteryTracker
//
//  Created by Dmitriy Holovnia on 07.08.2025.
//

import Combine
import Foundation

final class HomeViewModel: ObservableObject {
    
    var onDetailTapped: (() -> Void)?
    
    private let batteryService: BatteryService
    private var cancellables = Set<AnyCancellable>()
    
    init(batteryService: BatteryService) {
        self.batteryService = batteryService
    }

    func startBatterMonitoring() {
        batteryService.startMonitoring()
    }
    
    func detailButtonTapped() {
        onDetailTapped?()
    }
}
