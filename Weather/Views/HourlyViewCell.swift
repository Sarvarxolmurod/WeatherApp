//
//  CollectionViewTableViewCell.swift
//  Weather
//
//  Created by Kholmurodov Sarvarbek    on 03/10/25.


import UIKit

class HourlyViewCell: UICollectionViewCell {

    static let identifier = "HourlyViewCell"
    
    private let timeLabel = UILabel()
    private let iconImageView = UIImageView()
    private let tempLabel = UILabel()
     
    override init(frame: CGRect) {
           super.init(frame: frame)
           
           contentView.addSubview(timeLabel)
           contentView.addSubview(iconImageView)
           contentView.addSubview(tempLabel)
         
        setStyle()
        setUpConstraints()
       }
    
    required init?(coder: NSCoder) {
        fatalError()
    }
    override func layoutSubviews() {
        super.layoutSubviews()
    
    }
    
    func setStyle(){
        timeLabel.font = UIFont.systemFont(ofSize: 20, weight: .light, width: .standard)
        timeLabel.textColor = .white
        iconImageView.frame.size = CGSize(width: 250, height: 250)
        iconImageView.contentMode = .scaleAspectFit
        tempLabel.font = UIFont.systemFont(ofSize: 20, weight: .regular, width: .standard)
        
    }
    
    func setUpConstraints(){
        timeLabel.translatesAutoresizingMaskIntoConstraints = false
        iconImageView.translatesAutoresizingMaskIntoConstraints = false
        tempLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            timeLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            timeLabel.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            
            iconImageView.topAnchor.constraint(equalTo: timeLabel.bottomAnchor, constant: 0),
            iconImageView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            iconImageView.widthAnchor.constraint(equalToConstant: 100),
            iconImageView.heightAnchor.constraint(equalToConstant: 100),
            
            tempLabel.topAnchor.constraint(equalTo: iconImageView.bottomAnchor, constant: 10),
            tempLabel.centerXAnchor.constraint(equalTo: contentView.centerXAnchor)
        ])
    }
    
    func configure(with hour: Hourly) {
            
            let date = Date(timeIntervalSince1970: TimeInterval(hour.dt))
            let formatter = DateFormatter()
            formatter.dateFormat = "HH:mm"
            timeLabel.text = formatter.string(from: date)
            
           
            tempLabel.text = "\(Int(hour.temp))°C"
            
           
            if let icon = hour.weather.first?.icon {
                let urlString = "https://openweathermap.org/img/wn/\(icon)@4x.png"
                if let url = URL(string: urlString) {
                    DispatchQueue.global().async {
                        if let data = try? Data(contentsOf: url) {
                            DispatchQueue.main.async {
                                self.iconImageView.image = UIImage(data: data)
                                self.iconImageView.backgroundColor = .clear
                                self.contentMode = .scaleAspectFill
                            }
                        }
                    }
                }
            }
        }
   
}


