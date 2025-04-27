//
//  DetailViewController.swift
//  CleanSwiftExample
//
//  Created by Developer on 26.04.2025.
//

import UIKit
import SnapKit

protocol IDetailViewController: UIViewController {
    func setup(with model: DetailModel)
}

final class DetailViewController: UIViewController, IDetailViewController {
    
    
    // MARK: UI elements
    
    private let avatarImage = UIImageView()
    private let nameLabel: UILabel = UILabel()
    
    // MARK: Properties
    
    var interactor: IDetailInteractor?
    
    // MARK: Initialization
    
    init(
        interactor: IDetailInteractor
    ) {
        self.interactor = interactor

        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: View lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
        interactor?.viewDidLoad()
    }
    
    // MARK: IDetailViewController
    
    func setup(with model: DetailModel) {
        avatarImage.setImageWith(url: URL(string: model.avatarUrl))
        nameLabel.text = model.name
    }
    
    // MARK: Private
    
    private func setup() {
        view.backgroundColor = .white
        setupAvatar()
        setupNameLabel()
    }
    
    private func setupAvatar() {
        view.addSubview(avatarImage)
        avatarImage.contentMode = .scaleAspectFill
        
        avatarImage.snp.makeConstraints {
            $0.size.equalTo(100)
            $0.top.equalTo(view.safeAreaLayoutGuide.snp.top).offset(32)
            $0.centerX.equalToSuperview()
        }
    }
    
    private func setupNameLabel() {
        view.addSubview(nameLabel)
        nameLabel.font = .systemFont(ofSize: 24, weight: .medium)
        nameLabel.numberOfLines = 0
        nameLabel.textAlignment = .center
        
        nameLabel.snp.makeConstraints {
            $0.top.equalTo(avatarImage.snp.bottom).offset(12)
            $0.centerX.equalToSuperview()
            $0.leading.equalTo(16)
        }
    }
        
}
