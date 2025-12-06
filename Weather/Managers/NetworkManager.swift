//
//  NetworkManager.swift
//  Weather
//
//  Created by Kholmurodov Sarvar   on 30/09/25.
//

import Foundation
import UIKit 
class NetworkManager {
    
    static let shared = NetworkManager()
    
    private let apikey = "392394979c6a09e310ff0d08a287b16d"
    private let url = "https://api.openweathermap.org/data/2.5/weather"
    
    
    
    private init() {}
    
    func fetchWeather(lat: Double, lon: Double, completion: @escaping (Result<WeatherResponse, Error>) -> Void) {
        
        guard var urlComponents = URLComponents(string: url) else { return }
        
        urlComponents.queryItems = [
            URLQueryItem(name: "lat", value: "\(lat)"),
            URLQueryItem(name: "lon", value: "\(lon)"),
            URLQueryItem(name: "appid", value: apikey),
            URLQueryItem(name: "units", value: "metric")
        ]
        
        guard let url = urlComponents.url else { return }
     
        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let data = data else {
                completion(.failure(NSError(domain: "Error", code: -10001, userInfo: nil)))
                return
            }
            
            do {
                let weatherData = try JSONDecoder().decode(WeatherResponse.self, from: data)
                completion(.success(weatherData))
            } catch {
                completion(.failure(error))
            }
        }
        
        task.resume()
    }
    
    func fetchWeather(for city: String, completion: @escaping (Result<WeatherResponse, Error>) -> Void) {
        guard var urlComponents = URLComponents(string: url) else { return }

        urlComponents.queryItems = [
            URLQueryItem(name: "q", value: city),
            URLQueryItem(name: "appid", value: apikey),
            URLQueryItem(name: "units", value: "metric")
        ]

        guard let url = urlComponents.url else { return }

        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }

            guard let data = data else {
                completion(.failure(NSError(domain: "Error", code: -10001, userInfo: nil)))
                return
            }

            do {
                let weatherData = try JSONDecoder().decode(WeatherResponse.self, from: data)
                completion(.success(weatherData))
            } catch {
                completion(.failure(error))
            }
        }

        task.resume()
    }
    
    func fetchHourly(lat: Double, lon: Double, completion: @escaping (Result<[Hourly], Error>) -> Void) {
        let urlString = "https://api.openweathermap.org/data/2.5/forecast?lat=\(lat)&lon=\(lon)&appid=\(apikey)&units=metric"
        guard let url = URL(string: urlString) else {
            completion(.failure(NSError(domain: "URL", code: -1, userInfo: nil)))
            return
        }

    let task = URLSession.shared.dataTask(with: url) { data, _, error in
            if let error = error {
                completion(.failure(error)); return
            }
            guard let data = data else {
                completion(.failure(NSError(domain: "Data", code: -1, userInfo: nil))); return
            }
            do {
                let forecast = try JSONDecoder().decode(ForecastResponse.self, from: data)
                completion(.success(forecast.list)) 
            } catch {
                completion(.failure(error))
            }
        }
            task.resume()
    }
}

extension NetworkManager{
    func fetchWeatherforUserLocation(completion : @escaping(Result<WeatherResponse, Error>)->Void){
        LocationManager.shared.requestUserLocation { coordinate in
            self.fetchWeather(lat: coordinate.latitude, lon: coordinate.longitude, completion: completion)
        }
    }
}

extension UIImageView{
    func setHourlyWetherIcon(_ iconCode : String){
        let urlString = "https://openweathermap.org/img/wn/\(iconCode)@2x.png"
        guard let url = URL(string: urlString) else {return}
        
        let task = URLSession.shared.dataTask(with: url) { data, _ , error in
            if let data = data , let image = UIImage(data: data){
                DispatchQueue.main.async {
                    self.image = image
                }
            }
        }
        task.resume()
        
        
        
    }
}
