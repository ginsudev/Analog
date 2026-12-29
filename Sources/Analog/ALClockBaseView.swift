//
//  ALClockBaseView.swift
//  
//
//  Created by Noah Little on 14/1/2022.
//

import UIKit
import AnalogC
import GSCore

final class ALClockBaseView: UIView {
    
    private lazy var materialBlur: MTMaterialView = {
        let view = MTMaterialView(recipe: 19, configuration: 1)!
        view.translatesAutoresizingMaskIntoConstraints = false
        view.clipsToBounds = true
        return view
    }()
    
    private lazy var borderView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .clear
        view.clipsToBounds = true
        view.layer.borderWidth = PreferenceValues.shared.borderWidth
        view.layer.borderColor = UIColor(hexString: PreferenceValues.shared.borderColor).cgColor
        return view
    }()
    
    private lazy var faceImageView: UIImageView = {
        let view = UIImageView()
        view.translatesAutoresizingMaskIntoConstraints = false
        let imageName = PreferenceValues.shared.faceName
        let image = UIImage(named: "/Library/Application Support/Analog/Faces/\(imageName)/Face.png".rootify)
        if PreferenceValues.shared.isEnabledCustomTint {
            view.image = image?.withRenderingMode(.alwaysTemplate)
            view.tintColor = UIColor(hexString: PreferenceValues.shared.tintColor)
        } else {
            view.image = image
        }
        return view
    }()
    
    private lazy var secondHandView: UIView = {
        let view = ALClockHandView.makeSecondsHandView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private lazy var minuteHandView: UIView = {
        let view = ALClockHandView.makeMinutesHandView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private lazy var hourHandView: UIView = {
        let view = ALClockHandView.makeHoursHandView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private lazy var centerCircleLayer: CALayer = {
        let layer = CALayer()
        layer.contents = UIImage(named: "/Library/Application Support/Analog/Hands/\(PreferenceValues.shared.handsName)/Center.png".rootify)?.cgImage
        return layer
    }()
    
    private var timer: Timer?

    override init(frame: CGRect) {
        super.init(frame: frame)
        
        if PreferenceValues.shared.isBlurEnabled {
            addSubview(materialBlur)
            UIView.Constraint.anchorAll(materialBlur, to: self)
        }
        
        if PreferenceValues.shared.isBorderEnabled {
            addSubview(borderView)
            UIView.Constraint.anchorAll(borderView, to: self)
        }
        
        addSubview(faceImageView)
        UIView.Constraint.anchorAll(faceImageView, to: self)
        
        addSubview(minuteHandView)
        UIView.Constraint.anchorAll(minuteHandView, to: self)

        addSubview(hourHandView)
        UIView.Constraint.anchorAll(hourHandView, to: self)

        addSubview(secondHandView)
        UIView.Constraint.anchorAll(secondHandView, to: self)
        
        layer.addSublayer(centerCircleLayer)
        
        adjustRotation()
        
        NotificationCenter.default.addObserver(self, selector: #selector(handleTimerSettings(_ :)), name: Notification.Name("Analog_StartTimer"), object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(handleTimerSettings(_ :)), name: Notification.Name("Analog_StopTimer"), object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(handleTimerSettings(_ :)), name: Notification.Name("Analog_QuickRefresh"), object: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self)
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        materialBlur.layer.cornerRadius = frame.height / 2
        borderView.layer.cornerRadius = frame.height / 2
        centerCircleLayer.bounds = CGRect(x: 0, y: 0, width: 9, height: 9)
        centerCircleLayer.position = self.center
    }
    
    func updateTime() {
        adjustRotation()
    }
    
    @objc private func handleTimerSettings(_ notif: Notification) {
       if (notif.name.rawValue == "Analog_StartTimer") {
           guard timer == nil else { return }
           timer = Timer.scheduledTimer(timeInterval: 1.0, target: self, selector: #selector(adjustRotation), userInfo: nil, repeats: true)
        } else if (notif.name.rawValue == "Analog_StopTimer") {
            guard timer != nil else { return }
            timer?.invalidate()
            timer = nil
        } else if (notif.name.rawValue == "Analog_QuickRefresh") {
            adjustRotation()
        }
    }
    
    @objc private func adjustRotation() {
        let realTime_mins = ((CGFloat(Date().minute) + ((CGFloat(Date().second)/60))))
        let realTime_hours = ((CGFloat(Date().hour) + (realTime_mins/60)))
        
        hourHandView.transform = CGAffineTransform(rotationAngle: (CGFloat.pi * 2) / 12 * realTime_hours)
        minuteHandView.transform = CGAffineTransform(rotationAngle: (CGFloat.pi * 2) / 60 * realTime_mins)
        secondHandView.transform = CGAffineTransform(rotationAngle: (CGFloat.pi * 2) / 60 * CGFloat(Date().second))
    }
}
