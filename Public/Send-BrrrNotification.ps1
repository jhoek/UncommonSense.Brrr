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
