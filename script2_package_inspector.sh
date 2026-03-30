#!/bin/bash
# ============================================================
# Script 2: FOSS Package Inspector
# Author: Monosij Ray | Reg No: 24BAI10832
# Course: Open Source Software | OSS NGMC Capstone Project
# Description: Checks if a chosen open-source package is
#              installed, shows its version/license, and
#              prints a philosophy note using a case statement.
# ============================================================

# --- Define the package to inspect ---
# For this audit, we inspect 'git' — our chosen software
PACKAGE="git"

echo "================================================================"
echo "        FOSS Package Inspector                                  "
echo "================================================================"
echo ""
echo "  Checking package: $PACKAGE"
echo ""

# ============================================================
# Check if the package is installed using if-then-else
# Supports both RPM-based (rpm) and Debian-based (dpkg) systems
# ============================================================
if command -v rpm &>/dev/null && rpm -q "$PACKAGE" &>/dev/null; then
    # RPM-based system (Fedora, CentOS, RHEL)
    echo "  STATUS: $PACKAGE is INSTALLED (RPM-based system)"
    echo ""
    echo "  Package Details:"
    echo "  ----------------------------------------------------------------"
    rpm -qi "$PACKAGE" | grep -E "Version|License|Summary|URL" | \
        while IFS=: read -r KEY VAL; do
            printf "  %-12s: %s\n" "$KEY" "$VAL"
        done

elif command -v dpkg &>/dev/null && dpkg -l "$PACKAGE" 2>/dev/null | grep -q "^ii"; then
    # Debian-based system (Ubuntu, Debian)
    echo "  STATUS: $PACKAGE is INSTALLED (Debian-based system)"
    echo ""
    echo "  Package Details:"
    echo "  ----------------------------------------------------------------"
    dpkg -l "$PACKAGE" | grep "^ii" | awk '{printf "  Package : %s\n  Version : %s\n", $2, $3}'
    # Try to get more info from dpkg-query
    dpkg-query -W -f='  License  : See /usr/share/doc/${Package}/copyright\n  Summary  : ${Description}\n' "$PACKAGE" 2>/dev/null

elif command -v git &>/dev/null; then
    # Git is callable even if not in package manager (e.g. compiled from source)
    GIT_VERSION=$(git --version)
    echo "  STATUS: $PACKAGE is INSTALLED (found in PATH)"
    echo ""
    echo "  Package Details:"
    echo "  ----------------------------------------------------------------"
    echo "  Version  : $GIT_VERSION"
    echo "  License  : GPL v2"
    echo "  Summary  : Distributed version control system"

else
    # Package is NOT installed — print instructions
    echo "  STATUS: $PACKAGE is NOT INSTALLED"
    echo ""
    echo "  To install $PACKAGE, run one of the following:"
    echo "    RPM-based  : sudo dnf install $PACKAGE"
    echo "    Debian-based : sudo apt install $PACKAGE"
fi

echo ""
echo "================================================================"
echo "  OPEN SOURCE PHILOSOPHY NOTE"
echo "================================================================"
echo ""

# ============================================================
# Case statement: Print a philosophy note for each package
# This demonstrates the 'case' construct in bash
# ============================================================
case $PACKAGE in
    git)
        echo "  Git: Created out of necessity, this version control system"
        echo "  was developed after the withdrawal of BitKeeper’s free"
        echo "  license. Today, it serves as the foundation of modern"
        echo "  collaborative software development."
        ;;
    httpd | apache2)
        echo "  Apache: A cornerstone of the open web, this server software"
        echo "  demonstrated that community-driven projects could compete"
        echo "  with and surpass proprietary solutions."
        ;;
    mysql | mariadb)
        echo "  MySQL/MariaDB: Powering countless applications worldwide,"
        echo "  these systems highlight how open-source software can evolve"
        echo "  alongside sustainable business models."
        ;;
    vlc)
        echo "  VLC: Developed by students with a simple goal of media"
        echo "  streaming, it grew into a globally trusted tool through"
        echo "  community effort and open collaboration."
        ;;
    firefox)
        echo "  Firefox: Maintained by a nonprofit, this browser represents"
        echo "  a commitment to user privacy, openness, and a healthier web"
        echo "  ecosystem beyond commercial dominance."
        ;;
    python3 | python)
        echo "  Python: Guided by community proposals and discussion,"
        echo "  this language reflects how collective decision-making"
        echo "  shapes the evolution of open-source technology."
        ;;
    libreoffice)
        echo "  LibreOffice: Emerging from a community-led fork, it stands"
        echo "  as an example of how open-source projects can thrive when"
        echo "  aligned with shared values and independence."
        ;;
    *)
        echo "  $PACKAGE: Every open-source tool represents a decision to"
        echo "  share knowledge openly, contributing to a broader ecosystem"
        echo "  that benefits users and developers alike."
        ;;
esac

echo ""
echo "================================================================"