# UncommonSense.Brrr

PowerShell module for sending Brrr notifications

<a name="Send-BrrrNotification"></a>
## Send-BrrrNotification
### Synopsis
Sends a Brrr notification (https://brrr.now).
### Syntax
```powershell
Send-BrrrNotification [-Message] <string> -RecipientSecret <string> [-Title <string>] [-SubTitle <string>] [-ThreadId <string>] [-Sound <string>] [-Volume <decimal>] [-ExpirationDate <datetime>] [-OpenUrl <string>] [-ImageUrl <string>] [-IconUrl <string>] [-Filter <string>] [-InterruptionLevel <string>] [-Version <string>] [<CommonParameters>]
```
### Parameters
#### Title &lt;String&gt;
    First line of the notification, if present.
    
    Required?                    false
    Position?                    named
    Default value                
    Accept pipeline input?       false
    Aliases                      
    Accept wildcard characters?  false
#### SubTitle &lt;String&gt;
    Line under the title, if present. Not shown when -IconUrl is set. It&#39;s still kept for Recent Notifications in the app.
    
    Required?                    false
    Position?                    named
    Default value                
    Accept pipeline input?       false
    Aliases                      
    Accept wildcard characters?  false
#### Message &lt;String&gt;
    Primary content of the notification.
    
    Required?                    true
    Position?                    1
    Default value                
    Accept pipeline input?       false
    Aliases                      
    Accept wildcard characters?  false
#### ThreadId &lt;String&gt;
    Optional identifier used to group related notifications together in Notification Center.
    
    Required?                    false
    Position?                    named
    Default value                
    Accept pipeline input?       false
    Aliases                      
    Accept wildcard characters?  false
#### Sound &lt;String&gt;
    Notification sound name. Only supported on iPhone and iPad.
    
    Required?                    false
    Position?                    named
    Default value                default
    Accept pipeline input?       false
    Aliases                      
    Accept wildcard characters?  false
#### Volume &lt;Nullable`1&gt;
    Optional critical alert sound volume from 0 to 1. Only applies when -InterruptionLevel is critical. When omitted, critical alerts use full volume.
    
    Required?                    false
    Position?                    named
    Default value                
    Accept pipeline input?       false
    Aliases                      
    Accept wildcard characters?  false
#### ExpirationDate &lt;Nullable`1&gt;
    ISO 8601 date and time. In case the notification isn&#39;t successfully delivered when the webhook is invoked, Apple Push Notification Service may retry until the expiration date is reached.
    
    Required?                    false
    Position?                    named
    Default value                
    Accept pipeline input?       false
    Aliases                      
    Accept wildcard characters?  false
#### OpenUrl &lt;String&gt;
    Link to open when the notification is selected.
    
    Required?                    false
    Position?                    named
    Default value                
    Accept pipeline input?       false
    Aliases                      
    Accept wildcard characters?  false
#### ImageUrl &lt;String&gt;
    Link to an image to be displayed in the notification.
    
    Required?                    false
    Position?                    named
    Default value                
    Accept pipeline input?       false
    Aliases                      
    Accept wildcard characters?  false
#### IconUrl &lt;String&gt;
    Link to an image shown in place of the brrr app icon, with the brrr icon shown as a small badge in the corner. -Subtitle isn&#39;t shown when an icon is used. Only shown on iPhone and iPad.
    
    Required?                    false
    Position?                    named
    Default value                
    Accept pipeline input?       false
    Aliases                      
    Accept wildcard characters?  false
#### Filter &lt;String&gt;
    Optional criterion used to match a Focus filter on the device. If the device’s active Focus allows this criterion, the notification can be shown. Focus filtering must be configured on the device.
    
    Required?                    false
    Position?                    named
    Default value                
    Accept pipeline input?       false
    Aliases                      
    Accept wildcard characters?  false
#### InterruptionLevel &lt;String&gt;
    Omit this parameter to use the system default behavior.
    - passive: adds the notification to the system&#39;s notification list without lighting up the screen or playing a sound.
    - active: presents the notification, lights up the screen, and can play a sound.
    - time-sensitive: presents the notification immediately, lights up the screen, can play a sound, and breaks through controls such as Notification Summary and Focus.
    - critical: sends the notification as a critical alert with critical sound behavior and requires critical alerts to be enabled for the app on the device.
    
    Required?                    false
    Position?                    named
    Default value                
    Accept pipeline input?       false
    Aliases                      
    Accept wildcard characters?  false
#### RecipientSecret &lt;String&gt;
    The last part of the URL is your secret. Anyone with this URL can send push notifications to your device, so treat it carefully.
    
    Required?                    true
    Position?                    named
    Default value                
    Accept pipeline input?       false
    Aliases                      
    Accept wildcard characters?  false
#### Version &lt;String&gt;
    Brrr notification service version. Defaults to v1.
    
    Required?                    false
    Position?                    named
    Default value                v1
    Accept pipeline input?       false
    Aliases                      
    Accept wildcard characters?  false
<div style='font-size:small'>License: https://github.com/jhoek/UncommonSense.Brrr/blob/master/LICENSE</div>
<div style='font-size:small'>uncommonsense.nl</div>
<div style='font-size:small; color: #ccc'>Generated 04-12-2026 18:52</div>
