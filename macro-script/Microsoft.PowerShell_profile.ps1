# CUSTOM FUNCTIONS

function Mount-Haas {
# Mount Haas 5 or 6 user data folder to H:\
# CD to it

    [CmdletBinding()]
    param (
        [Parameter(Mandatory)]
        [string]$MachineNumber
    )

    $DriveLetter = "H"
    $FullDrive = "${DriveLetter}:"
    $NetworkPath = "\\HAAS-${MachineNumber}\User Data"

    # Move off H: if currently inside it so the drive isn't locked
    if ($PWD.Drive.Name -eq $DriveLetter) {
        Set-Location C:\
    }

    # Unconditionally remove any existing PSDrive and Windows network mapping
    Remove-PSDrive -Name $DriveLetter -Force -ErrorAction SilentlyContinue
    net use $FullDrive /delete /y 2>&1 | Out-Null

    try {
        New-PSDrive -Name $DriveLetter -PSProvider FileSystem -Root $NetworkPath -Persist -Scope Global -ErrorAction Stop | Out-Null
        Set-Location $FullDrive
        Write-Host "Connected to $NetworkPath on $FullDrive" -ForegroundColor Green
    }
    catch {
        Write-Error "Failed to connect to $NetworkPath. Details: $_"
    }
}

function Add-Macro {
# Mount Haas 5 or 6 user data folder to H:\
# CD to it
# Replace "T__ M06/M6" with "G65 P8000 A1. T__"
# For all programs in input folder

    [CmdletBinding()]
    param (
        [Parameter(Mandatory)]
        [string]$MachineNumber
    )

    $DriveLetter = "H"
    $FullDrive = "${DriveLetter}:"
    $NetworkPath = "\\HAAS-${MachineNumber}\User Data\Haas-${MachineNumber} input"

    # Move off H: if currently inside it so the drive isn't locked
    if ($PWD.Drive.Name -eq $DriveLetter) {
        Set-Location C:\
    }

    # Unconditionally remove any existing PSDrive and Windows network mapping
    Remove-PSDrive -Name $DriveLetter -Force -ErrorAction SilentlyContinue
    net use $FullDrive /delete /y 2>&1 | Out-Null

    try {
        New-PSDrive -Name $DriveLetter -PSProvider FileSystem -Root $NetworkPath -Persist -Scope Global -ErrorAction Stop | Out-Null
        Set-Location $FullDrive
        Write-Host "Connected to $NetworkPath on $FullDrive" -ForegroundColor Green
        python add-macro.py *.nc
    }
    catch {
        Write-Error "Failed to connect to $NetworkPath. Details: $_"
    }
}

# CREATE SHORTHAND ALIASES
Set-Alias haas Mount-Haas
Set-Alias addmacro Add-Macro
