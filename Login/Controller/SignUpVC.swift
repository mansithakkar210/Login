//
//  SignUpVC.swift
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
class SignUpVC: UIViewController {
    
    var signUpLabel: UILabel?
    var nameTF: UITextField?
    var emailTF: UITextField?
    var userNameTF: UITextField?
    var passwordTF: UITextField?
    var signUpButton: UIButton?
    var facebookButton: UIButton?
    var googleButton: UIButton?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        //create signup label
        signUpLabel = UILabel()
        signUpLabel?.text = "Sign Up"
        signUpLabel?.textColor = UIColor.black
        signUpLabel?.font = UIFont.systemFont(ofSize: 30, weight: .bold)
        signUpLabel?.translatesAutoresizingMaskIntoConstraints = false
        
        //add to subview
        if let signUpL = signUpLabel{
            view.addSubview(signUpL)
            
            NSLayoutConstraint.activate([signUpL.centerXAnchor.constraint(equalTo: view.centerXAnchor), signUpL.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 60)]
            )
        }
        
        //Create Facebook Button
        facebookButton = UIButton(type: .system)
        facebookButton?.setTitle("Facebook", for: .normal)
        facebookButton?.backgroundColor = .systemBlue
        facebookButton?.setTitleColor(.white, for: .normal)
        facebookButton?.translatesAutoresizingMaskIntoConstraints = false
        
        if let facebookButton = facebookButton{
            view.addSubview(facebookButton)
            NSLayoutConstraint.activate([facebookButton.topAnchor.constraint(equalTo: signUpLabel!.bottomAnchor, constant: 30),
                                         facebookButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
                                         facebookButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
                                         facebookButton.heightAnchor.constraint(equalToConstant: 30)
            ])
        }
        
        //Create Google Button
        googleButton = UIButton(type: .system)
        googleButton?.setTitle("Google", for: .normal)
        googleButton?.backgroundColor = .systemBlue
        googleButton?.setTitleColor(.white, for: .normal)
        googleButton?.translatesAutoresizingMaskIntoConstraints = false
        
        if let googleButton = googleButton{
            view.addSubview(googleButton)
            NSLayoutConstraint.activate([googleButton.topAnchor.constraint(equalTo: facebookButton!.bottomAnchor, constant: 30),
                                         googleButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
                                         googleButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
                                         googleButton.heightAnchor.constraint(equalToConstant: 30)
            ])
        }
        
        //Create Name textfield
        nameTF = UITextField()
        nameTF?.placeholder = "Enter Full Name"
        nameTF?.borderStyle = .line
        nameTF?.translatesAutoresizingMaskIntoConstraints = false
        
        //add to subview
        if let nameTF = nameTF{
            view.addSubview(nameTF)
            
            NSLayoutConstraint.activate([nameTF.topAnchor.constraint(equalTo: googleButton!.bottomAnchor, constant: 30),
                                         nameTF.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
                                         nameTF.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
                                         nameTF.heightAnchor.constraint(equalToConstant: 30)]
            )
        }
        
        //Create Email textfield
        emailTF = UITextField()
        emailTF?.placeholder = "Enter Email"
        emailTF?.borderStyle = .line
        emailTF?.translatesAutoresizingMaskIntoConstraints = false
        
        //add to subview
        if let emailTF = emailTF{
            view.addSubview(emailTF)
            
            NSLayoutConstraint.activate([emailTF.topAnchor.constraint(equalTo: nameTF!.bottomAnchor, constant: 25),
                                         emailTF.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
                                         emailTF.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
                                         emailTF.heightAnchor.constraint(equalToConstant: 30)]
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
            
            NSLayoutConstraint.activate([userNameTF.topAnchor.constraint(equalTo: emailTF!.bottomAnchor, constant: 25),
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
            NSLayoutConstraint.activate([passwordTF.topAnchor.constraint(equalTo: userNameTF!.bottomAnchor, constant: 25),
                                         passwordTF.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
                                         passwordTF.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
                                         passwordTF.heightAnchor.constraint(equalToConstant: 30)
            ])
            
            
        }
        
        //Create SignUp Button
        signUpButton = UIButton(type: .system)
        signUpButton?.setTitle("Sign Up", for: .normal)
        signUpButton?.backgroundColor = .systemBlue
        signUpButton?.setTitleColor(.white, for: .normal)
        signUpButton?.translatesAutoresizingMaskIntoConstraints = false
        
        if let signUpButton = signUpButton{
            view.addSubview(signUpButton)
            NSLayoutConstraint.activate([signUpButton.topAnchor.constraint(equalTo: passwordTF!.bottomAnchor, constant: 30),
                                         signUpButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
                                         signUpButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
                                         signUpButton.heightAnchor.constraint(equalToConstant: 30)
            ])
        }
        
        signUpButton?.addAction(UIAction { [weak self] _ in
            self?.navigationToNextScreen()
        }, for: .touchUpInside)
    }
}
//MARK: Navigation methods

extension SignUpVC{
    func navigationToNextScreen(){
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let objNextVC = storyboard.instantiateViewController(withIdentifier: "LogInVC") as? LogInVC
        if let signInVC = objNextVC {
            self.navigationController?.pushViewController(signInVC, animated: true)
        }
    }
}

//extension SignUpVC{
//    func signUpButton;?.addAction(#selector buttonTapped(), for: .touchUpInside)
//    
//    @objc func buttonTapped(){
//        
//    }
//}


