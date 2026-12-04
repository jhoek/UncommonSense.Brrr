<#
    .SYNOPSIS
    Sends a Brrr notification (https://brrr.now).

    .PARAMETER Title
    First line of the notification, if present.

    .PARAMETER SubTitle
    Line under the title, if present. Not shown when -IconUrl is set. It's still kept for Recent Notifications in the app.

    .PARAMETER Message
    Primary content of the notification.

    .PARAMETER ThreadId
    Optional identifier used to group related notifications together in Notification Center.

    .PARAMETER Sound
    Notification sound name. Only supported on iPhone and iPad.

    .PARAMETER Volume
    Optional critical alert sound volume from 0 to 1. Only applies when -InterruptionLevel is critical. When omitted, critical alerts use full volume.

    .PARAMETER ExpirationDate
    ISO 8601 date and time. In case the notification isn't successfully delivered when the webhook is invoked, Apple Push Notification Service may retry until the expiration date is reached.

    .PARAMETER OpenUrl
    Link to open when the notification is selected.

    .PARAMETER ImageUrl
    Link to an image to be displayed in the notification.

    .PARAMETER IconUrl
    Link to an image shown in place of the brrr app icon, with the brrr icon shown as a small badge in the corner. -Subtitle isn't shown when an icon is used. Only shown on iPhone and iPad.

    .PARAMETER Filter
    Optional criterion used to match a Focus filter on the device. If the device’s active Focus allows this criterion, the notification can be shown. Focus filtering must be configured on the device.

    .PARAMETER InterruptionLevel
    Omit this parameter to use the system default behavior.
    - passive: adds the notification to the system's notification list without lighting up the screen or playing a sound.
    - active: presents the notification, lights up the screen, and can play a sound.
    - time-sensitive: presents the notification immediately, lights up the screen, can play a sound, and breaks through controls such as Notification Summary and Focus.
    - critical: sends the notification as a critical alert with critical sound behavior and requires critical alerts to be enabled for the app on the device.

    .PARAMETER RecipientSecret
    The last part of the URL is your secret. Anyone with this URL can send push notifications to your device, so treat it carefully.

    .PARAMETER Version
    Brrr notification service version. Defaults to v1.
#>
function Send-BrrrNotification
{
    [CmdletBinding()]
    [Alias('brrr')]
    param
    (
        [ValidateNotNullOrEmpty()]
        [string]$Title,

        [ValidateNotNullOrEmpty()]
        [string]$SubTitle,

        [Parameter(Mandatory, Position = 0)]
        [string]$Message,

        [ValidateNotNullOrEmpty()]
        [string]$ThreadId,

        [ValidateSet('default', 'system', 'brrr', 'bell_ringing', 'bubble_ding', 'bubbly_success_ding', 'cat_meow', 'calm1', 'calm2', 'cha_ching', 'dog_barking', 'door_bell', 'duck_quack', 'emergency', 'short_triple_blink', 'upbeat_bells', 'warm_soft_error')]
        [string]$Sound = 'default',

        [ValidateRange(0, 1)]
        [Nullable[decimal]]$Volume = $null,

        [Nullable[DateTime]]$ExpirationDate = $null,

        [ValidateNotNullOrEmpty()]
        [string]$OpenUrl,

        [ValidateNotNullOrEmpty()]
        [string]$ImageUrl,

        [ValidateNotNullOrEmpty()]
        [string]$IconUrl,

        [ValidateNotNullOrEmpty()]
        [string]$Filter,

        [ValidateSet('passive', 'active', 'time-sensitive', 'critical')]
        [string]$InterruptionLevel,

        [Parameter(Mandatory)]
        [string]$RecipientSecret,

        [ValidateSet('v1')]
        [string]$Version = 'v1'
    )

    $Url = "https://api.brrr.now/$Version/$RecipientSecret"

    $Body = @{}
    if ($Title) { $Body.Add('title', $Title) }
    if ($SubTitle) { $Body.Add('subtitle', $SubTitle) }
    if ($Message) { $Body.Add('message', $Message) }
    if ($ThreadId) { $Body.Add('thread_id', $ThreadId) }
    if ($Sound) { $Body.Add('sound', $Sound) }
    if ($Volume) { $Body.Add('volume', $Volume) }
    if ($ExpirationDate) { $Body.Add('expiration_date', $ExpirationDate.ToString('O')) }
    if ($OpenUrl) { $Body.Add('open_url', $OpenUrl) }
    if ($ImageUrl) { $Body.Add('image_url', $ImageUrl) }
    if ($IconUrl) { $Body.Add('icon_url', $IconUrl) }
    if ($Filter) { $Body.Add('filter_criteria', $Filter) }
    if ($InterruptionLevel) { $Body.Add('interruption_level', $InterruptionLevel) }

    Invoke-WebRequest `
        -Uri $Url `
        -Method Post `
        -ContentType 'application/json' `
        -Body ($Body | ConvertTo-Json) | Out-Null
}
