//
//  RemedyTableViewCellScreen.swift
//  Reminder
//
//  Created by Juliano Sgarbossa on 10/12/26.
//

import UIKit

protocol RemedyTableViewCellScreenDelegate: AnyObject {
    func tappedTrashButton()
}

class RemedyTableViewCellScreen: UIView {
    private weak var delegate: RemedyTableViewCellScreenDelegate?
    
    func delegate(delegate: RemedyTableViewCellScreenDelegate) {
        self.delegate = delegate
    }
    
    lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = Typography.subHeading
        label.textColor = Color.gray200
        return label
    }()
    
    private lazy var trashButton: UIButton = {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setImage(UIImage(named: Icon.Name.trash), for: .normal)
        button.addTarget(self, action: #selector(tappedTrashButton), for: .touchUpInside)
        return button
    }()
    
    private lazy var timeBackgroundView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = Color.gray500
        view.layer.cornerRadius = Spacing.small
        return view
    }()
    
    private lazy var timeImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(named: Icon.Name.clock)
        return imageView
    }()
    
    lazy var timeLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = Typography.tag
        label.textColor = Color.gray100
        return label
    }()
    
    private lazy var recurrenceBackgroundView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = Color.gray500
        view.layer.cornerRadius = Spacing.small
        return view
    }()
    
    private lazy var recurrenceImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(named: Icon.Name.loop)
        return imageView
    }()
    
    lazy var recurrenceLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = Typography.tag
        label.textColor = Color.gray100
        return label
    }()
    
    @objc
    private func tappedTrashButton(_ sender: UIButton) {
        delegate?.tappedTrashButton()
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        addVisualElements()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func addVisualElements() {
        addSubview(titleLabel)
        addSubview(trashButton)
        addSubview(timeBackgroundView)
        timeBackgroundView.addSubview(timeImageView)
        timeBackgroundView.addSubview(timeLabel)
        addSubview(recurrenceBackgroundView)
        recurrenceBackgroundView.addSubview(recurrenceImageView)
        recurrenceBackgroundView.addSubview(recurrenceLabel)
        
        configConstraints()
    }
    
    private func configConstraints() {
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: topAnchor, constant: Spacing.regular),
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Spacing.regular),
            titleLabel.trailingAnchor.constraint(equalTo: trashButton.leadingAnchor, constant: -Spacing.tiny),
            
            trashButton.centerYAnchor.constraint(equalTo: titleLabel.centerYAnchor),
            trashButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -Spacing.regular),
            trashButton.heightAnchor.constraint(equalToConstant: Spacing.regular),
            trashButton.widthAnchor.constraint(equalToConstant: Spacing.regular),
            
            timeBackgroundView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: Spacing.small),
            timeBackgroundView.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            timeBackgroundView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -Spacing.regular),
            timeBackgroundView.heightAnchor.constraint(equalToConstant: Spacing.backgroundViewHeight),
            
            timeImageView.centerYAnchor.constraint(equalTo: timeBackgroundView.centerYAnchor),
            timeImageView.leadingAnchor.constraint(equalTo: timeBackgroundView.leadingAnchor, constant: Spacing.tiny),
            timeImageView.heightAnchor.constraint(equalToConstant: Spacing.regular),
            timeImageView.widthAnchor.constraint(equalToConstant: Spacing.regular),
            
            timeLabel.centerYAnchor.constraint(equalTo: timeBackgroundView.centerYAnchor),
            timeLabel.leadingAnchor.constraint(equalTo: timeImageView.trailingAnchor, constant: Spacing.tiny),
            timeLabel.trailingAnchor.constraint(equalTo: timeBackgroundView.trailingAnchor, constant: -Spacing.small),
            
            recurrenceBackgroundView.centerYAnchor.constraint(equalTo: timeBackgroundView.centerYAnchor),
            recurrenceBackgroundView.leadingAnchor.constraint(equalTo: timeBackgroundView.trailingAnchor, constant: Spacing.tiny),
            recurrenceBackgroundView.trailingAnchor.constraint(lessThanOrEqualTo: trailingAnchor, constant: -Spacing.regular),
            recurrenceBackgroundView.heightAnchor.constraint(equalToConstant: Spacing.backgroundViewHeight),
            
            recurrenceImageView.centerYAnchor.constraint(equalTo: recurrenceBackgroundView.centerYAnchor),
            recurrenceImageView.leadingAnchor.constraint(equalTo: recurrenceBackgroundView.leadingAnchor, constant: Spacing.tiny),
            recurrenceImageView.heightAnchor.constraint(equalToConstant: Spacing.regular),
            recurrenceImageView.widthAnchor.constraint(equalToConstant: Spacing.regular),
            
            recurrenceLabel.centerYAnchor.constraint(equalTo: recurrenceBackgroundView.centerYAnchor),
            recurrenceLabel.leadingAnchor.constraint(equalTo: recurrenceImageView.trailingAnchor, constant: Spacing.tiny),
            recurrenceLabel.trailingAnchor.constraint(equalTo: recurrenceBackgroundView.trailingAnchor, constant: -Spacing.small)
        ])
    }
}
