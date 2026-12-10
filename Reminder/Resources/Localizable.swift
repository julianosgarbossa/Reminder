//
//  Localizable.swift
//  Reminder
//
//  Created by Juliano Sgarbossa on 07/12/26.
//

import Foundation

enum Localizable {
    enum LoginBottomSheet {
        static let title = String(localized: "loginBottomSheet.title")
        static let emailTitle = String(localized: "loginBottomSheet.email.title")
        static let emailPlaceholder = String(localized: "loginBottomSheet.email.placeholder")
        static let passwordTitle = String(localized: "loginBottomSheet.password.title")
        static let passwordPlaceholder = String(localized: "loginBottomSheet.password.placeholder")
        static let loginButtonTitle = String(localized: "loginBottomSheet.loginButton.title")
        static let registerLabel = String(localized: "Localizable.LoginBottomSheet.registerLabel")
        static let registerButtonTitle = String(localized: "Localizable.LoginBottomSheet.registerButtonTitle")
    }
    
    enum LoginBottomSheetAlertSuccess {
        static let title = String(localized: "loginBottomSheet.alert.title")
        static let message = String(localized: "loginBottomSheet.alert.message")
        static let actionYes = String(localized: "loginBottomSheet.alert.action.yes")
        static let actionNo = String(localized: "loginBottomSheet.alert.action.no")
    }
    
    enum LoginBottomSheetFaceIdAlert {
        static let title = String(localized: "loginBottomSheet.alert.faceId.title")
        static let message = String(localized: "loginBottomSheet.alert.faceId.message")
        static let yesAction = String(localized: "loginBottomSheet.alert.faceId.action.yes")
        static let noAction = String(localized: "loginBottomSheet.alert.faceId.action.no")
    }
    
    enum LoginBottomSheetAlertError {
        static let title = String(localized: "loginBottomSheet.alert.error.title")
        static let actionRetry = String(localized: "loginBottomSheet.alert.error.action.retry")
    }
    
    enum Register {
        static let title = String(localized: "register.title")
        static let description = String(localized: "register.description")
        static let emailTitle = String(localized: "register.email.title")
        static let emailPlaceholder = String(localized: "register.email.placeholder")
        static let passwordTitle = String(localized: "register.password.title")
        static let passwordPlaceholder = String(localized: "register.password.placeholder")
        static let registerButtonTitle = String(localized: "register.registerButton.title")
    }
    
    enum RegisterAlertSuccess {
        static let title = String(localized: "register.alert.success.title")
        static let message = String(localized: "register.alert.success.message")
        static let ok = String(localized: "register.alert.success.action.ok")
    }
    
    enum RegisterAlertError {
        static let title = String(localized: "register.alert.error.title")
        static let actionRetry = String(localized: "register.alert.error.action.retry")
    }
    
    enum Home {
        static let welcome = String(localized: "home.welcome.title")
        static let namePlaceholder = String(localized: "home.name.placeholder")
        static let feedbackButtonTitle = String(localized: "home.feedbackButton.title")
        static let buttonRecipeTitle = String(localized: "home.buttonRecipe.title")
        static let buttonRecipeDescription = String(localized: "home.buttonRecipe.description")
        static let buttonNewRecipeTitle = String(localized: "home.buttonNewRecipe.title")
        static let buttonNewRecipeDescription = String(localized: "home.buttonNewRecipe.description")
    }
    
    enum MyRecipes {
        static let title = String(localized: "myRecipes.title")
        static let description = String(localized: "myRecipes.description")
    }
    
    enum NewRecipe {
        static let title = String(localized: "newRecipe.title")
        static let description = String(localized: "newRecipe.description")
        static let remedyTitle = String(localized: "newRecipe.remedy.title")
        static let remedyPlaceholder = String(localized: "newRecipe.remedy.placeholder")
        static let timeTitle = String(localized: "newRecipe.time.title")
        static let timePlaceholder = String(localized: "newRecipe.time.placeholder")
        static let recurrenceTitle = String(localized: "newRecipe.recurrence.title")
        static let recurrencePlaceholder = String(localized: "newRecipe.recurrence.placeholder")
        static let checkboxTitle = String(localized: "newRecipe.checkbox.title")
        static let addButtonTitle = String(localized: "newRecipe.addButton.title")
        static let timeDoneButtonTitle = String(localized: "newRecipe.time.done")
        static let onboardingText01 = String(localized: "newRecipe.onboarding.text01")
        static let onboardingText02 = String(localized: "newRecipe.onboarding.text02")
        static let onboardingText03 = String(localized: "newRecipe.onboarding.text03")
        static let onboardingText04 = String(localized: "newRecipe.onboarding.text04")
    }
}
