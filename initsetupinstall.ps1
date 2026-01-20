# Define the list of applications to install
$apps = @(
#internet
    "Discord.Discord",
    "Mozilla.Firefox",
    "OpenWhisperSystems.Signal",
    "Spotify.Spotify",
    "WhatsApp.WhatsApp",
#utility
    "BleachBit.BleachBit"
    "Giorgiotani.Peazip"
    "Obsidian.Obsidian",
    "OBSProject.OBSStudio"
    "VSCodium.VSCodium",
#piracy
    "calibre.calibre"
    "qBittorrent.qBittorrent",
    "ExpressVPN.ExpressVPN",
    "nicotine+.nicotine+",
    "HakuNeko.HakuNeko"
#gaming
    "EpicGames.EpicGamesLauncher",
    "GOG.Galaxy",
    "Moonsworth.LunarClient",
    "Overwolf.CurseForge",
    "pizzaboxer.Bloxstrap",
    "ElectronicArts.EADesktop",
    "OpenRCT2.OpenRCT2",
    "OpenTTD.OpenTTD"
    "RamenSoftware.Windhawk",
    "Telegram.TelegramDesktop",
    "Valve.Steam")
# Loop through each app and install it if not already installed
foreach ($app in $apps) {
   if (-not (winget list | Select-String -Pattern $app)) {
       Write-Host "Installing $app..."
       winget install --id=$app --silent --accept-source-agreements --accept-package-agreements
   } else {
       Write-Host "$app is already installed."
   }
}
#show a textbox 
Add-Type -AssemblyName System.Windows.Forms
[System.Windows.Forms.MessageBox]::Show("Opening sites for you to download remaining programs with...")
Start-Sleep -s 1
#ACTUALLY launching the sites lol
Start-Process https://getmusicbee.com/downloads/<
Start-Sleep -s 1
Start-Process https://library-access.sk/
Start-Sleep -s 1
Start-Process https://vencord.dev/download/
Write-Output "Done."
exit