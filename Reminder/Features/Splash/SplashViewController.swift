//
//  SplashViewController.swift
//  Reminder
//
//  Created by Juliano Sgarbossa on 07/12/26.
//

import UIKit

class SplashViewController: UIViewController {
    
    private var screen: SplashScreen?
    
    override func loadView() {
        screen = SplashScreen()
        view = screen
    }

    override func viewDidLoad() {
        super.viewDidLoad()
    }
}
