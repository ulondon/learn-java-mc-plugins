param(
    [Parameter(ParameterSetName = 'Path', Mandatory, Position = 0)]
    [string[]] $Path,
    [string]$Name = "MyPlugin"
)

$Root = "$Path\plugins\$Name"

function MkdirPlug {
    New-Item -ItemType Directory -Path "$Root\$($args[0])" -Force | Out-Null
}

function CpToPlug {
    Copy-Item -Path "plugin_files\$($args[0])" -Destination "$Root\$($args[1])"
}

Write-Host "Creating plugin folders"
MkdirPlug "src\main\java\project\listeners"
MkdirPlug "src\main\java\project\managers"
MkdirPlug "src\main\java\project\utils"
MkdirPlug "src\main\resources"
MkdirPlug "target"

Write-Host "Copying plugin files"
CpToPlug "pom.xml"             ""
CpToPlug "plugin.yml"          "src\main\resources"
CpToPlug "Tutorial.java"       "src\main\java\project"
CpToPlug "Utils.java"          "src\main\java\project\utils"
CpToPlug "PluginManager.java"  "src\main\java\project\managers"
CpToPlug "HelloPlayer.java"    "src\main\java\project\listeners"

Push-Location $Root
mvn clean package
Copy-Item -Path "target\*.jar" -Destination ..
Pop-Location

# |- plugins
#    |- PluginName
#       |- src
#       |  |- main
#       |     |- java
#       |     |  |- project
#       |     |     |- listeners
#       |     |     |  |- PlayerListener.java
#       |     |     |- managers
#       |     |     |  |- PluginManager.java
#       |     |     |- utils
#       |     |     |  |- Utils.java
#       |     |     |- Tutorial.java
#       |     |- resources
#       |        |- plugin.yml
#       |- target
#       |- pom.xml
