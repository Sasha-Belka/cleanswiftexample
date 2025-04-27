//
//  AppDelegate.swift
//  CleanSwiftExample
//
//  Created by Developer on 26.04.2025.
//

import UIKit
import CoreData

@main
class AppDelegate: UIResponder, UIApplicationDelegate {
    
    var window: UIWindow?
    var flowCoordinator: IFlowCoordinator?
    lazy var persistentContainer: NSPersistentContainer = {
        let container = NSPersistentContainer(name: "Model")
        container.loadPersistentStores { (storeDescription, error) in
            if let error = error as NSError? {
                fatalError("Error: \(error), \(error.userInfo)")
            }
        }
        return container
    }()

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        
        let window: UIWindow = UIWindow(frame: UIScreen.main.bounds)
        self.window = window
        
        flowCoordinator = FlowCoordinator(window: window)
        flowCoordinator?.start()
        
        
        return true
    }
}

