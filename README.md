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

## ⚙️ Configuration (Customization)
You can easily customize the scripts by editing the variables at the top of the files:

* **Exclude Directories:** * *PowerShell:* Edit the `$excludeDirs` regex variable.
  * *Bash:* Modify the `-name` arguments in the `find` command.
* **Target Extensions:** Edit the list of allowed extensions inside the script (`.Extension -match` in PowerShell, or the `case` statement in Bash).
* **Output Name:** Change the `$outName` (PS) or `OUT_NAME` (Bash) variable to alter the generated file's name.