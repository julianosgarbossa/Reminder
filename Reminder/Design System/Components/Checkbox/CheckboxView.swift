//
//  CheckboxView.swift
//  Reminder
//
//  Created by Juliano Sgarbossa on 10/12/26.
//

import UIKit

import UIKit
import ReminderFramework

class CheckboxView: UIView {
    lazy var toogleCheckbox: ToogleCheckBoxButton = {
        let toogleCheckbox = ToogleCheckBoxButton()
        toogleCheckbox.translatesAutoresizingMaskIntoConstraints = false
        return toogleCheckbox
    }()

    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = Typography.input
        label.textColor = Color.gray200
        return label
    }()
    
    @objc
    private func checkboxToogle() {
        let isChecked = toogleCheckbox.getIsCheckedState()
        if isChecked {
            accessibilityTraits = [.button, .selected]
            UIAccessibility.post(notification: .announcement, argument: "Checkbox marcado")
        } else {
            accessibilityTraits = [.button]
            UIAccessibility.post(notification: .announcement, argument: "Checkbox desmarcado")
        }
    }

    init(title: String) {
        super.init(frame: .zero)
        self.titleLabel.text = title
        setVisualElements()
        setupAcessibility()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setVisualElements() {
        self.addSubview(toogleCheckbox)
        self.addSubview(titleLabel)

        self.setConstraints()
    }

    private func setConstraints() {
        NSLayoutConstraint.activate([
            toogleCheckbox.topAnchor.constraint(equalTo: topAnchor),
            toogleCheckbox.leadingAnchor.constraint(equalTo: leadingAnchor),
            toogleCheckbox.bottomAnchor.constraint(equalTo: bottomAnchor),
            toogleCheckbox.heightAnchor.constraint(equalToConstant: Spacing.medium),
            toogleCheckbox.widthAnchor.constraint(equalToConstant: Spacing.medium),

            titleLabel.centerYAnchor.constraint(equalTo: toogleCheckbox.centerYAnchor),
            titleLabel.leadingAnchor.constraint(equalTo: toogleCheckbox.trailingAnchor, constant: Spacing.small),
            titleLabel.trailingAnchor.constraint(equalTo: trailingAnchor),
        ])
    }
    
    private func setupAcessibility() {
        isAccessibilityElement = true
        accessibilityLabel = "Checkbox para tomar o remedio na hora atual"
        accessibilityHint = "Toque neste componente, que é um quadrado para alternar se você tomou o remedio agora ou não"
        accessibilityTraits = [.button]
        
        toogleCheckbox.addTarget(self, action: #selector(checkboxToogle), for: .touchUpInside)
    }
}
