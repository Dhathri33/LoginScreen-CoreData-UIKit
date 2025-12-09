//
//  WelcomeViewCOntroller.swift
//  LoginScreen-CoreData-UIKit
//
//  Created by Dhathri Bathini on 12/9/25.
//

import UIKit
import CoreData

class WelcomeViewController: UIViewController {

    private let context: NSManagedObjectContext
    private let user: User

    private let greetingLabel = UILabel()
    private let logoutButton = UIButton(type: .system)

    init(context: NSManagedObjectContext, user: User) {
        self.context = context
        self.user = user
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        title = "Welcome"
        setupUI()
    }

    private func setupUI() {
        greetingLabel.text = "Hi \(user.name ?? "")"
        greetingLabel.font = UIFont.systemFont(ofSize: 28, weight: .semibold)
        greetingLabel.textAlignment = .center
        greetingLabel.translatesAutoresizingMaskIntoConstraints = false

        logoutButton.setTitle("Log Out", for: .normal)
        logoutButton.addTarget(self, action: #selector(handleLogout), for: .touchUpInside)
        logoutButton.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(greetingLabel)
        view.addSubview(logoutButton)

        NSLayoutConstraint.activate([
            greetingLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            greetingLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor),

            logoutButton.topAnchor.constraint(equalTo: greetingLabel.bottomAnchor, constant: 24),
            logoutButton.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
    }

    @objc private func handleLogout() {
        context.delete(user)
        do {
            try context.save()
        } catch {
            print("Failed to delete user: \(error)")
        }

        // Back to Login (replace nav stack)
        let loginVC = LoginViewController(context: context)
        navigationController?.setViewControllers([loginVC], animated: true)
    }
}
