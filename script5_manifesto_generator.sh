#!/bin/bash
# ============================================================
# Script 5: Open Source Manifesto Generator
# Author: Monosij Ray | Reg No: 24BAI10832
# Course: Open Source Software | OSS NGMC Capstone Project
# Description: Interactively asks the user three questions
#              and composes a personalised open-source
#              philosophy statement, saved to a .txt file.
# ============================================================

# ============================================================
# ALIAS CONCEPT (demonstrated via comment and function)
# In a real shell session, 'alias' creates shorthand commands.
# Example: alias gs='git status'
# Here we define a helper function — the function-as-alias pattern.
# ============================================================
print_divider() {
    echo "================================================================"
}

print_section() {
    echo ""
    echo "  --- $1 ---"
    echo ""
}

# ============================================================
# Welcome screen
# ============================================================
clear
print_divider
echo "        Open Source Manifesto Generator                        "
print_divider
echo ""
echo "  This script will generate a personalised open-source"
echo "  philosophy statement based on your answers."
echo "  Your manifesto will be saved as a .txt file."
echo ""
print_divider
echo ""

# ============================================================
# Interactive user input using 'read'
# The -p flag shows a prompt inline
# ============================================================
read -p "  1. Name one open-source tool you use every day: " TOOL
echo ""
read -p "  2. In one word, what does 'freedom' mean to you? " FREEDOM
echo ""
read -p "  3. Name one thing you would build and share freely: " BUILD
echo ""

# ============================================================
# Validate inputs — ensure user actually entered something
# ============================================================
if [ -z "$TOOL" ] || [ -z "$FREEDOM" ] || [ -z "$BUILD" ]; then
    echo "  ERROR: Please answer all three questions."
    echo "  Run the script again and fill in each response."
    exit 1
fi

# ============================================================
# Date and output file setup
# ============================================================
DATE=$(date '+%d %B %Y')                     # e.g. 27 March 2026
TIME=$(date '+%H:%M')                        # e.g. 11:32
USERNAME=$(whoami)                           # Current Linux user
OUTPUT="manifesto_${USERNAME}.txt"           # Output filename

# ============================================================
# String concatenation: Build the manifesto paragraph
# Using echo with >> to append each line to the file
# > overwrites; >> appends
# ============================================================

# Start fresh — overwrite if file already exists
echo "OPEN SOURCE MANIFESTO" > "$OUTPUT"
echo "Generated on $DATE at $TIME by $USERNAME" >> "$OUTPUT"
echo "================================================================" >> "$OUTPUT"
echo "" >> "$OUTPUT"

# --- Compose the manifesto using the three user inputs ---
# Each echo >> adds a line to the file
cat <<EOF >> "$OUTPUT"
I am a student of open source, not only of its code but of the
principles that guide it. Every day, I depend on $TOOL — a system
created by individuals I may never meet, yet whose work continues
to influence my own. They chose to share their efforts openly,
asking only that this spirit be carried forward.

To me, freedom represents $FREEDOM. This is why open source holds
true significance: it is more than a licensing model; it reflects
a belief that knowledge becomes stronger when it is shared. Each
contribution, whether a fork, a pull request, or an issue, is a
reflection of collaboration built on trust.

In the future, I aim to create $BUILD and release it under an
open license. This intention comes from recognizing the work of
those who came before me. Just as the creators of $TOOL chose to
share their work, I intend to do the same.

This stands as my commitment to the open-source philosophy.

                                    — $USERNAME, $DATE
================================================================
EOF

# ============================================================
# Display results
# ============================================================
print_divider
echo "  Manifesto saved to: $OUTPUT"
print_divider
echo ""

# cat prints the saved file to screen for confirmation
cat "$OUTPUT"

echo ""
print_divider
echo "  Your manifesto has been saved. You can share it, commit it"
echo "  to a Git repository, or simply keep it as a reminder of"
echo "  why open source matters."
print_divider