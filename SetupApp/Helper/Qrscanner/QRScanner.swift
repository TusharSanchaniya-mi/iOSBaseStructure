//
//  Scanner.swift
//  SetupApp
//
//  Created by mac-0005 on 09/01/20.
//  Copyright © 2020 mac-00020. All rights reserved.
//

import Foundation
import AVFoundation
import UIKit

final class QRScanner: NSObject, AVCaptureMetadataOutputObjectsDelegate {
    
    var onScanningCompleted: ((String) -> Void)?
    
    private let sessionQueue: DispatchQueue = DispatchQueue(label: "id.app.CameraSession", qos: .background)
    
    private let captureMetadataOutput = AVCaptureMetadataOutput()
    private var captureSession = AVCaptureSession()
    private weak var videoPreviewLayer: AVCaptureVideoPreviewLayer?
    private weak var greyOutLayer: CAShapeLayer?
    
    private var containerView: UIView
    private var scannerFrame: UIView
    
    private var isPreviewAppear: Bool = false
    
    private let supportedCodeTypes: [AVMetadataObject.ObjectType] = [
        .qr, .code128, .code39, .code39Mod43, .code93, .ean13, .ean8, .interleaved2of5, .itf14, .pdf417, .upce
    ]
    
    init(scannerView: UIView, videoPreview: UIView? = nil, greyOutLayer: CAShapeLayer? = nil) {
        
        scannerFrame = scannerView
        containerView = videoPreview ?? scannerView
        super.init()
        
        isPreviewAppear = videoPreview != nil
        
        self.greyOutLayer = greyOutLayer
        requestCaptureDeviceAccess()
    }
    
    // MARK: - Capture session -
    
    private func requestCaptureDeviceAccess() {
        
        guard !UIDevice.isSimulator else {
            print("your device doesn't support the camera.")
            return
        }
            
            switch AVCaptureDevice.authorizationStatus(for: .video) {
                
            case .notDetermined:
                requestCameraAccess()
                
            case .denied, .restricted:
                requestAccessSettingChanges()
                
            case .authorized:
                // This logic should be async do ,becasue it maybe In the process presenting
                configureCaptureSession()
                startCaptureSession()
            @unknown default:
                print("Error here...")
            }
        }
    
    // MARK: - Camera Access -
    
    private func requestCameraAccess() {
        
        AVCaptureDevice.requestAccess(
            for: .video,
            completionHandler: { (isAuthorize: Bool) in
                
                guard isAuthorize else {
                    return
                }
                
                DispatchQueue.main.async {
                    self.configureCaptureSession()
                    self.startCaptureSession()
                }
            }
        )
    }
    
    private func requestAccessSettingChanges() {
        // Move to setting screen..
    }
    
    func startCaptureSession() {
        
        sessionQueue.sync {
            
            guard !self.captureSession.isRunning else {
                return
            }
            
            self.captureSession.startRunning()
            self.configureCaptureSessionRectOfInterest()
        }
    }
    
    func stopCaptureSession() {
        
        sessionQueue.sync {
            
            guard self.captureSession.isRunning else {
                return
            }
            
            self.captureSession.stopRunning()
        }
    }
    
    private func configureCaptureSession() {
        
        guard captureSession.inputs.isEmpty,
            let captureDevice = AVCaptureDevice.default(for: .video) else {
            return
        }
        
        do {
            let input = try AVCaptureDeviceInput(device: captureDevice)
            captureSession.addInput(input)
            captureSession.addOutput(captureMetadataOutput)
            captureMetadataOutput.metadataObjectTypes = supportedCodeTypes
            
            self.captureMetadataOutput.setMetadataObjectsDelegate(
                self,
                queue: DispatchQueue.main
            )

            configureVideoPreviewLayer(session: captureSession)
            
        } catch {
            return
        }
    }
    
    private func configureVideoPreviewLayer(session: AVCaptureSession) {
        
        let videoLayer = AVCaptureVideoPreviewLayer(session: session)
        videoLayer.videoGravity = .resizeAspectFill
        videoLayer.zPosition = -1
        videoLayer.frame = containerView.layer.bounds
        
        if let greyOutLayer = greyOutLayer {
            
            containerView.layer.insertSublayer(
                videoLayer,
                below: greyOutLayer
            )
        } else {
            containerView.layer.insertSublayer(
                videoLayer,
                at: 0
            )
        }
        
        videoPreviewLayer = videoLayer
    }
    
    private func configureCaptureSessionRectOfInterest() {
        
        guard isPreviewAppear else {
            // Scanning will apply in full screen.
            return
        }

        // If Any grayout preview and scanningView there then scanning will apply in specific frame area.
        let captureFrame = scannerFrame.frame
        guard captureMetadataOutput.rectOfInterest == CGRect(x: 0, y: 0, width: 1, height: 1),
            let visibleRect = videoPreviewLayer?.metadataOutputRectConverted(fromLayerRect: captureFrame) else {
                return
        }
        
        captureMetadataOutput.rectOfInterest = visibleRect
    }
    
    func metadataOutput(_ output: AVCaptureMetadataOutput, didOutput metadataObjects: [AVMetadataObject], from connection: AVCaptureConnection) {
        
        print("metadataOutput === ")
        
        guard let metadataObject = metadataObjects.first,
            let readableObject = metadataObject as? AVMetadataMachineReadableCodeObject,
            let stringValue = readableObject.stringValue else {
                return
        }
        
        stopCaptureSession()
        onScanningCompleted?(stringValue)
    }
}


