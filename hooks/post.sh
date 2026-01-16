#!/usr/bin/env bash
set -e
# SECURITY: Never use eval, source, or command substitution with PB_* variables.
# User input flows through these env vars and could contain malicious content.
# Safe:   echo "$PB_INPUT"
# Unsafe: eval "$PB_INPUT" or $(echo $PB_INPUT)
echo "[post] saved prompt to $OUT_FILE"
