# extract.ps1
# Script to compile a codebase into a single text file for LLM context.

# Define a regular expression pattern specifying directories to be excluded from the traversal to optimize performance
$excludeDirs = 'node_modules|.git|.expo|.pio|__pycache__|venv|.venv|dist|build|ios|android|assets'

# Specify the designated filename for the aggregated output
$outName = 'codebase_context.txt'

# Recursively traverse the current directory tree to retrieve all file objects
Get-ChildItem -Path . -Recurse -File | Where-Object { 
    # Filter out files residing within the excluded directories
    # and explicitly ignore the output file to prevent an infinite recursion loop
    $_.FullName -notmatch $excludeDirs -and $_.Name -ne $outName
} | Where-Object { 
    # Filter the remaining files based on a predefined list of permitted extensions,
    # ensuring inclusion of script files (sh, ps1, bat, cmd) and files lacking any extension
    $_.Extension -match '^\.(py|js|ts|jsx|tsx|html|css|json|md|yml|yaml|ini|conf|txt|cpp|h|ino|c|properties|sh|ps1|bat|cmd)$' -or $_.Extension -eq '' 
} | ForEach-Object { 
    # Generate a formatted header containing the clean relative file path
    "`n`n--- FILE: $($_.FullName.Replace($PWD.Path + '\', '')) ---`n"; 
    
    # Attempt to read and append the file content, gracefully suppressing any read-access errors
    try { Get-Content $_.FullName -ErrorAction SilentlyContinue } catch {} 
} | Out-File -Encoding utf8 $outName # Redirect the aggregated stream to the designated output file using UTF-8 encoding

# Output a success notification to the console utilizing a green foreground color
Write-Host "Codebase successfully compiled into $outName" -ForegroundColor Green