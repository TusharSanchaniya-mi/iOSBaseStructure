//
//  QRScannerViewController.swift
//  SetupApp
//
//  Created by mac-0005 on 09/01/20.
//  Copyright © 2020 mac-00020. All rights reserved.
//

import UIKit
import AVFoundation

final class QRScannerViewController: UIViewController {

    @IBOutlet fileprivate weak var containerView: UIView!
    private weak var greyOutLayer: CAShapeLayer?
    
    @IBOutlet fileprivate weak var scannerInfoView: UIView! {
        didSet {
            scannerInfoView.layer.cornerRadius = 8.0
        }
    }
    
    @IBOutlet fileprivate weak var scannerView: UIView! {
        didSet {
            scannerView.layer.borderWidth = 2
            scannerView.layer.borderColor = UIColor.white.cgColor
            scannerView.layer.cornerRadius = 8.0
            
            CGCDMainThread.async {
                self.configureMaskingOutsideScanArea()
            }
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        configureQRScanner()
    }
    
}

// MARK: - Configuration Scanner -

extension QRScannerViewController {
    
    private func configureQRScanner() {

        let qrScanner: QRScanner  = QRScanner(
            scannerView: scannerView,
            videoPreview: containerView,
            greyOutLayer: greyOutLayer
        )
        
        qrScanner.onScanningCompleted = { (code: String) in
            print(code)
            CGCDMainThread.asyncAfter(wallDeadline: .now() + 3) {
                qrScanner.startCaptureSession()
            }
        }
    }

    private func configureMaskingOutsideScanArea() {
        
        let containerRect = CGRect(
            x: 0,
            y: 0,
            width: UIDevice.screenWidth,
            height: UIDevice.screenHeight
        )
        
        let backgroundPath = UIBezierPath(rect: containerRect)
        
        let scannerPath = UIBezierPath(
            roundedRect: scannerView.frame,
            cornerRadius: 8.0
        )
        
        backgroundPath.append(scannerPath)
        
        let layer = CAShapeLayer()
        layer.path = backgroundPath.cgPath
        layer.fillRule = CAShapeLayerFillRule.evenOdd
        layer.fillColor = UIColor(white: 0, alpha: 0.5).cgColor
        layer.zPosition = -1
        
        greyOutLayer = layer
        containerView.layer.addSublayer(layer)
    }
}
