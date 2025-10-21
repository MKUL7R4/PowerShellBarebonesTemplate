$Graphic = @"
                                        ____                          _____ __         ____                     
                                       / __ \____ _      _____  _____/ ___// /_  ___  / / /                     
                                      / /_/ / __ \ | /| / / _ \/ ___/\__ \/ __ \/ _ \/ / /                      
                                     / ____/ /_/ / |/ |/ /  __/ /   ___/ / / / /  __/ / /                       
                                    /_/____\____/|__/|__/\___/_/_  /____/_/_/_/\___/_/_/         __      __     
                                      / ___/__________(_)___  / /_   /_  __/__  ____ ___  ____  / /___ _/ /____ 
                                      \__ \/ ___/ ___/ / __ \/ __/    / / / _ \/ __ `__ \/ __ \/ / __ `/ __/ _ \
                                     ___/ / /__/ /  / / /_/ / /_     / / /  __/ / / / / / /_/ / / /_/ / /_/  __/
                                    /____/\___/_/  /_/ .___/\__/    /_/  \___/_/ /_/ /_/ .___/_/\__,_/\__/\___/ 
                                                    /_/                               /_/                       

                                              :=####################%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%@@@#- 
                                             -####################%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%@@@@@@#:
                                            :*###################%%%%%%%%%%%%%%%%%%%%%%%%%%%%%@@@@@@@@* 
                                            :###########-. .-##%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%@@@@@@@@@- 
                                           :+##########=      +%%%%%%%%%%%%%%%%%%%%%%%%%%%%@@@@@@@@@@*: 
                                           -############.      .*%%%%%%%%%%%%%%%%%%%%%%%%@@@@@@@@@@@@=  
                                           =#############=       :#%%%%%%%%%%%%%%%%%%%%%@@@@@@@@@@@@%-  
                                          :*############%%#-      .-%%%%%%%%%%%%%%%%%%@@@@@@@@@@@@@@=:  
                                          =############%%%%%#.      .+%%%%%%%%%%%%%%@@@@@@@@@@@@@@@%-   
                                         :*##########%%%%%%%%%*.      .#%%%%%%%%%%%@@@@@@@@@@@@@@@@#    
                                         :#########%%%%%%%%%%%%%=.      :%%%%%%%%@@@@@@@@@@@@@@@@@@-    
                                        :+########%%%%%%%%%%%%%%%#-      .=%%%%@@@@@@@@@@@@@@@@@@@#-    
                                        :#######%%%%%%%%%%%%%%%%%%%#.      .+%@@@@@@@@@@@@@@@@@@@@+     
                                        -######%%%%%%%%%%%%%%%%%%%%%%:      .#@@@@@@@@@@@@@@@@@@@%:     
                                       :#####%%%%%%%%%%%%%%%%%%%%%*.        -%@@@@@@@@@@@@@@@@@@@+:     
                                       =###%%%%%%%%%%%%%%%%%%%%#:        .-#%@@@@@@@@@@@@@@@@@@@@=      
                                      :+##%%%%%%%%%%%%%%%%%%%=.       .:*%@@@@@@@@@@@@@@@@@@@@@@#-      
                                      :#%%%%%%%%%%%%%%%%%%*:.       .=#%@@@@@@@@@@@@@@@@@@@@@@@@-       
                                      +%%%%%%%%%%%%%%%%%-.        :*%@@@@@@@@@@@@@@@@@@@@@@@@@@%:       
                                     :#%%%%%%%%%%%%%%*.        .+%@@@@@@@@@@@@@@@@@@@@@@@@@@@@@+        
                                     -%%%%%%%%%%%%#-.       .:#%%@@@@@@@@@@@@@@@@@@@@@@@@@@@@@%-        
                                    :#%%%%%%%%%%+.        .+%%%@@@+.              .%@@@@@@@@@@*         
                                    -%%%%%%%%%%=       .=#%%%@@@@#                 :@@@@@@@@@@=         
                                   :+%%%%%%%%%%+     .*%%%%%@@@@@@+.              .*@@@@@@@@@#-         
                                   :%%%%%%%%%%%%%=-+#%%%%%@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@-          
                                   +%%%%%%%%%%%%%%%%%%%%@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@-          
                                  :*%%%%%%%%%%%%%%%%%%%@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@=           
                                   -#%%%%%%%%%%%%%%%%@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@*-            
"@

<#
.SYNOPSIS
Harness the Power of the Shell by weaving a tapestry of code.

.DESCRIPTION
-Fancy graphic print
-Script details
-Global parameters
-Color combo splats
-Write-Log function
-Trap for global error handling
-Fancy parameter print animation
-vCenter connection prompt
-Input list prompt and confirmation
-PowerShell/PowerCLI job creation within foreach loop

.EXAMPLE
Copy it and modify as needed.
#>

#region Parameters
$ScriptName = "Barebones_Template.ps1"
$Version = "1.0"
$LastModified = (Get-Item .).LastWriteTime
$Author = "Matt Karwoski"
$CurrentDir = $PSScriptRoot # automatic variable for the location of the currently running script
$DateFormat = "%m%d%Y_%H%M%S"
$DateTime = Get-Date -UFormat $DateFormat
$ScriptLogName = "$ScriptName"+"_Log_"+"$DateTime"
$ScriptLogPath = "C:\scripts\logs\$ScriptLogName.log"
$VerbosePreference = "Continue" # Default = "SilentlyContinue"
$ErrorActionPreference = "Continue" # Default = "Continue"
$WarningPreference = "Continue" # Default = "Continue"
$ErrorView = "NormalView" # Default = "NormalView"
$ConfirmPreference = "None" # Default = "High"
# Set-StrictMode -Version latest
# Set-StrictMode -Off
# Set-PowerCLIConfiguration -Scope User -ParticipateInCEIP $false -Confirm:$false
# Set-ExecutionPolicy -ExecutionPolicy Unrestricted -Force
# Enable-PSRemoting
$PSDefaultParameterValues["Write-Host:ForegroundColor"] = "Green"
$PSDefaultParameterValues["Write-Host:BackgroundColor"] = "Black"
$Host.UI.RawUI.WindowTitle = "$ScriptName"
#endregion

#region Parameter Splatting Text Colors (Doesn't work with Write-Log)
$White = @{ForegroundColor = "White"; BackgroundColor = "Black"}
$Cyan = @{ForegroundColor = "Cyan"; BackgroundColor = "Black"}
$Green = @{ForegroundColor = "Green"; BackgroundColor = "Black"}
$Yellow = @{ForegroundColor = "Yellow"; BackgroundColor = "Black"}
$Red = @{ForegroundColor = "Red"; BackgroundColor = "Black"}
$Blue = @{ForegroundColor = "Blue"; BackgroundColor = "Black"}
$Magenta = @{ForegroundColor = "Magenta"; BackgroundColor = "Black"}
$PurpSkurp = @{ForegroundColor = "White"; BackgroundColor = "DarkMagenta"}
$MattyIce = @{ForegroundColor = "White"; BackgroundColor = "DarkCyan"}
$MTron = @{ForegroundColor = "Green"; BackgroundColor = "DarkRed"}
$Blackberry = @{ForegroundColor = "Black"; BackgroundColor = "Magenta"}
$Stealth = @{ForegroundColor = "Black"; BackgroundColor = "Black"}
# Write-Host "This color scheme is inspired by the Lego M:Tron theme" @MTron
#endregion

Function Write-Log {
    <#
    .SYNOPSIS
      Write-Log writes a message to a specified log file and/or the host with the current time stamp.
    .DESCRIPTION
      Author: Matt Karwoski
      Write-Log writes a message to a specified log file and/or the host with the current time stamp.
      Uses "C:\scripts\logs\Default_Log.log" as the default log file if no path/file name is specified.
      Define $ScriptLogPath variable in the script to change the default log location.
    .PARAMETER Message
      Message is the content that you wish to add to the log file.
    .PARAMETER Level
      Specify the criticality of the log information being written to the log (i.e. Error, Warning, Informational)
    .PARAMETER LogPath
      Specify a path and file name for the log file.
    .PARAMETER NoHost
      Generates log entries without outputting to the host.
    .EXAMPLE
      Write-Log -Message "Warning log message" -Level Warning -NoHost
      Writes a warning message to the log file without outputting to the host.
    .EXAMPLE
      Write-Log "Folder does not exist." -LogPath "C:\Scripts\Logs\test1.log" -Level Error
      Writes a message to the host and the log file located at "C:\Scripts\Logs\test1.log", and writes the message to the error pipeline.
    .EXAMPLE
      Write-Log "Informational message"
      Writes the message to the host and logs it as informational in the default or predefined log file location.
    #>
    [CmdletBinding()]
    Param (
        [Parameter(
            Mandatory=$true,
            ValueFromPipeline=$true,
            Position=0)]
        [ValidateNotNullorEmpty()]
        [String]$Message,
        [Parameter(Position=1)]
        [ValidateSet("Information","Warning","Error","Debug","Verbose")]
        [String]$Level = 'Information',
        [String]$LogPath = $ScriptLogPath,
        [Switch]$NoHost
    )
    Begin {
        if (!(Test-Path $LogPath)) {
            $null = New-Item -Path $LogPath -Force
        }
    }
    Process {
        $DateFormat = "%m/%d/%Y %H:%M:%S"
        If (-Not $NoHost) {
            Switch ($Level) {
                "Information" {
                    Write-Host ("[{0}] {1}" -F (Get-Date -UFormat $DateFormat), $Message)
                }
                "Warning" {
                    Write-Warning ("[{0}] {1}" -F (Get-Date -UFormat $DateFormat), $Message)
                }
                "Error" {
                    Write-Error ("[{0}] {1}" -F (Get-Date -UFormat $DateFormat), $Message)
                }
                "Debug" {
                    Write-Debug ("[{0}] {1}" -F (Get-Date -UFormat $DateFormat), $Message) -Debug:$true
                }
                "Verbose" {
                    Write-Verbose ("[{0}] {1}" -F (Get-Date -UFormat $DateFormat), $Message) -Verbose:$true
                }
            }
        }
        Add-Content -Path $LogPath -Value ("[{0}] ({1}) {2}" -F (Get-Date -UFormat $DateFormat), $Level, $Message)
    }
}

Function Write-Animation {
<#
.SYNOPSIS
    Animates a Write-Host output, with options to write vertically, change the write speed (time), and make text rainbow colored.
.NOTES
    Name: Write-Animation
    Author: Matt Karwoski
    Version: 1.0
    DateCreated: 8-21-25
.DESCRIPTION
    Parameters:
    Object - the message to animate
    FGColor - foreground color
    BGColor - background color
    Vertical - writes text vertically instead of horizontally
    Rainbow - writes foregroundcolor in rainbow colors
    Time - total time (ms) it takes for the whole string to print
.EXAMPLE
    Write-Animation "THE SKY IS FALLING!" -Vertical -Time 3000
    Write-Animation "My favorite track in Mario Kart is Rainbow Road!!!" -Rainbow -Time 250
    Write-Animation "Wake up, Neo..." -FGColor Green -BGColor Black -Time 2500
    Write-Animation -Msg "Add some flair to your scripting experience :)" -FGColor Magenta -BGColor White -Time 250
    Write-Animation -Msg "This is a prime example of everything that you can possibly do with this function." -Vertical -Rainbow -Time 12500
#>
    [CmdletBinding()]
    param(
        [Parameter(
            Mandatory = $false,
            ValueFromPipeline = $true,
            ValueFromPipelineByPropertyName = $true,
            Position = 0
        )]
        [Alias("Msg", "Message")][string]$Object,
        [ValidateScript( {[enum]::GetNames([consolecolor])} )][string]$FGColor = "White",
        [ValidateScript( {[enum]::GetNames([consolecolor])} )][string]$BGColor = "Black",
        [switch]$Vertical,
        [switch]$Rainbow,
        [int]$Time
    )
    BEGIN {
        $Char = 0
        $Length = $Object.Length
        if ($Time) {
            $TimeIncrement = $Time / $Length
        }
        $RainbowColors = @(
            'Red'
            'Yellow'
            'Green'
            'Cyan'
            'Blue'
            'Magenta'
        )
    }
    PROCESS {
        if ($Vertical -and !$Time -and !$Rainbow) {
            do {
                $DisplayChar = $Object[$Char]
                Write-Host "$DisplayChar" -ForegroundColor $FGColor -BackgroundColor $BGColor
                Start-Sleep -Milliseconds 25
                $Char++
            } until ($Char -eq $Length)
        } elseif ($Vertical -and $Time -and !$Rainbow) {
            do {
                $DisplayChar = $Object[$Char]
                Write-Host "$DisplayChar" -ForegroundColor $FGColor -BackgroundColor $BGColor
                Start-Sleep -Milliseconds $TimeIncrement
                $Char++
            } until ($Char -eq $Length)
        } elseif ($Vertical -and $Time -and $Rainbow) {
            $RainbowColorsInt = 0
            [int]$RainbowColorsCount = $RainbowColors.count
            do {
                if ($RainbowColorsInt -eq $RainbowColorsCount) {
                    $RainbowColorsInt = 0
                }
                $DisplayChar = $Object[$Char]
                Write-Host "$DisplayChar" -ForegroundColor $RainbowColors[$RainbowColorsInt] -BackgroundColor $BGColor
                Start-Sleep -Milliseconds $TimeIncrement
                $Char++
                $RainbowColorsInt++
            } until ($Char -eq $Length)
        } elseif ($Time -and !$Vertical -and !$Rainbow) {
            do {
                $DisplayChar = $Object[$Char]
                Write-Host -NoNewLine "$DisplayChar" -ForegroundColor $FGColor -BackgroundColor $BGColor
                Start-Sleep -Milliseconds $TimeIncrement
                $Char++
            } until ($Char -eq $Length)
        } elseif ($Time -and $Rainbow -and !$Vertical) {
            $RainbowColorsInt = 0
            [int]$RainbowColorsCount = $RainbowColors.count
            do {
                if ($RainbowColorsInt -eq $RainbowColorsCount) {
                    $RainbowColorsInt = 0
                }
                $DisplayChar = $Object[$Char]
                Write-Host -NoNewLine "$DisplayChar" -ForegroundColor $RainbowColors[$RainbowColorsInt] -BackgroundColor $BGColor
                Start-Sleep -Milliseconds $TimeIncrement
                $Char++
                $RainbowColorsInt++
            } until ($Char -eq $Length)
        } elseif ($Rainbow -and !$Time -and !$Vertical) {
            $RainbowColorsInt = 0
            [int]$RainbowColorsCount = $RainbowColors.count
            do {
                if ($RainbowColorsInt -eq $RainbowColorsCount) {
                    $RainbowColorsInt = 0
                }
                $DisplayChar = $Object[$Char]
                Write-Host -NoNewLine "$DisplayChar" -ForegroundColor $RainbowColors[$RainbowColorsInt] -BackgroundColor $BGColor
                Start-Sleep -Milliseconds 25
                $Char++
                $RainbowColorsInt++
            } until ($Char -eq $Length)
        } elseif ($Rainbow -and $Vertical -and !$Time) {
            $RainbowColorsInt = 0
            [int]$RainbowColorsCount = $RainbowColors.count
            do {
                if ($RainbowColorsInt -eq $RainbowColorsCount) {
                    $RainbowColorsInt = 0
                }
                $DisplayChar = $Object[$Char]
                Write-Host "$DisplayChar" -ForegroundColor $RainbowColors[$RainbowColorsInt] -BackgroundColor $BGColor
                Start-Sleep -Milliseconds 25
                $Char++
                $RainbowColorsInt++
            } until ($Char -eq $Length)
        } else {
            do {
                $DisplayChar = $Object[$Char]
                Write-Host -NoNewLine "$DisplayChar" -ForegroundColor $FGColor -BackgroundColor $BGColor
                Start-Sleep -Milliseconds 25
                $Char++
            } until ($Char -eq $Length)
        }
    }
    END {
        # This is the end, my friend.
    }
}

Trap {
    Write-Host "$(Get-Date) Unexpected error occurred: $($_.Exception.Message)" -ForegroundColor Magenta -BackgroundColor Black
    $ErrorMessage = "$(Get-Date) Unexpected error occurred: $($_.Exception.Message)"
    Add-Content -Path $ScriptLogPath -Value $ErrorMessage
    Write-Host "Exception name: $($_.Exception.GetType().FullName)" -ForegroundColor Magenta -BackgroundColor Black
    $ErrorException = "Exception name: $($_.Exception.GetType().FullName)"
    Add-Content -Path $ScriptLogPath -Value $ErrorException
    Write-Host "Line number: $($_.InvocationInfo.ScriptLineNumber)" -ForegroundColor Magenta -BackgroundColor Black
    $ErrorLineNumber = "Line number: $($_.InvocationInfo.ScriptLineNumber)"
    Add-Content -Path $ScriptLogPath -Value $ErrorLineNumber
    throw # terminates entire script
    # break # stop code execution for current loop
    # continue # resume code execution
}

#region Graphic and Animation
$Graphic
$String1 = "Script Name: $ScriptName"
Write-Animation "$String1" -FGColor White -BGColor Blue
Write-Host ""
$String2 = "Author: $Author"
Write-Animation "$String2" -FGColor White -BGColor Blue
Write-Host ""
$String3 = "Version: $Version"
Write-Animation "$String3" -FGColor White -BGColor Blue
Write-Host ""
$String4 = "Last Modified: $LastModified"
Write-Animation "$String4" -FGColor White -BGColor Blue
Write-Host ""
$String5 = "Current Directory: $CurrentDir"
Write-Animation "$String5" -FGColor White -BGColor Blue
Write-Host ""
Start-Sleep 1
$VerbosePreference = "Continue"
Write-Host "Verbose Preference: " -NoNewLine -BackgroundColor Black -ForegroundColor Magenta
Write-Host "$VerbosePreference`n" -NoNewLine -BackgroundColor Black -ForegroundColor Yellow
Write-Host "ErrorAction Preference: " -NoNewLine -BackgroundColor Black -ForegroundColor Magenta
Write-Host "$ErrorActionPreference`n" -NoNewLine -BackgroundColor Black -ForegroundColor Yellow
Write-Host "Warning Preference: " -NoNewLine -BackgroundColor Black -ForegroundColor Magenta
Write-Host "$WarningPreference`n" -NoNewLine -BackgroundColor Black -ForegroundColor Yellow
Write-Host "ErrorView Preference: " -NoNewLine -BackgroundColor Black -ForegroundColor Magenta
Write-Host "$ErrorView`n" -NoNewLine -BackgroundColor Black -ForegroundColor Yellow
Write-Host "Confirm Preference: " -NoNewLine -BackgroundColor Black -ForegroundColor Magenta
Write-Host "$ConfirmPreference`n" -NoNewLine -BackgroundColor Black -ForegroundColor Yellow
$ExecutionPolicy = Get-ExecutionPolicy
Write-Host "Execution Policy: " -NoNewLine -BackgroundColor Black -ForegroundColor Magenta
Write-Host "$ExecutionPolicy`n" -NoNewLine -BackgroundColor Black -ForegroundColor Yellow
#endregion

# Print script start time and add log entry
Write-Log "Script $ScriptName started."
$StartTime = Get-Date

# Prompt for vCenter to connect to
$vCenter = Read-Host "`nEnter FQDN of vCenter to connect to"
if ($vCenter -like "*prodvcname1*" -or $vCenter -like "*prodvcname2*") {
    $Warning = Read-Host "WARNING: You are connecting to a production vCenter. Enter 'y' to continue, or anything else to abort."
    if ($Warning -eq 'y') {} else {
        Write-Log "Aborting script." -Level Error
        throw
    }
}
if (Connect-VIServer $vCenter) {
    Write-Log "Established connection to vCenter $vCenter"
} else {
    Write-Log "Failed to establish connection to vCenter $vCenter"
    throw
}
# Show contents of input file, allow user to make changes until 'y' is input
# Define input file path
$InputFilePath = "C:\scripts\karwosm\ESXiHostList.txt"
# Show contents of the ESXi host input list, allow user to make changes until 'y' is entered
do {
    Write-Host "`nPlease confirm that the text file located at '$InputFilePath' contains a full list of the hosts on which to change the root password (FQDN), one per line. They must all be located in the connected vCenter: $vCenter`nCurrent list contents are displayed below:" @MattyIce
    Get-Content $InputFilePath
    $Answer1 = Read-Host "`nIf the above list is correct, enter 'y' to continue. Otherwise, update the file and enter 'n' to show file contents again."
} until ($Answer1 -eq "y")
# Set input file variable
$InputFile = Get-Content $InputFilePath

############
### code ###
############

# Variables to be passed into the foreach job creation block must be in both the param() block and the $JobParams ArgumentList
# $Server and $SessionId must always be present for connecting to a vCenter
foreach ($I in $InputFile) {
    $code = {
        param(
        [string]$Server,
        [string]$SessionId,
        [string]$I,
        [PSCredential]$Credential
        )
        Set-PowerCLIConfiguration -DisplayDeprecationWarnings $false -Confirm:$false | Out-Null
        Connect-VIServer -Server $Server -Session $SessionId
        ############
        ### code ###
        ############
    }
    $JobName = "$I Job"
    $JobParams = @{
        ScriptBlock = $code
        ArgumentList = $global:DefaultVIServer.Name, $global:DefaultVIServer.SessionId, $I, $Credential
        Name = $JobName
    }
    Write-Log "Creating job: $JobName"
    $j = Start-Job @JobParams
    Start-Sleep 5
}

Receive-Job -Job $j -Wait

# Print script end time and add log entry
$ElapsedTime = (Get-Date) - $StartTime
$TotalTime = "{0:HH:mm:ss}" -f ([datetime]$ElapsedTime.Ticks)
Write-Log "Script $ScriptName completed. Total run time: $TotalTime"
Write-Host "Log file located at $ScriptLogPath" @Green

<#
# Clean up
Disconnect-VIServer -Confirm:$false
Clear-Variable -Name * -ErrorAction SilentlyContinue
Get-PSSession | Remove-PSSession
#>