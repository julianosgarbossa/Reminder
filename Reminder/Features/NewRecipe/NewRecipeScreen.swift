//
//  NewRecipeScreen.swift
//  Reminder
//
//  Created by Juliano Sgarbossa on 10/12/26.
//

import UIKit
import Lottie

protocol NewRecipeScreenDelegate: AnyObject {
    func tappedBackButton()
    func tappedAddButton()
}

class NewRecipeScreen: UIView {
    private weak var delegate: NewRecipeScreenDelegate?
    
    func delegate(delegate: NewRecipeScreenDelegate) {
        self.delegate = delegate
    }
    
    private lazy var backButton: UIButton = {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setImage(UIImage(named: Icon.Name.arrowLeft), for: .normal)
        button.tintColor = Color.gray100
        button.addTarget(self, action: #selector(tappedBackButton), for: .touchUpInside)
        return button
    }()
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = Typography.heading
        label.textColor = Color.primaryRedBase
        label.text = Localizable.NewRecipe.title
        return label
    }()
    
    private lazy var descriptionLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = Typography.body
        label.textColor = Color.gray200
        label.text = Localizable.NewRecipe.description
        label.numberOfLines = 0
        return label
    }()
    
    lazy var remedyInputView: InputView = {
        let inputView = InputView(title: Localizable.NewRecipe.remedyTitle,
                                  placeholder: Localizable.NewRecipe.remedyPlaceholder)
        inputView.translatesAutoresizingMaskIntoConstraints = false
        return inputView
    }()
    
    lazy var timeInputView: InputView = {
        let inputView = InputView(title: Localizable.NewRecipe.timeTitle,
                                  placeholder: Localizable.NewRecipe.timePlaceholder)
        inputView.translatesAutoresizingMaskIntoConstraints = false
        return inputView
    }()
    
    private lazy var timePicker: UIDatePicker = {
        let datePicker = UIDatePicker()
        datePicker.translatesAutoresizingMaskIntoConstraints = false
        datePicker.datePickerMode = .time
        datePicker.preferredDatePickerStyle = .wheels
        return datePicker
    }()
    
    lazy var recurrenceInputView: InputView = {
        let inputView = InputView(title: Localizable.NewRecipe.recurrenceTitle,
                                  placeholder: Localizable.NewRecipe.recurrencePlaceholder)
        inputView.translatesAutoresizingMaskIntoConstraints = false
        return inputView
    }()
    
    private lazy var recurrencePicker: UIPickerView = {
        let pickerView = UIPickerView()
        pickerView.translatesAutoresizingMaskIntoConstraints = false
        return pickerView
    }()
    
    lazy var checkboxView: CheckboxView = {
        let checkboxView = CheckboxView(title: Localizable.NewRecipe.checkboxTitle)
        checkboxView.translatesAutoresizingMaskIntoConstraints = false
        return checkboxView
    }()
    
    private lazy var addButton: UIButton = {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.backgroundColor = Color.primaryRedBase
        button.titleLabel?.textColor = Color.gray800
        button.layer.cornerRadius = Spacing.medium
        button.titleLabel?.font = Typography.subHeading
        button.setTitle(Localizable.NewRecipe.addButtonTitle, for: .normal)
        button.setImage(UIImage(named: Icon.Name.plus), for: .normal)
        button.tintColor = Color.gray800
        button.addTarget(self, action: #selector(tappedAddButton), for: .touchUpInside)
        return button
    }()
    
    lazy var sucessAnimationView: LottieAnimationView = {
        let animationView = LottieAnimationView(name: Animation.Name.success)
        animationView.translatesAutoresizingMaskIntoConstraints = false
        animationView.isHidden = true
        animationView.contentMode = .scaleAspectFit
        animationView.loopMode = .playOnce
        return animationView
    }()
    
    @objc
    private func tappedBackButton(_ sender: UIButton) {
        delegate?.tappedBackButton()
    }
    
    @objc
    private func tappedAddButton(_ sender: UIButton) {
        delegate?.tappedAddButton()
        remedyInputView.inputTextField.text = ""
        timeInputView.inputTextField.text = ""
        recurrenceInputView.inputTextField.text = ""
        validateInputs()
    }
    
    @objc
    private func inputDidChange(_ sender: UITextField) {
        validateInputs()
    }
    
    @objc
    private func tappedSelectTimePicker(_ sender: UIButton) {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        timeInputView.inputTextField.text = formatter.string(from: timePicker.date)
        timeInputView.inputTextField.resignFirstResponder()
    }
    
    @objc
    private func tappedSelectRecurrencePicker(_ sender: UIButton) {
        recurrenceInputView.inputTextField.resignFirstResponder()
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        addVisualElements()
        validateInputs()
        setupObservers()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func addVisualElements() {
        backgroundColor = Color.gray800
        addSubview(backButton)
        addSubview(titleLabel)
        addSubview(descriptionLabel)
        addSubview(remedyInputView)
        addSubview(timeInputView)
        addSubview(recurrenceInputView)
        addSubview(checkboxView)
        addSubview(addButton)
        addSubview(sucessAnimationView)
        
        configConstraints()
        setupTimeInput()
        setupRecurrenceInput()
    }
    
    private func configConstraints() {
        NSLayoutConstraint.activate([
            backButton.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: Spacing.medium),
            backButton.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Spacing.medium),
            backButton.heightAnchor.constraint(equalToConstant: Spacing.medium),
            backButton.widthAnchor.constraint(equalToConstant: Spacing.medium),
            
            titleLabel.topAnchor.constraint(equalTo: backButton.bottomAnchor, constant: Spacing.large),
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Spacing.medium),
            titleLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -Spacing.medium),
            
            descriptionLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: Spacing.tiny),
            descriptionLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            descriptionLabel.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor),
            
            remedyInputView.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: Spacing.large),
            remedyInputView.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            remedyInputView.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor),
            
            timeInputView.topAnchor.constraint(equalTo: remedyInputView.bottomAnchor, constant: Spacing.medium),
            timeInputView.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            timeInputView.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor),
            
            recurrenceInputView.topAnchor.constraint(equalTo: timeInputView.bottomAnchor, constant: Spacing.medium),
            recurrenceInputView.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            recurrenceInputView.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor),
            
            checkboxView.topAnchor.constraint(equalTo: recurrenceInputView.bottomAnchor, constant: Spacing.medium),
            checkboxView.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            
            addButton.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            addButton.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor),
            addButton.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.bottomAnchor, constant: -Spacing.medium),
            addButton.heightAnchor.constraint(equalToConstant: Spacing.huge),
            
            sucessAnimationView.centerXAnchor.constraint(equalTo: centerXAnchor),
            sucessAnimationView.centerYAnchor.constraint(equalTo: centerYAnchor),
        ])
    }
    
    private func validateInputs() {
        let isRemedyFilled = !(remedyInputView.inputTextField.text ?? "").isEmpty
        let isTimeFilled = !(timeInputView.inputTextField.text ?? "").isEmpty
        let isRecurrenceFilled = !(recurrenceInputView.inputTextField.text ?? "").isEmpty
        
        addButton.isEnabled = isRemedyFilled && isTimeFilled && isRecurrenceFilled
        addButton.backgroundColor = addButton.isEnabled ? Color.primaryRedBase : Color.primaryRedBase.withAlphaComponent(0.4)
    }
    
    private func setupObservers() {
        remedyInputView.inputTextField.addTarget(self, action: #selector(inputDidChange), for: .editingDidEnd)
        timeInputView.inputTextField.addTarget(self, action: #selector(inputDidChange), for: .editingDidEnd)
        recurrenceInputView.inputTextField.addTarget(self, action: #selector(inputDidChange), for: .editingDidEnd)
    }
    
    private func setupTimeInput() {
        let accessoryView = UIView(
            frame: CGRect(x: 0, y: 0, width: 320, height: Spacing.giant)
        )
        accessoryView.autoresizingMask = .flexibleWidth
        accessoryView.backgroundColor = Color.gray800

        var configuration = UIButton.Configuration.filled()
        var title = AttributedString(Localizable.NewRecipe.timeDoneButtonTitle)
        title.font = Typography.subHeading
        configuration.attributedTitle = title
        configuration.image = UIImage(systemName: Icon.Name.checkmark)
        configuration.imagePadding = Spacing.tiny
        configuration.baseBackgroundColor = Color.primaryRedBase
        configuration.baseForegroundColor = Color.gray800
        configuration.cornerStyle = .capsule
        configuration.contentInsets = NSDirectionalEdgeInsets(
            top: Spacing.tiny, leading: Spacing.regular,
            bottom: Spacing.tiny, trailing: Spacing.regular
        )

        let doneButton = UIButton(configuration: configuration)
        doneButton.translatesAutoresizingMaskIntoConstraints = false
        doneButton.addTarget(self, action: #selector(tappedSelectTimePicker), for: .touchUpInside)
        accessoryView.addSubview(doneButton)

        NSLayoutConstraint.activate([
            doneButton.trailingAnchor.constraint(equalTo: accessoryView.trailingAnchor, constant: -Spacing.medium),
            doneButton.centerYAnchor.constraint(equalTo: accessoryView.centerYAnchor),
            doneButton.heightAnchor.constraint(equalToConstant: Spacing.huge)
        ])

        timeInputView.inputTextField.inputView = timePicker
        timeInputView.inputTextField.inputAccessoryView = accessoryView
    }
    
    private func setupRecurrenceInput() {
        let accessoryView = UIView(
            frame: CGRect(x: 0, y: 0, width: 320, height: Spacing.giant)
        )
        accessoryView.autoresizingMask = .flexibleWidth
        accessoryView.backgroundColor = Color.gray800

        var configuration = UIButton.Configuration.filled()
        var title = AttributedString(Localizable.NewRecipe.timeDoneButtonTitle)
        title.font = Typography.subHeading
        configuration.attributedTitle = title
        configuration.image = UIImage(systemName: "checkmark")
        configuration.imagePadding = Spacing.tiny
        configuration.baseBackgroundColor = Color.primaryRedBase
        configuration.baseForegroundColor = Color.gray800
        configuration.cornerStyle = .capsule
        configuration.contentInsets = NSDirectionalEdgeInsets(
            top: Spacing.tiny, leading: Spacing.regular,
            bottom: Spacing.tiny, trailing: Spacing.regular
        )

        let doneButton = UIButton(configuration: configuration)
        doneButton.translatesAutoresizingMaskIntoConstraints = false
        doneButton.addTarget(self, action: #selector(tappedSelectRecurrencePicker), for: .touchUpInside)
        accessoryView.addSubview(doneButton)
        
        NSLayoutConstraint.activate([
            doneButton.trailingAnchor.constraint(equalTo: accessoryView.trailingAnchor, constant: -Spacing.medium),
            doneButton.centerYAnchor.constraint(equalTo: accessoryView.centerYAnchor),
            doneButton.heightAnchor.constraint(equalToConstant: Spacing.huge)
        ])
        
        recurrenceInputView.inputTextField.inputView = recurrencePicker
        recurrenceInputView.inputTextField.inputAccessoryView = accessoryView
    }
    
    func configPickerViewProtocols(delegate: UIPickerViewDelegate, dataSource: UIPickerViewDataSource) {
        recurrencePicker.delegate = delegate
        recurrencePicker.dataSource = dataSource
    }
}
