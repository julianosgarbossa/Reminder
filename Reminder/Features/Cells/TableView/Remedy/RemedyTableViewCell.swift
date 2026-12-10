//
//  RemedyTableViewCell.swift
//  Reminder
//
//  Created by Juliano Sgarbossa on 10/12/26.
//

import UIKit

protocol RemedyTableViewCellDelegate: AnyObject {
    func tappedTrashButton(id: Int, remedy: String)
}

class RemedyTableViewCell: UITableViewCell {
    static let identifier: String = String(describing: RemedyTableViewCell.self)
    
    private weak var delegate: RemedyTableViewCellDelegate?
    
    func delegate(delegate: RemedyTableViewCellDelegate) {
        self.delegate = delegate
    }
    
    private var recipeID: Int?
    private var remedy: String?
    
    private lazy var screen: RemedyTableViewCellScreen = {
        let screen = RemedyTableViewCellScreen()
        screen.translatesAutoresizingMaskIntoConstraints = false
        screen.backgroundColor = Color.gray700
        screen.layer.masksToBounds = true
        screen.layer.cornerRadius = Spacing.small
        return screen
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        addVisualElements()
        configProtocols()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func configProtocols() {
        screen.delegate(delegate: self)
    }
    
    private func addVisualElements() {
        selectionStyle = .none
        
        contentView.addSubview(screen)
        
        configConstraints()
    }
    
    private func configConstraints() {
        NSLayoutConstraint.activate([
            screen.topAnchor.constraint(equalTo: contentView.topAnchor),
            screen.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            screen.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            screen.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -Spacing.small)
        ])
    }
    
    func setupCell(recipe: Recipe) {
        recipeID = recipe.id
        remedy = recipe.remedy
        screen.titleLabel.text = recipe.remedy
        screen.timeLabel.text = recipe.time
        screen.recurrenceLabel.text = recipe.recurrence
    }
}

extension RemedyTableViewCell: RemedyTableViewCellScreenDelegate {
    func tappedTrashButton() {
        guard let id = recipeID,
              let remedy = remedy else { return }
        delegate?.tappedTrashButton(id: id, remedy: remedy)
    }
}
