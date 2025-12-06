//
//  MainViewController.swift
//  Weather
//
//  Created by Kholmurodov Sarvarbek   on 28/09/25.
//

import UIKit
import CoreLocation

class MainViewController: UIViewController  {
    
    private let mainView = MainView()
    private let viewModel = WeatherViewModel()
    private var hourlyDate : [Hourly] = []
   
    override func loadView() {
        view = mainView
    }
    
    override func viewDidLoad() {
        
          super.viewDidLoad()
        
        mainView.addSubview(collectionview)
      
        fetchWeather()
        setupCollectionView()
        collectionview.delegate = self
        collectionview.dataSource = self
        mainView.searchBar.delegate = self
        setGradientColor()
      }
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
   
        collectionview.backgroundView?.frame = collectionview.bounds
        collectionview.backgroundView?.layer.sublayers?.first?.frame = collectionview.bounds
    }
    
    
    func setGradientColor (){
        
        let gradientForCollection = CAGradientLayer()
        gradientForCollection.colors = [
            ColorManager.CgColor1.cgColor,
            ColorManager.CgColor2.cgColor,
            ColorManager.CgColor3.cgColor
        ]
        gradientForCollection.startPoint = CGPoint(x : 0, y:  0)
        gradientForCollection.endPoint = CGPoint(x: 1, y: 1)
        gradientForCollection.frame = collectionview.bounds
        
        let gradientView = UIView(frame: collectionview.bounds)
            gradientView.layer.addSublayer(gradientForCollection)
            
            collectionview.backgroundView = gradientView
    }
  

    private func fetchWeather(){
        LocationManager.shared.requestUserLocation { [weak self] coordinate in
            self?.viewModel.getWeather(lat: coordinate.latitude, lon: coordinate.longitude) { success in
                if success {
                    self?.updateUI()
                }
            }
            
            self?.viewModel.fetchHourlyWeather(lat: coordinate.latitude, lon: coordinate.longitude) { success in
                if success {
                    self?.collectionview.reloadData()
                }
            }
        }
    }
    private let collectionview : UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.itemSize = CGSize(width: 100, height: 150)
      

        
        let collectionview = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionview.register(HourlyViewCell.self, forCellWithReuseIdentifier: HourlyViewCell.identifier)
        collectionview.layer.cornerRadius = 30
       
            return collectionview
    }()
 
    
    
    private func setupCollectionView() {
        collectionview.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            collectionview.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionview.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            collectionview.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            collectionview.heightAnchor.constraint(equalToConstant: 200)
        ])
    }

    
    private func updateUI(){
        mainView.city.text = viewModel.cityName
        mainView.temperatureLabel.text = viewModel.temperature
        mainView.descLabel.text = viewModel.weatherDescription
        mainView.country.text = viewModel.countryName
        mainView.tempMax.text = viewModel.tempMax
        mainView.tempMin.text = viewModel.tempMin
        mainView.currentWetherIcon.setWetherIcon(viewModel.icon)
        mainView.pressure.text = viewModel.pressure
        mainView.humidity.text = viewModel.humidity
       
        
    }
    

}

extension MainViewController : UICollectionViewDelegate, UICollectionViewDataSource{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return viewModel.hourlyData.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: HourlyViewCell.identifier,for: indexPath) as? HourlyViewCell else { return UICollectionViewCell()}
        let hour = viewModel.hourlyData[indexPath.item]
        cell.configure(with: hour)
        return cell
    }

}

extension MainViewController: UISearchBarDelegate {
    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        guard let city = searchBar.text, !city.isEmpty else {
            return
        }

        viewModel.getWeather(for: city) { [weak self] success in
            if success {
                self?.updateUI()
                self?.collectionview.reloadData()
            } else {
                let alert = UIAlertController(title: "Error", message: "Could not find weather for this city.", preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: "OK", style: .default))
                self?.present(alert, animated: true)
            }
        }

        searchBar.resignFirstResponder()
    }
}
