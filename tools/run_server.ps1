param(
    [Parameter(ParameterSetName = 'Path', Mandatory, Position = 0)]
    [SupportsWildcards()]
    [string[]] $Path
)

$ServerDir  = Split-Path -Path $Path -Parent
$ServerFile = Split-Path -Path $Path -Leaf

function SetCfg {
    $fileName = $args[0]
    $field    = $args[1]
    $value    = $args[2]

    $patFrom = "^\s*$($field)\s*=.*$"
    $patTo   = "$($field)=$($value)"

    $txt    = Get-Content -Path $fileName
    $newtxt = $txt -replace $patFrom, $patTo
    Set-Content -Path $fileName -Value $newtxt
}

function RunServer {
    java -Xms2G -Xmx4G -jar $args[0]
}

Push-Location $ServerDir

if (-not (Test-Path "eula.txt")) { # First time run (jar not extracted)
    Write-Host "Extracting and accepting license"
    RunServer $ServerFile
    SetCfg "eula.txt" "eula" "true"

    Write-Host "Config server properties"
    SetCfg "server.properties" "allow-flight" "true"
    SetCfg "server.properties" "gamemode"     "creative"
    # SetCfg "server.properties" "function-permission-level" "4"
}

RunServer $ServerFile

Pop-Location
