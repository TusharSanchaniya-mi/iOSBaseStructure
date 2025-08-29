//
//  NotificationService.swift
//  NotificationService
//
//  Created by MI-161 on 13/09/23.
//  Copyright © 2023 mac-00020. All rights reserved.
//

import UserNotifications

class NotificationService: UNNotificationServiceExtension {
    
    var contentHandler: ((UNNotificationContent) -> Void)?
    var bestAttemptContent: UNMutableNotificationContent?
    
    private lazy var sharedManager: SharedManager = {
        return SharedManager(forAppGroup: "group.com.mi.all")
    }()
    
    override func didReceive(_ request: UNNotificationRequest, withContentHandler contentHandler: @escaping (UNNotificationContent) -> Void) {
        self.contentHandler = contentHandler
        bestAttemptContent = (request.content.mutableCopy() as? UNMutableNotificationContent)
        
        if let bestAttemptContent = bestAttemptContent {
            
            sharedManager.persistLastPushNotification(withContent: bestAttemptContent)
            
            // Modify the notification content here...
            bestAttemptContent.title = "\(bestAttemptContent.title)"
            
            // test urls
            ///gif  https://i.gifer.com/ONHF.gif
            ///image https://fastly.picsum.photos/id/778/200/300.jpg?hmac=if-R94hzGN6KBh6JULJgfcPjBM5dqOSgwQqaBNTtFR4
            ///audio https://file-examples.com/storage/fe3b4f721f64dfeffa49f02/2017/11/file_example_MP3_1MG.mp3
            ///video https://file-examples.com/storage/fe3b4f721f64dfeffa49f02/2017/04/file_example_MP4_480_1_5MG.mp4
            
            var urlString:String? = "https://file-examples.com/storage/fe3b4f721f64dfeffa49f02/2017/04/file_example_MP4_480_1_5MG.mp4"
            
            if let dict = request.content.userInfo as? [String: Any] {
                if let fcmOptions = dict["fcm_options"] as? [String: Any], let urlImageString = fcmOptions["image"] as? String {
                    urlString = urlImageString
                }
            }
            
//            guard let url = request.content.userInfo["mediaUrl"] as? String, let _mediaType = request.content.userInfo["mediaType"] as? String, let mediaType = MediaType(rawValue:_mediaType) else { contentHandler(bestAttemptContent)
//                return
//            }
            
            if let fileUrl = urlString {
                
                guard let mediaType = MediaType(rawValue: "image") else { return }
                
                sharedManager.createNotificationAttachment(forMediaType: mediaType, withUrl: fileUrl, completionHandler: { attachment in
                    if let attachment = attachment {
                        bestAttemptContent.attachments = [attachment]
                    }
                    contentHandler(bestAttemptContent)
                })
            }
        }
    }
    
    override func serviceExtensionTimeWillExpire() {
        // Called just before the extension will be terminated by the system.
        // Use this as an opportunity to deliver your "best attempt" at modified content, otherwise the original push payload will be used.
        if let contentHandler = contentHandler, let bestAttemptContent =  bestAttemptContent {
            print("[modified - time out]")
            contentHandler(bestAttemptContent)
        }
    }
}
