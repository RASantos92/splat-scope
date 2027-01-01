# One-line installer for Splat Scope. Run it again to update.
#   powershell -NoExit -NoProfile -ExecutionPolicy Bypass -Command "irm https://raw.githubusercontent.com/RASantos92/splat-scope/main/install.ps1 | iex"
#
# It downloads the latest release from this repository into %LOCALAPPDATA%\SplatScope, checks that the
# game is properly signed, and puts a shortcut on the desktop and in the Start menu.

& {
    $ErrorActionPreference = 'Stop'
    $ProgressPreference = 'SilentlyContinue'
    $url = 'https://github.com/RASantos92/splat-scope/releases/latest/download/SplatScope.zip'
    $base = Join-Path $env:LOCALAPPDATA 'SplatScope'
    $zip = Join-Path $base 'SplatScope.zip'
    $new = Join-Path $base 'new'
    $app = Join-Path $base 'app'

    try {
        [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

        if (Get-Process SplatScope -ErrorAction SilentlyContinue) {
            throw 'Splat Scope is running. Close the game, then run this again.'
        }

        New-Item -ItemType Directory -Force $base | Out-Null
        Write-Host 'Downloading Splat Scope (about 150 MB)...'
        Invoke-WebRequest $url -OutFile $zip -UseBasicParsing

        Write-Host 'Unpacking...'
        if (Test-Path $new) { Remove-Item $new -Recurse -Force }
        Add-Type -AssemblyName System.IO.Compression.FileSystem
        [IO.Compression.ZipFile]::ExtractToDirectory($zip, $new)   # much faster than Expand-Archive
        Remove-Item $zip -Force

        # The old version stays in place until the new one has been checked.
        $signature = Get-AuthenticodeSignature (Join-Path $new 'SplatScope\SplatScope.exe')
        if ($signature.Status -ne 'Valid') { throw "The download is not properly signed ($($signature.Status)). Nothing was changed." }

        if (Test-Path $app) { Remove-Item $app -Recurse -Force }
        Move-Item (Join-Path $new 'SplatScope') $app
        Remove-Item $new -Recurse -Force

        $exe = Join-Path $app 'SplatScope.exe'
        $shell = New-Object -ComObject WScript.Shell
        foreach ($place in 'Desktop', 'Programs') {
            $link = $shell.CreateShortcut((Join-Path ([Environment]::GetFolderPath($place)) 'Splat Scope.lnk'))
            $link.TargetPath = $exe
            $link.WorkingDirectory = $app
            # Its own file, because Windows keeps showing the old icon of an exe that was replaced.
            $link.IconLocation = (Join-Path $app 'SplatScope.ico') + ',0'
            $link.Save()
        }

        $version = (Get-Content (Join-Path $app 'version.txt') -Raw).Trim()
        Write-Host ''
        Write-Host "Installed Splat Scope $version. Start it from the shortcut on your desktop." -ForegroundColor Green
    }
    catch {
        Write-Host ''
        Write-Host ('Could not install: ' + $_.Exception.Message) -ForegroundColor Red
    }
}
