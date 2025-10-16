//
//  AppDelegate.swift
//  Weather
//
//  Created by Kholmurodov Sarvarbek     on 27/09/25.
//

import UIKit
import CoreData



@main
class AppDelegate: UIResponder, UIApplicationDelegate {

    var window: UIWindow?

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        
        window = UIWindow(frame: UIScreen.main.bounds)
        
        let starterVC = MainViewController()
        let navController = UINavigationController(rootViewController: starterVC)
        
        window?.rootViewController = navController
        window?.makeKeyAndVisible()
        
        return true
    }
}

