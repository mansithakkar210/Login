//
//  WelcomeVC.swift
//  Login
//
//  Created by Mansi Thakkar on 2026-01-27.
//

import UIKit

class WelcomeVC: UIViewController {
    
    var profileImage: UIImage?
    var profileImageView: UIImageView?
    var welcomeLabel : UILabel?
    var receivedUserInfo : UserInfo?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        profileImage = UIImage(systemName: "person.fill")
        profileImageView = UIImageView(image: profileImage)
        profileImageView?.translatesAutoresizingMaskIntoConstraints = false
        
        if let profileImageView = profileImageView{
            view.addSubview(profileImageView)
            NSLayoutConstraint.activate([profileImageView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 60), profileImageView.centerXAnchor.constraint(equalTo: view.centerXAnchor), profileImageView.heightAnchor.constraint(equalToConstant: 50), profileImageView.widthAnchor.constraint(equalToConstant: 50)])
        }
        
        welcomeLabel = UILabel()
        welcomeLabel?.text = "Welcome \(receivedUserInfo?.userName ?? "")"
        welcomeLabel?.textColor = .blue
        welcomeLabel?.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        welcomeLabel?.textAlignment = .center
        welcomeLabel?.translatesAutoresizingMaskIntoConstraints = false
        
        if let welcomeLabel = welcomeLabel, let profileImageView = profileImageView{
            view.addSubview(welcomeLabel)
            NSLayoutConstraint.activate([welcomeLabel.topAnchor.constraint(equalTo: profileImageView.topAnchor, constant: 60),welcomeLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),welcomeLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor), welcomeLabel.heightAnchor.constraint(equalToConstant: 30), welcomeLabel.widthAnchor.constraint(equalToConstant: 240)])
        }
        
        
        // Do any additional setup after loading the view.
    }
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
