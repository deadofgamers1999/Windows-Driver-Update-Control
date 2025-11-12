# ===============================================
#   DRIVER UPDATE BLOCKER / DRIVER FRISSÍTÉS TILTÁS
#   Bilingual PowerShell Script (Magyar / English)
#   Works on Windows 10 / 11, UTF-8 encoded
# ===============================================

$regPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\DeviceInstall\Restrictions\DenyDeviceIDs"

function Ensure-Admin {
    $wid = [System.Security.Principal.WindowsIdentity]::GetCurrent()
    $wpr = New-Object System.Security.Principal.WindowsPrincipal($wid)
    if (-not $wpr.IsInRole([System.Security.Principal.WindowsBuiltinRole]::Administrator)) {
        Write-Host "Admin privileges required. Restarting as Administrator..."
        Start-Process powershell "-ExecutionPolicy Bypass -File `"$PSCommandPath`"" -Verb RunAs
        exit
    }
}

function Set-Language {
    Clear-Host
    Write-Host "========================================="
    Write-Host " Choose Language / Válassz nyelvet"
    Write-Host "========================================="
    Write-Host "1) English"
    Write-Host "2) Magyar"
    $langChoice = Read-Host "Select (1-2)"
    switch ($langChoice) {
        "1" { return "EN" }
        "2" { return "HU" }
        default { return "EN" }
    }
}

Ensure-Admin
$Lang = Set-Language

# --------------------------
# Text dictionary
# --------------------------
if ($Lang -eq "HU") {
    $TEXT = @{
        title = "DRIVER FRISSÍTÉS TILTÁS - SEGÉDSCRIPT"
        menu1 = "1) Hozzáadás (tiltás)"
        menu2 = "2) Törlés (engedélyezés)"
        menu3 = "3) Listázás"
        menu4 = "4) Kilépés"
        askChoice = "Válassz (1-4)"
        addPrompt = "Add meg a hardverazonosítót (pl. PCI\VEN_XXXX&DEV_YYYY...)"
        already = "❗ Ez az azonosító már tiltva van."
        added = "✅ Sikeresen hozzáadva:"
        update = "Frissítés (gpupdate)..."
        restart = "A változás érvényesítéséhez ajánlott az újraindítás."
        removePrompt = "Add meg a törlendő hardverazonosítót pontosan"
        notFound = "Nem találtam ilyen azonosítót."
        removed = "🗑️  Törölve:"
        listHeader = "Jelenlegi tiltott eszközazonosítók:"
        none = "(Nincsenek bejegyzések)"
        invalid = "Érvénytelen választás."
        exitMsg = "Kilépés..."
    }
} else {
    $TEXT = @{
        title = "DRIVER UPDATE BLOCKER - TOOL"
        menu1 = "1) Add (Block)"
        menu2 = "2) Remove (Unblock)"
        menu3 = "3) List"
        menu4 = "4) Exit"
        askChoice = "Choose (1-4)"
        addPrompt = "Enter hardware ID (e.g. PCI\VEN_XXXX&DEV_YYYY...)"
        already = "❗ This hardware ID is already blocked."
        added = "✅ Successfully added:"
        update = "Updating policy (gpupdate)..."
        restart = "Restart recommended for full effect."
        removePrompt = "Enter exact hardware ID to remove"
        notFound = "No matching ID found."
        removed = "🗑️  Removed:"
        listHeader = "Currently blocked hardware IDs:"
        none = "(No entries found)"
        invalid = "Invalid selection."
        exitMsg = "Goodbye!"
    }
}

function Show-Menu {
    Clear-Host
    Write-Host "======================================="
    Write-Host "   $($TEXT.title)"
    Write-Host "======================================="
    Write-Host ""
    Write-Host $TEXT.menu1
    Write-Host $TEXT.menu2
    Write-Host $TEXT.menu3
    Write-Host $TEXT.menu4
    Write-Host ""
}

$running = $true
while ($running) {
    Show-Menu
    $choice = Read-Host $TEXT.askChoice
    switch ($choice) {
        "1" {
            Clear-Host
            $hwid = Read-Host $TEXT.addPrompt
            if ([string]::IsNullOrWhiteSpace($hwid)) { continue }

            if (-not (Test-Path $regPath)) {
                New-Item -Path $regPath -Force | Out-Null
            }

            $existing = (Get-ItemProperty -Path $regPath -ErrorAction SilentlyContinue | Select-Object -Property * | Out-String)
            if ($existing -match [regex]::Escape($hwid)) {
                Write-Host "`n$($TEXT.already)" -ForegroundColor Yellow
            } else {
                $index = (Get-ItemProperty -Path $regPath -ErrorAction SilentlyContinue |
                          Get-Member -MemberType NoteProperty |
                          Measure-Object).Count + 1
                New-ItemProperty -Path $regPath -Name $index -PropertyType String -Value $hwid -Force | Out-Null
                Write-Host "`n$($TEXT.added)`n   $hwid" -ForegroundColor Green
                Write-Host "`n$($TEXT.update)"
                gpupdate /force | Out-Null
                Write-Host $TEXT.restart -ForegroundColor Cyan
            }
            Pause
        }

        "2" {
            Clear-Host
            $hwid = Read-Host $TEXT.removePrompt
            if ([string]::IsNullOrWhiteSpace($hwid)) { continue }

            if (-not (Test-Path $regPath)) {
                Write-Host "`n$($TEXT.none)" -ForegroundColor Yellow
                Pause; continue
            }

            $found = $false
            $props = (Get-ItemProperty -Path $regPath | Get-Member -MemberType NoteProperty | Select-Object -ExpandProperty Name) |
                     Where-Object { $_ -match '^\d+$' }

            foreach ($p in $props) {
                $val = (Get-ItemPropertyValue -Path $regPath -Name $p)
                if ($val -ieq $hwid) {
                    Remove-ItemProperty -Path $regPath -Name $p -Force
                    Write-Host "$($TEXT.removed) $val" -ForegroundColor Cyan
                    $found = $true
                }
            }

            if (-not $found) {
                Write-Host "`n$($TEXT.notFound)" -ForegroundColor Yellow
            } else {
                Write-Host "`n$($TEXT.update)"
                gpupdate /force | Out-Null
                Write-Host $TEXT.restart -ForegroundColor Cyan
            }
            Pause
        }

        "3" {
            Clear-Host
            Write-Host $TEXT.listHeader "`n"
            if (Test-Path $regPath) {
                Get-ItemProperty -Path $regPath | ForEach-Object {
                    $_.PSObject.Properties | Where-Object {$_.Name -match "^\d+$"} | ForEach-Object {
                        Write-Host "$($_.Name)  →  $($_.Value)" -ForegroundColor Green
                    }
                }
            } else {
                Write-Host $TEXT.none -ForegroundColor Yellow
            }
            Write-Host ""
            Pause
        }

        "4" {
            Write-Host "`n$($TEXT.exitMsg)" -ForegroundColor Cyan
            Start-Sleep -Seconds 1
            $running = $false
        }

        default {
            Write-Host $TEXT.invalid -ForegroundColor Red
            Pause
        }
    }
}

exit
