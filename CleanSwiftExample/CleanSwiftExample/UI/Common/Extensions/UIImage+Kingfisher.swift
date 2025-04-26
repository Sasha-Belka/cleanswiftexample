//
//  UIImage+Kingfisher.swift
//  CleanSwiftExample
//
//  Created by Developer on 26.04.2025.
//

import Kingfisher
import UIKit

typealias SetImageCompletionHandlerType = (Result<RetrieveImageResult, KingfisherError>) -> Void

extension UIImageView {
    
    func setImageWith(
        url: URL?,
        useActivity: Bool = true,
        fromeMemoryOrRefresh: Bool = false,
        completionHandler: SetImageCompletionHandlerType? = nil
    ) {
        kf.indicatorType = useActivity ? .activity : .none
        var options: KingfisherOptionsInfo = [.transition(.fade(0.5))]
        if fromeMemoryOrRefresh {
            options.append(.fromMemoryCacheOrRefresh)
        }
        kf.setImage(with: url,
                    options: options,
                    completionHandler: completionHandler)
    }
}
