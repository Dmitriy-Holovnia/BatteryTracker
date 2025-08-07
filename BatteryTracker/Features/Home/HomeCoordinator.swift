//
//  HomeCoordinator.swift
//  BatteryTracker
//
//  Created by Dmitriy Holovnia on 07.08.2025.
//

import UIKit
import SwiftUI

final class HomeCoordinator: Coordinator {
    
    var childCoordinators: [Coordinator] = []
    private let container: Container
    private let navigationController: UINavigationController

    init(navigationController: UINavigationController, container: Container) {
        self.navigationController = navigationController
        self.container = container
    }

    func start() {
        let viewModel = HomeViewModel(batteryService: container.services.batteryService)
        viewModel.onDetailTapped = { [weak self] in
            self?.showDetail()
        }
        let view = HomeView(viewModel: viewModel)
        let hosting = UIHostingController(rootView: view)
        navigationController.setViewControllers([hosting], animated: false)
    }

    private func showDetail() {
        // example of navigation
    }
}
