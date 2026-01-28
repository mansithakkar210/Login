//
//  ViewController.swift
//  Login
//
//  Created by Mansi Thakkar on 2026-01-27.
//

import UIKit
//
//  LogInVC.swift
//  Registration
//
//  Created by Mansi Thakkar on 2026-01-27.
//
class LogInVC: UIViewController{
    var welcomeMessageLabel: UILabel?
    var userNameTF: UITextField?
    var passwordTF: UITextField?
    var loginButton: UIButton?
    
    var userInfo: UserInfo?
    
    //MARK: View Life Cycle Method
    
    override func viewDidLoad() {
        super.viewDidLoad()
        //create welcome label
        welcomeMessageLabel = UILabel()
        welcomeMessageLabel?.text = "Welcome to Login Screen"
        welcomeMessageLabel?.textColor = UIColor.black
        welcomeMessageLabel?.font = UIFont.systemFont(ofSize: 30, weight: .bold)
        welcomeMessageLabel?.translatesAutoresizingMaskIntoConstraints = false
        
        //add to subview
        if let welcomeMessageL = welcomeMessageLabel{
            view.addSubview(welcomeMessageL)
            
            NSLayoutConstraint.activate([welcomeMessageL.centerXAnchor.constraint(equalTo: view.centerXAnchor), welcomeMessageL.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 60),welcomeMessageL.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),welcomeMessageL.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16)]
            )
        }
        
        //Create Username textfield
        userNameTF = UITextField()
        userNameTF?.placeholder = "Enter Username"
        userNameTF?.borderStyle = .line
        userNameTF?.translatesAutoresizingMaskIntoConstraints = false
        
        //add to subview
        if let userNameTF = userNameTF{
            view.addSubview(userNameTF)
            
            NSLayoutConstraint.activate([userNameTF.topAnchor.constraint(equalTo: welcomeMessageLabel!.bottomAnchor, constant: 30),
                                         userNameTF.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
                                         userNameTF.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
                                         userNameTF.heightAnchor.constraint(equalToConstant: 30)]
            )
        }
                
        //Create Password textfield
        passwordTF = UITextField()
        passwordTF?.placeholder = "Enter Password"
        passwordTF?.borderStyle = .line
        passwordTF?.translatesAutoresizingMaskIntoConstraints = false
        
        //add to subview
        if let passwordTF = passwordTF{
            view.addSubview(passwordTF)
            NSLayoutConstraint.activate([passwordTF.topAnchor.constraint(equalTo: userNameTF!.bottomAnchor, constant: 15),
                                         passwordTF.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
                                         passwordTF.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
                                         passwordTF.heightAnchor.constraint(equalToConstant: 30)
            ])
            
            
        }
        
        //Create Login Button
        loginButton = UIButton(type: .system)
        loginButton?.setTitle("Login", for: .normal)
        loginButton?.backgroundColor = .systemBlue
        loginButton?.setTitleColor(.white, for: .normal)
        loginButton?.translatesAutoresizingMaskIntoConstraints = false
        
        //add to subview
        if let loginButton = loginButton{
            view.addSubview(loginButton)
            NSLayoutConstraint.activate([loginButton.topAnchor.constraint(equalTo: passwordTF!.bottomAnchor, constant: 30),
                                         loginButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
                                         loginButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
                                         loginButton.heightAnchor.constraint(equalToConstant: 30)
            ]
            )
        }
        
        //Add action to login button
        loginButton?.addAction(UIAction{[weak self] _ in self?.navigateToNextScreen()}, for: .touchUpInside)
    }
}

//MARK: UserService Methods

extension LogInVC{
    func callLogInServiceMethod()-> UserInfo{
        let receivedResponse = UserInfo(userName: userNameTF?.text ?? "", passWord:passwordTF?.text ?? "")
                return receivedResponse
            }
}

// MARK: Navigation Methods

extension LogInVC{
    func navigateToNextScreen(){
        userInfo = callLogInServiceMethod()
        var storyboard = UIStoryboard(name: "Main", bundle: nil)
        var objwelcomevc = storyboard.instantiateViewController(withIdentifier: "WelcomeVC") as? WelcomeVC
        objwelcomevc?.receivedUserInfo = userInfo
        if let welcomevc = objwelcomevc{
            self.navigationController?.pushViewController(welcomevc, animated: true)
        }
    }
}

