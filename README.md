English:
===========================================
 DRIVER UPDATE BLOCKER - TOOL
===========================================

This PowerShell utility lets you block
Windows from automatically updating drivers
for specific hardware IDs.

Useful if:
- Windows keeps replacing a working driver
  (e.g. Realtek, NVIDIA, etc.) with a bad one.
- You want to keep a manually installed stable driver.

-------------------------------------------
🔧 HOW TO USE
-------------------------------------------

1️⃣  Enable the execution of your own (local) scripts:

   • Open PowerShell **as Administrator**
   • Then run:

       Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned

   • Press **Y** and then **ENTER**

   • After that, right-click on the file and select:
       **Run with PowerShell**

2️⃣  On startup, choose language:
    [1] English
    [2] Magyar (Hungarian)

3️⃣  Menu:
    1) Add (Block)
       - Before you can add, you need the **hardware ID** of the device.
         Here's how to find it:

         ► Press **Win + R**, type `devmgmt.msc` and press Enter to open **Device Manager**.  
         ► Find your device (for example under Sound, Display, or Network adapters).  
         ► Right-click it → **Properties** → **Details** tab.  
         ► Under **Property**, choose **Hardware Ids**.  
         ► Copy the **first line** (the longest one), for example:  
           `HDAUDIO\FUNC_01&VEN_10EC&DEV_0256&SUBSYS_104325E0`

       - Use that exact string in the script when adding.  
       - The script will add it to the registry and refresh Windows policy.

    2) Remove (Unblock)
       - Enter the same hardware ID to remove the block.

    3) List
       - Displays all currently blocked IDs.

    4) Exit
       - Closes the script.

-------------------------------------------
💡 NOTES
-------------------------------------------
- Changes take effect immediately after `gpupdate`,
  but a restart is recommended.
- You can add multiple IDs by repeating option 1.
- The script automatically creates missing registry keys.

-------------------------------------------
📁 TECH INFO
-------------------------------------------
File: blocker.ps1
Encoding: UTF-8 BOM
Privileges: Administrator required
Tested on: Windows 10 / 11 (64-bit)



Hungary:
===========================================
 DRIVER FRISSÍTÉS TILTÁS - SEGÉDSCRIPT
===========================================

Ez a PowerShell-alapú segédprogram lehetővé teszi,
hogy egy vagy több konkrét hardverazonosítóra (Hardware ID)
letiltsd a Windows automatikus driverfrissítéseit.

Hasznos, ha:
- egy adott illesztőprogramot (pl. Realtek, NVIDIA stb.)
  a Windows Update folyton lecserélne egy rosszabb verzióra,
- vagy kézzel telepített, stabilabb verziót szeretnél megtartani.

-------------------------------------------
🔧 HASZNÁLAT
-------------------------------------------

1️⃣  Engedélyezd a saját (helyi) szkriptek futtatását:

   • Nyisd meg a PowerShellt **adminisztrátorként**
   • Írd be:

       Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned

   • Majd nyomj **Y** és **ENTER**

   • Ezután jobb klikk a fájlra → **Futtatás PowerShellben**

2️⃣  Indításkor válassz nyelvet:
    [1] English
    [2] Magyar

3️⃣  Menü:
    1) Hozzáadás (tiltás)
       - Mielőtt hozzáadnád, szükséged van az eszköz **hardverazonosítójára**.
         Ezt így találod meg:

         ► Nyomd meg a **Win + R** billentyűt, írd be: `devmgmt.msc`, majd Enter → megnyílik az **Eszközkezelő**.  
         ► Keresd meg a kívánt eszközt (pl. Hang, Kijelzőadapterek vagy Hálózati adapterek alatt).  
         ► Jobb gomb → **Tulajdonságok** → **Részletek** fül.  
         ► A **Tulajdonság** listából válaszd: **Hardverazonosítók**.  
         ► Másold ki az **első sort** (ez a leghosszabb, legpontosabb azonosító), például:  
           `HDAUDIO\FUNC_01&VEN_10EC&DEV_0256&SUBSYS_104325E0`

       - Ezt az értéket add meg a scriptben, amikor tiltani szeretnéd.  
       - A program hozzáadja a registry-hez, majd frissíti a házirendet.

    2) Törlés (engedélyezés)
       - Add meg ugyanazt az azonosítót a tiltás eltávolításához.

    3) Listázás
       - Megjeleníti az összes jelenlegi tiltott azonosítót.

    4) Kilépés
       - Bezárja a programot.

-------------------------------------------
💡 TIPPEK
-------------------------------------------
- A változások azonnal életbe lépnek, de
  érdemes újraindítani a rendszert.
- Több azonosítót is hozzáadhatsz egymás után.
- A script automatikusan létrehozza a szükséges registry-kulcsokat.

-------------------------------------------
📁 TECHNIKAI ADATOK
-------------------------------------------
Fájl: blocker.ps1
Kódolás: UTF-8 BOM
Jogosultság: rendszergazda szükséges
Tesztelve: Windows 10 / 11 (64-bit)
