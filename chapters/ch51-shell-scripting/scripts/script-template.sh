#!/usr/bin/env bash
# script-template.sh — A well-structured Bash script template
# Chapter 51: Shell Scripting
#
# Usage: ./script-template.sh [options] <argument>
# Options:
#   -v, --verbose    Enable verbose output
#   -d, --dry-run    Show what would be done
#   -h, --help       Show this help message

set -euo pipefail
IFS=$'\n\t'

# ── Configuration ──
VERBOSE=false
DRY_RUN=false
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOG_FILE="/tmp/$(basename "$0" .sh).log"

# ── Functions ──
log() { echo "[$(date '+%Y-%m-%d %H:%M:%S')] $*" | tee -a "$LOG_FILE"; }
info() { log "INFO: $*"; }
warn() { log "WARN: $*" >&2; }
error() { log "ERROR: $*" >&2; exit 1; }
verbose() { $VERBOSE && log "DEBUG: $*" || true; }

usage() {
    sed -n '/^# Usage/,/^$/p' "$0" | sed 's/^# //'
    exit 0
}

cleanup() {
    # Called on EXIT — clean up temp files, etc.
    verbose "Cleaning up..."
}
trap cleanup EXIT

# ── Argument Parsing ──
while [[ $# -gt 0 ]]; do
    case "$1" in
        -v|--verbose) VERBOSE=true; shift ;;
        -d|--dry-run) DRY_RUN=true; shift ;;
        -h|--help) usage ;;
        -*) error "Unknown option: $1" ;;
        *) ARGS+=("$1"); shift ;;
    esac
done

# ── Main Logic ──
main() {
    info "Starting $(basename "$0")"
    verbose "Script directory: $SCRIPT_DIR"
    verbose "Arguments: ${ARGS[*]:-none}"

    if $DRY_RUN; then
        info "Dry run mode — no changes will be made"
    fi

    # Your logic here
    info "Done!"
}

main "$@"
