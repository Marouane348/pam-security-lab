#!/bin/bash

# PAM Security Audit Script

echo "================================="
echo "       PAM SECURITY AUDIT"
echo "================================="

echo ""
echo "[1] Current Date:"
date

echo ""
echo "[2] System Information:"
hostnamectl

echo ""
echo "[3] PAM Events:"
echo "---------------------------------"

journalctl -b --no-pager -o short-iso |
grep -Ei 'pam_access|pam-lab|pam_unix|authentication failure|access denied|permission denied' || true

echo ""
echo "================================="
echo "          AUDIT FINISHED"
echo "================================="
