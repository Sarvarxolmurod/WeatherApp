//
//  Weather.swift
//  Weather
//
//  Created by Kholmurodov Sarvarbek     on 28/09/25.
//

import Foundation


struct WeatherResponse: Codable {
    let coord: Coord
    let weather: [Weather]
    let base: String
    let main: Main
    let visibility: Int
    let wind: Wind
    let rain: Rain?
    let clouds: Clouds
    let dt: Int
    let sys: Sys
    let timezone: Int
    let id: Int
    let name: String
    let cod: Int
    
}
struct Coord: Codable {
    let lon: Double
    let lat: Double
}

struct Main: Codable {
    let temp: Double
    let feels_like: Double
    let temp_min: Double
    let temp_max: Double
    let pressure: Int
    let humidity: Int
    let sea_level: Int?
    let grnd_level: Int?
}

struct Wind: Codable {
    let speed: Double
    let deg: Int
    let gust: Double?
}

struct Rain: Codable {
    let oneHour: Double?
    enum CodingKeys: String, CodingKey {
        case oneHour = "1h"
    }
}

struct Clouds: Codable {
    let all: Int
}

struct Sys: Codable {
    let type: Int?
    let id: Int?
    let country: String
    let sunrise: Int
    let sunset: Int
}

// Hourly
struct ForecastResponse: Codable {
    let list: [Hourly]
}

struct Hourly: Codable {
    let dt: Int
    let main: MainClass
    let weather: [Weather]
    
    var temp: Double { main.temp }
}

struct MainClass: Codable {
    let temp: Double
}


struct Weather: Codable {
    let id: Int?
    let main: String?
    let description: String
    let icon: String
}


//{
//   "coord": {
//      "lon": 7.367,
//      "lat": 45.133
//   },
//   "weather": [
//      {
//         "id": 501,
//         "main": "Rain",
//         "description": "moderate rain",
//         "icon": "10d"
//      }
//   ],
//   "base": "stations",
//   "main": {
//      "temp": 284.2,
//      "feels_like": 282.93,
//      "temp_min": 283.06,
//      "temp_max": 286.82,
//      "pressure": 1021,
//      "humidity": 60,
//      "sea_level": 1021,
//      "grnd_level": 910
//   },
//   "visibility": 10000,
//   "wind": {
//      "speed": 4.09,
//      "deg": 121,
//      "gust": 3.47
//   },
//   "rain": {
//      "1h": 2.73
//   },
//   "clouds": {
//      "all": 83
//   },
//   "dt": 1726660758,
//   "sys": {
//      "type": 1,
//      "id": 6736,
//      "country": "IT",
//      "sunrise": 1726636384,
//      "sunset": 1726680975
//   },
//   "timezone": 7200,
//   "id": 3165523,
//   "name": "Province of Turin",
//   "cod": 200
//}
//
