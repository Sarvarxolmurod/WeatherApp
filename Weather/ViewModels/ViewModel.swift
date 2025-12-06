//
//  ViewModel.swift
//  Weather
//
//  Created by Kholmurodov Sarvarbek    on 30/09/25.
//

import Foundation
import UIKit

class WeatherViewModel {
    
    var cityName: String = ""
    var temperature: String = ""
    var weatherDescription: String = ""
    var countryName : String = ""
    var tempMin :  String = " "
    var tempMax : String = " "
    var icon : String = " "
    var timing : String = " "
    var daytime : String = " "
    var pressure : String = " "
    var humidity : String = " "
    
    
    private(set) var hourlyData: [Hourly] = []
   
    
    func getWeather(lat: Double, lon: Double, completion: @escaping (Bool) -> Void) {
        NetworkManager.shared.fetchWeather(lat: lat, lon: lon) { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success(let weather):
                    self?.cityName = weather.name
                    self?.temperature = "\(Int(weather.main.temp))°"
                    self?.weatherDescription = weather.weather.first?.description.capitalized ?? " "
                    self?.countryName = weather.sys.country
                    self?.tempMax = "Max: \(Int(weather.main.temp_max))°C"
                    self?.tempMin = "Min: \(Int(weather.main.temp_min))°C"
                    self?.icon = weather.weather.first?.icon ?? "01d"
                    self?.pressure = "Pressure\n\(weather.main.pressure) hPa"
                    self?.humidity = "Humidity\n\(weather.main.humidity) %"
                   
                   
                    completion(true)
                case .failure(let error):
                    print("Weather error: \(error.localizedDescription)")
                    completion(false)
                }
            }
        }
    }
    
    func getWeather(for city: String, completion: @escaping (Bool) -> Void) {
        NetworkManager.shared.fetchWeather(for: city) { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success(let weather):
                    self?.cityName = weather.name
                    self?.temperature = "\(Int(weather.main.temp))°"
                    self?.weatherDescription = weather.weather.first?.description.capitalized ?? " "
                    self?.countryName = weather.sys.country
                    self?.tempMax = "Max: \(Int(weather.main.temp_max))°C"
                    self?.tempMin = "Min: \(Int(weather.main.temp_min))°C"
                    self?.icon = weather.weather.first?.icon ?? "01d"
                    self?.pressure = "Pressure\n\(weather.main.pressure) hPa"
                    self?.humidity = "Humidity\n\(weather.main.humidity) %"

                    self?.fetchHourlyWeather(lat: weather.coord.lat, lon: weather.coord.lon, completion: completion)
                case .failure(let error):
                    print("Weather error: \(error.localizedDescription)")
                    completion(false)
                }
            }
        }
    }

    func fetchHourlyWeather(lat: Double, lon: Double, completion: @escaping (Bool) -> Void) {
        NetworkManager.shared.fetchHourly(lat: lat, lon: lon) { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success(let hourlyArray):                  
                    self?.hourlyData = Array(hourlyArray.prefix(3))
                    
                    let formatter = DateFormatter()
                    formatter.dateFormat = "HH : mm"
                    
                    self?.timing = formatter.string(from: Date())
                    completion(true)
              
                case .failure(let error):
                    print("Hourly error: \(error.localizedDescription)")
                    completion(false)
                }
            }
        }
    }
}


extension UIImageView{
    func setWetherIcon(_ iconCode : String){
        let urlString = "https://openweathermap.org/img/wn/\(iconCode)@4x.png"
        guard let url = URL(string: urlString) else {return}
        
        let task = URLSession.shared.dataTask(with: url) { data, _ , error in
            if let data = data , let image = UIImage(data: data){
                
                DispatchQueue.main.async {
                    self.image = image
                    self.contentMode = .scaleAspectFit
                    self.backgroundColor = .clear
                }
            }
        }
        task.resume()
        
        
        
    }
}
