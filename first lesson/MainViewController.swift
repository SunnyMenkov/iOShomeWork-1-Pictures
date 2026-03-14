//
//  ViewController.swift
//  first lesson
//
//  Created by меньков александр on 14.03.2026.
//

import UIKit

class MainViewController: UIViewController {
    
    let images: [String] = ["animal1","animal2","animal3"]
    var index: Int = 0;
    

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        view.backgroundColor = .lightGray
        let label = UILabel()
        label.text = "my farm <3"
        label.textColor = .black
//        label.backgroundColor = .white
        label.font = .italicSystemFont(ofSize: 32)
        label.textAlignment = .center
        
        label.translatesAutoresizingMaskIntoConstraints = false
        
        // либо через фрейм
//        label.frame = CGRect(x:20,y:50,width:200,height:100)
//        label.center = view.center
        
        let leftButton = createButton(title: "Prev", color: .black, action: #selector(leftButtonTapped))
        let rightButton = createButton(title: "Next", color: .black, action: #selector(rightButtonTapped))
       
        view.addSubview(label)
        view.addSubview(imageView)
     
        NSLayoutConstraint.activate([
//            button.centerXAnchor.constraint(equalTo: view.centerXAnchor),       button.centerYAnchor.constraint(equalTo: view.centerYAnchor),
//            button.widthAnchor.constraint(equalToConstant: 200),
//            button.heightAnchor.constraint(equalToConstant: 150)
            
            // картинка
            imageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
                imageView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
                imageView.widthAnchor.constraint(equalToConstant: 200),
                imageView.heightAnchor.constraint(equalToConstant: 200),
            label.widthAnchor.constraint(equalToConstant: 200),
            
            // надпись
            label.topAnchor.constraint(equalTo: view.topAnchor, constant: 100),
            label.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            label.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            // кнопки
            leftButton.bottomAnchor.constraint(equalTo: view.bottomAnchor,constant:-200),
            leftButton.leadingAnchor.constraint(equalTo: view.leadingAnchor,constant: 50),

            rightButton.bottomAnchor.constraint(equalTo: view.bottomAnchor,constant:-200),
            rightButton.trailingAnchor.constraint(equalTo: view.trailingAnchor,constant: -50),
            
        ])
        


    }
    private func createButton(title: String, color: UIColor, action: Selector) -> UIButton{
        let button = UIButton(type: .system)
        
        button.setTitle(title, for: .normal)
        button.setTitleColor(color, for: .normal)
        button.layer.cornerRadius = 10
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: action, for: .touchUpInside)
        view.addSubview(button)
        return button
    }
    
    
    private lazy var imageView: UIImageView = {
        let imageView =  UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.image = UIImage(named: images[0])
        imageView.clipsToBounds = true
        imageView.translatesAutoresizingMaskIntoConstraints = false
//        imageView.backgroundColor = .red для отладки
 
        return imageView
    }()
    @objc private func rightButtonTapped() {
        if index<images.count-1{
            index+=1
        }
        let imageName = images[index]
        imageView.image = UIImage(named: imageName)
        print(index)
            
    }
    @objc private func leftButtonTapped() {
        if index>0{
            index-=1
        }
        let imageName = images[index]
        imageView.image = UIImage(named: imageName)
        print(index)
        
    }


}

