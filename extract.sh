#!/bin/bash
# extract.sh
# Script to compile a codebase into a single text file for LLM context.

OUT_NAME="codebase_context.txt"

# Initialize or clear the output file
> "$OUT_NAME"

# Traverse the directory tree, pruning excluded directories to optimize execution
find . \
  -type d \( -name "node_modules" -o -name ".git" -o -name ".expo" -o -name ".pio" -o -name "__pycache__" -o -name "venv" -o -name ".venv" -o -name "dist" -o -name "build" -o -name "ios" -o -name "android" -o -name "assets" \) -prune \
  -o -type f -print | while IFS= read -r file; do

    # Extract the base name of the file
    filename=$(basename "$file")

    # Explicitly ignore the output file to prevent an infinite recursion loop
    if [ "$filename" = "$OUT_NAME" ]; then
        continue
    fi

    # Extract the file extension
    extension="${filename##*.}"
    include_file=false

    # Evaluate if the file lacks an extension or matches the permitted extensions list
    # Utilizing a native Bash 'case' statement for cross-platform POSIX compliance
    if [ "$filename" = "$extension" ]; then
        include_file=true
    else
        case "$extension" in
            py|js|ts|jsx|tsx|html|css|json|md|yml|yaml|ini|conf|txt|cpp|h|ino|c|properties|sh|ps1|bat|cmd|example)
                include_file=true
                ;;
        esac
    fi

    # Process and append the file if it passes the inclusion criteria
    if [ "$include_file" = true ]; then
        
        # Remove the './' prefix to ensure a clean relative path
        clean_path="${file#./}"

        # Append the formatted file header to the output
        printf "\n\n--- FILE: %s ---\n" "$clean_path" >> "$OUT_NAME"
        
        # Append the file content, gracefully suppressing errors for unreadable files
        cat "$file" >> "$OUT_NAME" 2>/dev/null
    fi

done

# Output a success notification to the console utilizing a green foreground color
printf "\e[32mCodebase successfully compiled into %s\e[0m\n" "$OUT_NAME"
