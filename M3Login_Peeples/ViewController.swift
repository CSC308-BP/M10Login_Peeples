//
//  ViewController.swift
//  M3Login_Peeples
//
//  Created by Brayden Peeples on 2/3/26.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var idTextField: UITextField!
    @IBOutlet weak var passwordTextField: UITextField!
    
    @IBOutlet weak var loginButton: UIButton!
    @IBAction func loginButton(_ sender: Any) {
        let id = idTextField.text!
        let pw = passwordTextField.text!
        // id: bpeeples
        // pw: Pa$$w0rd
        
        //if id == "bpeeples" && pw == "Pa$$w0rd" {
        //    resultLabel.text = "Login Success!"
        //    print("login success")
        //}
        //else {
        //    resultLabel.text = "Login Failed!"
        //    print("login failed")
        //if id.isEmpty || pw.isEmpty {
        //    resultLabel.text = "Please input ID and Password!"
        //    return // early exit
        //}
        // guard condition else{return}
        guard id.isEmpty || pw.isEmpty else {
            resultLabel.text = "Please input ID and Password!"
            return
        }
        resultLabel.text = (id == "bpeeples" && pw == "Pa$$w0rd") ? "Login Success!" : "Login Failed!"
    
    }
    @IBOutlet weak var resultLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }


}

extension ViewController: UITextFieldDelegate {
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        var finalId = idTextField.text ?? ""
        var finalPassword = passwordTextField.text ?? ""
        
        if textField == idTextField {
            guard let range = Range(range, in: finalId) else {
                return true
            }
            finalId = finalId.replacingCharacters(in: range, with: string)
        }
        else if textField == passwordTextField {
            guard let range = Range(range, in: finalPassword) else {
                return true
            }
            finalPassword = finalPassword.replacingCharacters(in: range, with: string)
        }
        guard let text = textField.text, let range = Range(range, in: text) else {
            return true
        }
        let finalText = text.replacingCharacters(in: range, with: string)
        print(finalText)
        return true
    }
    
    func textFieldShouldEndEditing(_ textField: UITextField) -> Bool {
        if textField == idTextField {
            let cnt = textField.text?.count ?? 0
            let isValidId = (6 ... 12).contains(cnt)
            textField.layer.borderWidth = isValidId ? 0 : 1
            textField.layer.borderColor = isValidId ? nil : UIColor.red.cgColor
            textField.layer.cornerRadius = isValidId ? 0 : 8
            textField.tintColor = isValidId ? view.tintColor : .red
            return isValidId
        }
        return true
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        switch textField {
        case idTextField:
            passwordTextField.becomeFirstResponder()
        case passwordTextField:
            loginButton(self)
        default:
            break
        }
        
        print(#function, textField)
        return false
    }
}
