//
//  SceneDelegate.swift
//  BatteryTracker
//
//  Created by Dmitriy Holovnia on 07.08.2025.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    
    var window: UIWindow?
    private lazy var appContainer = AppContainer()
    
    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = (scene as? UIWindowScene) else { return }
        window = UIWindow(windowScene: windowScene)
        let navigationController = AppNavigationControllerProvider.makeNavigationController()
        let coordinator = AppCoordinator(window: window, navigation: navigationController, container: appContainer)
        coordinator.start()
    }
    
}
