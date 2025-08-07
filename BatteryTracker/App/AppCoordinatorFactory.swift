//
//  AppCoordinatorFactory.swift
//  BatteryTracker
//
//  Created by Dmitriy Holovnia on 07.08.2025.
//

import UIKit

protocol CoordinatorFactory {
    func makeHomeCoordinator(navigation: UINavigationController, container: Container) -> HomeCoordinator
}

final class AppCoordinatorFactory: CoordinatorFactory {

    func makeHomeCoordinator(navigation: UINavigationController, container: Container) -> HomeCoordinator {
        HomeCoordinator(navigationController: navigation, container: container)
    }

}
