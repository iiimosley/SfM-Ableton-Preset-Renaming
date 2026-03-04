#!/bin/zsh

# Find all .adg files recursively and store in array
adg_files=("${(@f)$(find . -type f -name "*.adg")}")

# Color codes
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
MAGENTA='\033[0;35m'
GRAY='\033[0;90m'
NC='\033[0m' # No Color


#++++++++++++++++++++++++++++#
#        CONFIGURATION       #
#  ------------------------  #
#      Update as needed      #
#++++++++++++++++++++++++++++#
# Toggle output mode: 
#   1 - for detailed output; includes full paths, change details, headers, and colors
#   0 - for simple output; showing only new basename with original in parentheses if changed
DETAILED_VIEW=1

# Toggle write mode: 
#   1 - updates file name
#   0 - for dry run; only prints proposed changes
WRITE_MODE=0

# ============================================================================
# WRITE MODE CONFIRMATION
# ============================================================================
if [[ $WRITE_MODE -eq 1 ]]; then
    echo "${RED}WARNING: WRITE_MODE is enabled. This will rename files.${NC}"
    echo -n "Do you want to proceed? (y/N): "
    read -r response
    
    if [[ ! "$response" =~ ^[Yy]$ ]]; then
        echo "${YELLOW}Aborting. No files will be modified.${NC}"
        exit 0
    else
        echo "${GREEN}Proceeding with renaming...${NC}"
    fi
    echo ""
fi

# ============================================================================
# FILENAME PROCESSING 
# ============================================================================
# Process each file
for file in "${adg_files[@]}"; do
    basename="${file##*/}"
    dir_path="${file%/*}"
    
    # Initialize variables
    new_basename="$basename"
    new_path="$file"
    action="NOMATCH"
    
    # Pattern: "{Preset Name} - {Instrument Name} From Mars.adg"
    # Ensure there's actual content before the hyphen (non-empty preset name)
    if [[ "$basename" =~ ^(.+)\ -\ (.+\ From\ Mars\.adg)$ ]] && [[ -n "${match[1]//[[:space:]]/}" ]]; then
        preset_name="${match[1]}"
        instrument="${match[2]}"
        
        # Check if preset_name starts with a period followed by two digits (e.g., ".01 ")
        if [[ "$preset_name" =~ ^\.[0-9]{2}\ (.+)$ ]]; then
            preset_name="${match[1]}"
        # Check if preset_name starts with two digits followed by a period (e.g., "01. ")
        elif [[ "$preset_name" =~ ^[0-9]{2}\.\ (.+)$ ]]; then
            preset_name="${match[1]}"
        fi
        
        # Create new name: "{Instrument Name} From Mars - {Preset Name}.adg"
        new_basename="${instrument%.adg} - ${preset_name}.adg"
        new_path="${dir_path}/${new_basename}"
        
        # Determine action
        if [[ "$new_basename" == "$basename" ]]; then
            action="SKIP"
        else
            action="SWAP"
        fi
        
    # Check if basename contains "From Mars" anywhere (case insensitive)
    elif [[ "$basename" =~ [Ff]rom\ [Mm]ars ]]; then
        action="SKIP"
        
    else
        # Look for "From Mars" in the directory path
        # Split path into components and find first directory with "From Mars"
        IFS='/' read -rA path_parts <<< "$dir_path"
        instrument_dir=""
        
        for part in "${path_parts[@]}"; do
            if [[ "$part" == *" From Mars"* ]]; then
                instrument_dir="$part"
                break
            fi
        done
        
        if [[ -n "$instrument_dir" ]]; then
            # Check if basename already starts with the instrument name
            if [[ "$basename" == "${instrument_dir} -"* ]]; then
                action="SKIP"
            else
                # Create new name: "{Instrument Dir} - {Preset Name}.adg"
                new_basename="${instrument_dir} - ${basename}"
                new_path="${dir_path}/${new_basename}"
                action="PREPEND"
            fi
        else
            action="NOMATCH"
        fi
    fi
    
    # ============================================================================
    # PERFORM RENAME IF WRITE_MODE IS ENABLED
    # ============================================================================
    
    if [[ $WRITE_MODE -eq 1 ]] && [[ "$action" == "SWAP" || "$action" == "PREPEND" ]]; then
        if [[ -f "$file" ]] && [[ "$file" != "$new_path" ]]; then
            mv "$file" "$new_path"
            if [[ $? -eq 0 ]]; then
                # Rename successful
                :
            else
                echo "${RED}ERROR: Failed to rename${NC} $file"
            fi
        fi
    fi
    
    # ============================================================================
    # OUTPUT
    # ============================================================================
    
    if [[ $DETAILED_VIEW -eq 0 ]]; then
        # Simple output: print new basename with original if changed
        if [[ "$new_basename" != "$basename" ]]; then
            echo "$new_basename ${GRAY}(from: $basename)${NC}"
        else
            echo "$new_basename"
        fi
    else
        # Detailed output with colors and headers
        case "$action" in
            SKIP)
                echo "${YELLOW}SKIPPING:${NC} $file"
                echo ""
                ;;
            SWAP)
                echo "${GREEN}SWAP:${NC}"
                echo "  ${YELLOW}FROM:${NC} $file"
                echo "  ${BLUE}TO:${NC}   $new_path"
                echo ""
                ;;
            PREPEND)
                echo "${MAGENTA}PREPEND FROM PARENT:${NC}"
                echo "  ${YELLOW}FROM:${NC} $file"
                echo "  ${BLUE}TO:${NC}   $new_path"
                echo ""
                ;;
            NOMATCH)
                echo "${RED}NO MATCH:${NC} $file"
                echo ""
                ;;
        esac
    fi
done