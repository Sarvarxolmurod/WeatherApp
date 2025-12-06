//
//  MainView.swift
//  Weather
//
//  Created by Kholmurodov Sarvarbek     on 29/09/25.
//

import UIKit

  class MainView: UIView {

       let city = UILabel()
       let temperatureLabel = UILabel()
       let descLabel = UILabel()
       let country = UILabel()
       let tempMax = UILabel()
       let tempMin = UILabel()
       let MainImage  = UIImageView()
       let currentWetherIcon = UIImageView()
       let pressure = UILabel()
       let humidity = UILabel()
       let searchBar = UISearchBar()
     
      private let ColorTop = CAGradientLayer()
            
     override  func layoutSubviews() {
         super.layoutSubviews()
         ColorTop.frame = bounds
         currentWetherIcon.frame.size = CGSize(width: 300, height: 300)
         
     }
             
     override init(frame: CGRect) {
         super.init(frame: frame)
         setupUI()
         styleUI()
         addConstraint()
     }
      
     required init?(coder: NSCoder) {
         fatalError()
     }
     
      private func setupUI(){
 
          // Background Gradient Color
        ColorTop.colors = [
                ColorManager.CgColor1.cgColor,
                ColorManager.CgColor2.cgColor,
                ColorManager.CgColor3.cgColor,
        ]
        ColorTop.startPoint = CGPoint(x: 0, y: 0)
        ColorTop.endPoint = CGPoint(x: 1, y: 1)
        layer.insertSublayer(ColorTop, at: 0)
          
          [country, temperatureLabel, descLabel, city, tempMax, tempMin, currentWetherIcon, pressure, humidity, searchBar].forEach { $0 .translatesAutoresizingMaskIntoConstraints = false
              addSubview($0)
          }
         
      }
      
      
      private func styleUI(){
          
          city.font = UIFont.systemFont(ofSize: 35, weight: .light)
          city.textColor = .white
          temperatureLabel.font = UIFont.systemFont(ofSize: 90, weight: .bold, width: .standard)
          temperatureLabel.textColor = .white
          descLabel.font = UIFont.systemFont(ofSize: 24, weight: .semibold)
          descLabel.textColor = .white
          country.font = UIFont.systemFont(ofSize: 40, weight: .bold, width: .standard)
          country.textColor = .white
          tempMax.font = UIFont.systemFont(ofSize: 24, weight: .light, width: .standard)
          tempMax.textColor = .white
          tempMin.font = UIFont.systemFont(ofSize: 24, weight: .light, width: .standard)
          tempMin.textColor = .white
          currentWetherIcon.contentMode = .scaleAspectFit
          pressure.font = UIFont.systemFont(ofSize: 25, weight: .light)
          pressure.textColor = .white
          pressure.numberOfLines = 2
          pressure.textAlignment = .center
          humidity.font = UIFont.systemFont(ofSize: 25, weight: .light)
          humidity.textColor = .white
          humidity.numberOfLines = 2
          humidity.textAlignment = .center
          
          searchBar.searchBarStyle = .minimal
          searchBar.barTintColor = .white
          searchBar.placeholder = "Search for a city"

          if let textField = searchBar.value(forKey: "searchField") as? UITextField {
              textField.textColor = .white
          }
        
      }
     
     private  func addConstraint() {
         NSLayoutConstraint.activate([

            searchBar.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor),
            searchBar.leadingAnchor.constraint(equalTo: leadingAnchor),
            searchBar.trailingAnchor.constraint(equalTo: trailingAnchor),

            city.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            city.topAnchor.constraint(equalTo: searchBar.bottomAnchor, constant: 20),
            
            country.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            country.centerYAnchor.constraint(equalTo: city.centerYAnchor),
            
            temperatureLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            temperatureLabel.topAnchor.constraint(equalTo: city.bottomAnchor, constant: 10),
            
            tempMax.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 30),
            tempMax.topAnchor.constraint(equalTo: temperatureLabel.bottomAnchor,constant: 5),
             
            tempMin.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -30),
            tempMin.topAnchor.constraint(equalTo: temperatureLabel.bottomAnchor, constant: 5),
            
            descLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            descLabel.topAnchor.constraint(equalTo: tempMax.bottomAnchor, constant: 20),
            
            currentWetherIcon.topAnchor.constraint(equalTo: descLabel.bottomAnchor, constant: -60),
            currentWetherIcon.centerXAnchor.constraint(equalTo: centerXAnchor),
            currentWetherIcon.heightAnchor.constraint(equalToConstant: 300),
            currentWetherIcon.widthAnchor.constraint(equalToConstant: 300),
            
         
            pressure.topAnchor.constraint(equalTo: currentWetherIcon.bottomAnchor, constant: -40),
            pressure.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            
            humidity.topAnchor.constraint(equalTo: currentWetherIcon.bottomAnchor, constant: -40),
            humidity.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20)
  
         ])
     }

}
