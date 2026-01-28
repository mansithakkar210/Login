//
//  LogInWithImage.swift
//  Login
//
//  Created by Mansi Thakkar on 2026-01-27.
//

import UIKit

class LogInWithImageVC: UIViewController {

    var logoImage: UIImage?
    var logoImageView: UIImageView?
    var userNameTF: UITextField?
    var passwordTF: UITextField?
    var loginButton: UIButton?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        logoImage = UIImage(systemName: "popcorn.fill")
        logoImageView = UIImageView(image: logoImage)
        logoImageView?.translatesAutoresizingMaskIntoConstraints = false
        
        if let logoImageView = logoImageView{
            view.addSubview(logoImageView)
            
            NSLayoutConstraint.activate([logoImageView.centerXAnchor.constraint(equalTo: view.centerXAnchor), logoImageView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 60), logoImageView.heightAnchor.constraint(equalToConstant: 90), logoImageView.widthAnchor.constraint(equalToConstant: 90)]
            )
        }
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
