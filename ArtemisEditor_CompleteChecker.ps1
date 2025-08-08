# Artemis Editor Simple Checker
# This script checks for all required files and folders for a Roblox script executor UI
# and creates them if missing (empty files without content)

# Set console colors for better visibility
$Host.UI.RawUI.BackgroundColor = "Black"
$Host.UI.RawUI.ForegroundColor = "White"
Clear-Host

# Get the project directory - either current directory or specified as parameter
param (
    [string]$ProjectDir = (Get-Location)
)

# Check if we're in the ArtemisEditor folder or its parent
$projectName = "ArtemisEditor"
if ((Split-Path -Leaf $ProjectDir) -ne $projectName) {
    $ProjectDir = Join-Path $ProjectDir $projectName
}

Write-Host "Checking Artemis Editor project at: $ProjectDir" -ForegroundColor Cyan
Write-Host "-----------------------------------------------------------------" -ForegroundColor Cyan

# Required folders
$requiredFolders = @(
    "",
    "Controls",
    "Models",
    "ViewModels",
    "Views",
    "Utilities",
    "Resources",
    "Themes",
    "Properties",
    "Services",
    "Controls\Editors",
    "Controls\Dialogs",
    "Controls\Panels",
    "Converters",
    "Commands",
    "Behaviors",
    "Assets\Icons",
    "Assets\Fonts"
)

# Required files (without content)
$requiredFiles = @(
    # Project Configuration
    "ArtemisEditor.csproj",
    "ArtemisEditor.sln",
    
    # App Definition
    "App.xaml",
    "App.xaml.cs",
    
    # Main Window
    "MainWindow.xaml",
    "MainWindow.xaml.cs",
    
    # Assembly Info
    "Properties\AssemblyInfo.cs",
    
    # Theme Resources
    "Themes\ColorResources.xaml",
    "Themes\GlassmorphismStyles.xaml",
    "Themes\ControlStyles.xaml",
    "Themes\TabControlStyles.xaml",
    
    # Editor Controls
    "Controls\Editors\CodeEditor.xaml",
    "Controls\Editors\CodeEditor.xaml.cs",
    "Controls\Editors\LuaHighlightingDefinition.xml",
    
    # Tab Management
    "Controls\TabItem.xaml",
    "Controls\TabItem.xaml.cs",
    "Controls\TabControl.xaml",
    "Controls\TabControl.xaml.cs",
    
    # File Browser
    "Controls\Panels\FileBrowserPanel.xaml",
    "Controls\Panels\FileBrowserPanel.xaml.cs",
    
    # Navigation Panel
    "Controls\Panels\NavigationPanel.xaml",
    "Controls\Panels\NavigationPanel.xaml.cs",
    
    # Status Bar
    "Controls\StatusBar.xaml",
    "Controls\StatusBar.xaml.cs",
    
    # Script Executor
    "Services\ScriptExecutor.cs",
    "Services\FileService.cs",
    "Services\SettingsService.cs",
    
    # Models
    "Models\ScriptModel.cs",
    "Models\TabItemModel.cs",
    "Models\FileItemModel.cs",
    "Models\UserProfileModel.cs",
    
    # ViewModels
    "ViewModels\ViewModelBase.cs",
    "ViewModels\MainViewModel.cs",
    "ViewModels\EditorViewModel.cs",
    "ViewModels\FileBrowserViewModel.cs",
    "ViewModels\SettingsViewModel.cs",
    
    # Commands
    "Commands\RelayCommand.cs",
    "Commands\ScriptCommands.cs",
    
    # Converters
    "Converters\BooleanToVisibilityConverter.cs",
    "Converters\ColorToBrushConverter.cs",
    
    # Utilities
    "Utilities\IconHelper.cs",
    "Utilities\FileUtility.cs",
    "Utilities\RobloxConnector.cs",
    
    # Settings View
    "Views\SettingsView.xaml",
    "Views\SettingsView.xaml.cs",
    
    # Resources
    "Resources\artemis.ico"
)

# Check and create missing folders
Write-Host "Checking required folders..." -ForegroundColor Yellow
foreach ($folder in $requiredFolders) {
    $folderPath = if ($folder -eq "") { $ProjectDir } else { Join-Path $ProjectDir $folder }
    
    if (!(Test-Path $folderPath)) {
        Write-Host "  Creating folder: $folder" -ForegroundColor Green
        New-Item -Path $folderPath -ItemType Directory -Force | Out-Null
    } else {
        Write-Host "  Folder exists: $folder" -ForegroundColor Gray
    }
}

# Check and create missing files
Write-Host "`nChecking required files..." -ForegroundColor Yellow
foreach ($file in $requiredFiles) {
    $filePath = Join-Path $ProjectDir $file
    
    if (Test-Path $filePath) {
        Write-Host "  File exists: $file" -ForegroundColor Gray
    } else {
        Write-Host "  Creating empty file: $file" -ForegroundColor Green
        $fileDir = Split-Path -Parent $filePath
        
        # Ensure directory exists again (just to be safe)
        if (!(Test-Path $fileDir)) {
            New-Item -Path $fileDir -ItemType Directory -Force | Out-Null
        }
        
        # Create empty file
        New-Item -Path $filePath -ItemType File -Force | Out-Null
    }
}

Write-Host "`nArtemis Editor structure check completed!" -ForegroundColor Cyan
Write-Host "All required folders and files have been verified or created." -ForegroundColor Cyan
Write-Host "`nNote: Files were created empty. You will need to add appropriate content to each file." -ForegroundColor Yellow