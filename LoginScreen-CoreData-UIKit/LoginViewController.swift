//
//  LoginViewController.swift
//  LoginScreen-CoreData-UIKit
//
//  Created by Dhathri Bathini on 12/9/25.
//

import UIKit
import CoreData

class LoginViewController: UIViewController {

    private let context: NSManagedObjectContext

    private let usernameField = UITextField()
    private let passwordField = UITextField()
    private let loginButton = UIButton(type: .system)

    init(context: NSManagedObjectContext) {
        self.context = context
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        title = "Login"
        setupUI()
    }

    private func setupUI() {
        usernameField.placeholder = "Username"
        usernameField.borderStyle = .roundedRect
        usernameField.autocapitalizationType = .none

        passwordField.placeholder = "Password"
        passwordField.borderStyle = .roundedRect
        passwordField.isSecureTextEntry = true

        loginButton.setTitle("Login", for: .normal)
        loginButton.addTarget(self, action: #selector(handleLogin), for: .touchUpInside)

        let stack = UIStackView(arrangedSubviews: [usernameField, passwordField, loginButton])
        stack.axis = .vertical
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),
            usernameField.heightAnchor.constraint(equalToConstant: 44),
            passwordField.heightAnchor.constraint(equalToConstant: 44),
        ])
    }

    @objc private func handleLogin() {
        guard let username = usernameField.text, !username.isEmpty else { return }

        let user = User(context: context)
        user.name = username

        do {
            try context.save()
        } catch {
            print("Failed to save user: \(error)")
            return
        }

        // Replace stack with Welcome screen so user can't go back to login
        let welcomeVC = WelcomeViewController(context: context, user: user)
        navigationController?.setViewControllers([welcomeVC], animated: true)
    }
}
