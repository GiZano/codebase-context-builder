<div align="center">

# 🤖 LLM Codebase Extractor
### A Cross-Platform CLI Utility to compile your entire project into a single text file for AI Context.

![PowerShell](https://img.shields.io/badge/PowerShell-blue?style=for-the-badge&logo=powershell&logoColor=white)
![Bash](https://img.shields.io/badge/Bash-4EAA25?style=for-the-badge&logo=gnubash&logoColor=white)
![Dependencies](https://img.shields.io/badge/Dependencies-None-success?style=for-the-badge)

</div>

---

## 📖 About
When working with Large Language Models (LLMs) like ChatGPT, Claude, or local instances for code assistance, providing the full context of a project is crucial. This lightweight utility recursively scans your working directory, filters out irrelevant files (like `node_modules` or build artifacts), and concatenates the relevant source code into a single, clean `.txt` file ready to be uploaded or pasted into an AI prompt.

## ✨ Features
* **Cross-Platform:** Includes native scripts for Windows (PowerShell) and macOS/Linux (Bash).
* **Smart Filtering:** Automatically excludes heavy and irrelevant directories (`.git`, `node_modules`, `__pycache__`, `venv`, `build`, etc.) to optimize performance.
* **Targeted Extensions:** Only extracts readable source code files (`.py`, `.js`, `.cpp`, `.json`, `.sh`, etc.), including files without extensions (e.g., `Dockerfile`, `LICENSE`).
* **Clean Formatting:** Injects clear file path headers before the content of each file to help the AI understand the project structure.
* **Error Resilience:** Gracefully suppresses read-access errors for unreadable files.
* **Zero Dependencies:** Runs natively on your OS without external packages.

---

## 🚀 Usage

1.  Download or clone this repository.
2.  Place the extraction script (`extract.ps1` for Windows, `extract.sh` for Mac/Linux) in the root directory of your target project.

### 🍎/🐧 macOS & Linux (Bash)
Open your terminal and make the script executable (only needed once), then run it:

```bash
chmod +x extract.sh
./extract.sh
```

### 🪟 Windows (PowerShell)
Open a PowerShell terminal in the target directory and run:

```powershell
.\extract.ps1
```

**Result:** A new file named `codebase_context.txt` will be generated in the same directory, containing your entire filtered codebase.

---

## 🌍 Global Command Setup (Optional)
Here is how to configure the tool once and for all as a global command on your system. We'll use the command name `extract-codebase`, but you can change it to whatever you prefer.

### 🪟 Windows (PowerShell)
The cleanest solution on Windows is to add the script as a "Function" in your PowerShell Profile, which loads automatically every time you open a terminal.

1. **Open (or create) your PowerShell Profile:**
   Copy and paste this command into your terminal to create the profile file (if it doesn't exist) and open it with Notepad:
   ```powershell
   if (!(Test-Path -Path $PROFILE)) { New-Item -ItemType File -Path $PROFILE -Force }; notepad $PROFILE
   ```

2. **Paste the function:**
   In the text file that opens, paste the following code block (it's the same script, but wrapped in a global function):
   ```powershell
   function extract-codebase {
       $excludeDirs = 'node_modules|.git|.expo|.pio|__pycache__|venv|.venv|dist|build|ios|android|assets'
       $outName = 'codebase_context.txt'

       Get-ChildItem -Path . -Recurse -File | Where-Object { 
           $_.FullName -notmatch $excludeDirs -and $_.Name -ne $outName
       } | Where-Object { 
           $_.Extension -match '^\.(py|js|ts|jsx|tsx|html|css|json|md|yml|yaml|ini|conf|txt|cpp|h|ino|c|properties|sh|ps1|bat|cmd)$' -or $_.Extension -eq '' 
       } | ForEach-Object { 
           "`n`n--- FILE: $($_.FullName.Replace($PWD.Path + '\', '')) ---`n"; 
           try { Get-Content $_.FullName -ErrorAction SilentlyContinue } catch {} 
       } | Out-File -Encoding utf8 $outName

       Write-Host "Codebase successfully compiled into $outName" -ForegroundColor Green
   }
   ```

3. **Save and reload:**
   Save the file in Notepad, close it, and type the following in your terminal to apply the changes:
   ```powershell
   . $PROFILE
   ```
   
✅ **Done!** Now, inside any project directory, you can just open PowerShell and type `extract-codebase`.

### 🍎/🐧 macOS & Linux (Bash/Zsh)
On Unix systems, the standard method is to place the script in a designated directory that the system always checks for executables, typically `/usr/local/bin`.

1. **Move the script to the global bin folder:**
   Assuming you have the `extract.sh` file in your current directory, rename it to `extract-codebase` (removing the `.sh` extension makes it feel like a native system command) and move it to the system binaries folder:
   ```bash
   sudo mv extract.sh /usr/local/bin/extract-codebase
   ```
   *(You will be prompted for your password since you are modifying a system directory).*

2. **Ensure it is executable:**
   If you haven't already, grant execution permissions to the new global command:
   ```bash
   sudo chmod +x /usr/local/bin/extract-codebase
   ```
   
✅ **Done!** Now you can type `extract-codebase` from any directory in your terminal to instantly generate your codebase context.

---

## ⚙️ Configuration (Customization)
You can easily customize the scripts by editing the variables at the top of the files (or inside your PowerShell profile function):

* **Exclude Directories:** * *PowerShell:* Edit the `$excludeDirs` regex variable.
  * *Bash:* Modify the `-name` arguments in the `find` command.
* **Target Extensions:** Edit the list of allowed extensions inside the script (`.Extension -match` in PowerShell, or the `case` statement in Bash).
* **Output Name:** Change the `$outName` (PS) or `OUT_NAME` (Bash) variable to alter the generated file's name.