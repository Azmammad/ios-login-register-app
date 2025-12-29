//
//  SceneDelegate.swift
//  Onboarding – Login – Register
//
//  Created by Əzi Cəbrayılov on 17.12.25.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?


    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = (scene as? UIWindowScene) else { return }
        window = UIWindow(windowScene: windowScene)
        let isOnboarded = UserDefaults.standard.bool(forKey: "isOnboarded")
        let rootVC: UIViewController
        if isOnboarded {
            rootVC = LoginBuilder().build()
        }else {
            rootVC = WelcomeViewController()
        }
        window?.rootViewController = UINavigationController(rootViewController: rootVC)
        window?.makeKeyAndVisible()
    }

    func sceneDidDisconnect(_ scene: UIScene) {}

    func sceneDidBecomeActive(_ scene: UIScene) {}

    func sceneWillResignActive(_ scene: UIScene) {}

    func sceneWillEnterForeground(_ scene: UIScene) {}

    func sceneDidEnterBackground(_ scene: UIScene) {}


}

