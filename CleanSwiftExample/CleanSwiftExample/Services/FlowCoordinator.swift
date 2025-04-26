//
//  FlowCoordinator.swift
//  CleanSwiftExample
//
//  Created by Developer on 26.04.2025.
//

import UIKit

protocol IFlowCoordinator {
    func start()
}

final class FlowCoordinator: IFlowCoordinator {

    // Dependencies
    private weak var window: UIWindow?
    private let mainAssembly: IMainAssembly

    // MARK: - Initialization

    init(
        window: UIWindow,
        mainAssembly: IMainAssembly = MainAssembly()
    ) {
        self.window = window
        self.mainAssembly = mainAssembly
    }

    // MARK: - IFlowCoordinator

    func start() {
        window?.backgroundColor = .white
        window?.makeKeyAndVisible()
        
        switchToMain()
    }

    // MARK: - Private

    private func switchToMain() {
        let controller: UIViewController = mainAssembly.assemble()
        switchTo(UINavigationController(rootViewController: controller))
    }
    
    private func switchTo(_ viewController: UIViewController) {
        let snapShot: UIView? = window?.snapshotView(afterScreenUpdates: true)
        if let snapShot: UIView = snapShot {
            window?.addSubview(snapShot)
        }
        dismiss(viewController) { [weak self] in
            self?.window?.rootViewController = viewController
            if let snapShot: UIView = snapShot {
                self?.window?.bringSubviewToFront(snapShot)
                UIView.animate(withDuration: 0.3, animations: {
                    snapShot.layer.opacity = 0
                }, completion: { _ in
                    DispatchQueue.main.async {
                        snapShot.removeFromSuperview()
                    }
                })
            }
        }
    }

    private func dismiss(_ viewController: UIViewController, completion: @escaping () -> Void) {
        if viewController.presentedViewController != nil {
            self.dismiss(viewController, completion: {
                viewController.dismiss(animated: false, completion: {
                    completion()
                })
            })
        } else {
            completion()
        }
    }
}
