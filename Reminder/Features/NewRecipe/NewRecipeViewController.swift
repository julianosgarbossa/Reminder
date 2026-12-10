//
//  NewRecipeViewController.swift
//  Reminder
//
//  Created by Juliano Sgarbossa on 10/12/26.
//

import UIKit
import Lottie
import ReminderFramework

protocol NewRecipeViewControllerDelegate: AnyObject {
    func backNewRecipeToHome(viewController: UIViewController)
}

class NewRecipeViewController: UIViewController {
    private weak var delegate: NewRecipeViewControllerDelegate?
    
    func delegate(delegate: NewRecipeViewControllerDelegate) {
        self.delegate = delegate
    }
    
    private var screen: NewRecipeScreen?
    private let viewModel = NewRecipeViewModel()
    
    override func loadView() {
        screen = NewRecipeScreen()
        view = screen
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configProtocols()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        presentOnboarding()
    }
    
    private func configProtocols() {
        screen?.delegate(delegate: self)
        screen?.configPickerViewProtocols(delegate: self, dataSource: self)
    }
    
    private func playSucessAnimation() {
        screen?.sucessAnimationView.isHidden = false
        screen?.sucessAnimationView.play { [weak self] completed in
            if completed {
                self?.screen?.sucessAnimationView.isHidden = true
            }
        }
    }
    
    private func presentOnboarding() {
        if !viewModel.hasSeenOnboarding() {
            let onboarding = OnboardingView()
            let steps = [
                (UIImage(named: Image.Name.onboardingImage01), Localizable.NewRecipe.onboardingText01),
                (UIImage(named: Image.Name.onboardingImage02), Localizable.NewRecipe.onboardingText02),
                (UIImage(named: Image.Name.onboardingImage03), Localizable.NewRecipe.onboardingText03),
                (UIImage(named: Image.Name.onboardingImage04), Localizable.NewRecipe.onboardingText04),
            ]
            onboarding.presentOnboarding(view: view, steps: steps)
            viewModel.markOnboardingSeen()
        }
    }
}

extension NewRecipeViewController: NewRecipeScreenDelegate {
    func tappedBackButton() {
        delegate?.backNewRecipeToHome(viewController: self)
    }
    
    func tappedAddButton() {
        guard let remedy = screen?.remedyInputView.getText(),
              let time = screen?.timeInputView.getText(),
              let recurrence = screen?.recurrenceInputView.getText(),
              let takeNow = screen?.checkboxView.toogleCheckbox.getIsCheckedState() else { return }
        
        viewModel.addRecipe(remedy: remedy, time: time, recurrence: recurrence, takeNow: takeNow)
        
        playSucessAnimation()
    }
}

extension NewRecipeViewController: UIPickerViewDelegate {
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        screen?.recurrenceInputView.inputTextField.text = viewModel.titleForRow(index: row)
    }
}

extension NewRecipeViewController: UIPickerViewDataSource {
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return viewModel.numberOfComponents
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return viewModel.numberOfRowsInComponent
    }
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return viewModel.titleForRow(index: row)
    }
}
