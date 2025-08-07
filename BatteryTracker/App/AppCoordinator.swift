//
//  AppCoordinator.swift
//  BatteryTracker
//
//  Created by Dmitriy Holovnia on 07.08.2025.
//

import UIKit

protocol Coordinator: AnyObject {
    var childCoordinators: [Coordinator] { get set }
    func start()
}

final class AppCoordinator: Coordinator {
    var childCoordinators: [Coordinator] = []
    private weak var window: UIWindow?
    private let container: Container
    private let navigation: UINavigationController

    init(window: UIWindow?, navigation: UINavigationController, container: Container) {
        self.window = window
        self.navigation = navigation
        self.container = container
    }

    func start() {
        showHome()
        window?.rootViewController = navigation
        window?.makeKeyAndVisible()
    }

    private func showHome() {
        let homeCoordinator = container.coordinators.makeHomeCoordinator(navigation: navigation, container: container)
        childCoordinators.append(homeCoordinator)
        homeCoordinator.start()
    }
}

