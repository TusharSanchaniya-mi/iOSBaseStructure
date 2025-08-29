#  Rich Push Notification 
Read more info -> https://developer.apple.com/documentation/usernotifications/unnotificationattachment

## Attachment Video
Supported file types : 

kUTTypeMPEG
kUTTypeMPEG2Video
kUTTypeMPEG4
kUTTypeAVIMovie

Maximum size : 50 MB



## Attachment Image/GIF
Supported file types : 

kUTTypeJPEG
kUTTypeGIF
kUTTypePNG

Maximum size : 10 MB



## Attachment Audio
Supported file types : 

kUTTypeAudioInterchangeFileFormat
kUTTypeWaveformAudio
kUTTypeMP3
kUTTypeMPEG4Audio

Maximum size : 5 MB



#Custom Payload 

##### for image

```
{
"to": "device_token",
"content_available": true,
"mutable_content": true,
"badge" : 9,
"notification": {
    "title": "You still need the iPhone ?",
    "body": "Give it back if you finished you tests !"
},
"data": {
    "message": "test !",
    "mediaUrl": "http://usr.audioasylum.com/images/2/20352/Cat_and_rose.jpg"
},
"priority": "high"
}
```
