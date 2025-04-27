//
//  CharacterTableViewCell.swift
//  CleanSwiftExample
//
//  Created by Developer on 26.04.2025.
//

import UIKit

struct CharacterTableViewCellModel: CellModel {
    var cellClass: AnyClass = CharacterTableViewCell.self
    let id: Int
    let title: String
    let avatarUrl: String
}

final class CharacterTableViewCell: UITableViewCell, BaseTableViewCell {
    
    // UI elements
    private let containerView: UIView = UIView()
    private let titleLabel: UILabel = UILabel()
    private let avatarImage: UIImageView = UIImageView()

    // MARK: - Init
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setup()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func configure(with model: CellModel) {
        guard let model = model as? CharacterTableViewCellModel else { return }
        titleLabel.text = model.title
        
        if let url = URL(string: model.avatarUrl) {
            avatarImage.setImageWith(url: url)
        }
    }

    // MARK: - Private

    private func setup() {
        backgroundColor = .clear
        selectionStyle = .none
        setupContainerView()
        setupAvatar()
        setupTitleLabel()
    }
    
    private func setupContainerView() {
        contentView.addSubview(containerView)
        containerView.backgroundColor = .white
        containerView.layer.cornerRadius = 16
        containerView.snp.makeConstraints {
            $0.top.equalTo(12)
            $0.centerX.bottom.leading.equalToSuperview()
        }
    }
    
    private func setupTitleLabel() {
        containerView.addSubview(titleLabel)
        titleLabel.font = .systemFont(ofSize: 16, weight: .medium)
        titleLabel.numberOfLines = 0
        
        titleLabel.snp.makeConstraints {
            $0.leading.equalTo(avatarImage.snp.trailing).offset(12)
            $0.centerY.equalTo(avatarImage.snp.centerY)
        }
    }
    
    private func setupAvatar() {
        containerView.addSubview(avatarImage)
        avatarImage.layer.cornerRadius = 30
        avatarImage.layer.borderColor = UIColor.black.cgColor
        avatarImage.layer.borderWidth = 1
        avatarImage.contentMode = .scaleAspectFill
        avatarImage.clipsToBounds = true
        
        avatarImage.snp.makeConstraints {
            $0.size.equalTo(60)
            $0.leading.top.equalTo(16)
            $0.centerY.equalToSuperview()
        }
    }
}
