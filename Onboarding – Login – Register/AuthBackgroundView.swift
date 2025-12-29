//
//  AuthBackgroundView.swift
//  Onboarding – Login – Register
//
//  Created by Əzi Cəbrayılov on 19.12.25.
//
import UIKit

final class AuthBackgroundView: UIView {
    
    //TODO: Copy paste etmişəm rəngləri ölçüləri və yerləşmə yerləri üzərində updatelər etmişəm. bu kodda yalnız bu yazılışı başa düşməmişəm:
    //            x: bounds.width - 320,

    
    private let bigTopCircle: UIView = {
        let v = UIView()
        v.layer.borderWidth = 2
        v.layer.borderColor = UIColor.systemBlue.withAlphaComponent(0.06).cgColor
        v.layer.cornerRadius = 260
        return v
    }()
    
    private let smallTopCircle: UIView = {
        let v = UIView()
        v.backgroundColor = UIColor.systemBlue.withAlphaComponent(0.07)
        v.layer.cornerRadius = 180
        return v
    }()
    
    private let bottomLeftRectangle: UIView = {
        let v = UIView()
        v.layer.borderWidth = 2
        v.layer.borderColor = UIColor.systemBlue.withAlphaComponent(0.06).cgColor
        v.transform = CGAffineTransform(rotationAngle: -.pi / 12)
        return v
    }()

    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }
    
    required init?(coder: NSCoder) {
        fatalError()
    }
    
    private func setup() {
        backgroundColor = .clear
        addSubview(bigTopCircle)
        addSubview(smallTopCircle)
        addSubview(bottomLeftRectangle)
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        
        bigTopCircle.frame = CGRect(
            x: bounds.width - 320,
            y: -220,
            width: 520,
            height: 520
        )
        
        smallTopCircle.frame = CGRect(
            x: bounds.width - 260,
            y: -120,
            width: 360,
            height: 360
        )
        
        bottomLeftRectangle.frame = CGRect(
            x: -120,
            y: bounds.height - 180,
            width: 220,
            height: 120
        )
    }
    
}
