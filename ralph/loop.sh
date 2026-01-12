#!/usr/bin/env bash
#
# Ralph Wiggum Loop for Nanocode
#
# A simple yet powerful autonomous development loop that leverages
# nanocode (minimal Claude CLI) for iterative feature implementation.
#
# Usage:
#   ./loop.sh plan    # Run planning mode
#   ./loop.sh build   # Run build mode (default)
#   ./loop.sh         # Run build mode
#
# Environment:
#   ANTHROPIC_API_KEY  - Required: Your Anthropic API key
#   RALPH_MAX_LOOPS    - Optional: Maximum iterations (default: unlimited)
#   RALPH_DELAY        - Optional: Delay between loops in seconds (default: 2)
#

set -euo pipefail

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Configuration
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="${SCRIPT_DIR}"
NANOCODE="${SCRIPT_DIR}/../nanocode.py"
MAX_LOOPS="${RALPH_MAX_LOOPS:-0}"  # 0 = unlimited
LOOP_DELAY="${RALPH_DELAY:-2}"

# Determine mode
MODE="${1:-build}"
if [[ "$MODE" != "plan" && "$MODE" != "build" ]]; then
    echo -e "${RED}Error: Invalid mode '$MODE'. Use 'plan' or 'build'.${NC}"
    exit 1
fi

PROMPT_FILE="${PROJECT_ROOT}/PROMPT_${MODE}.md"

# Validation
if [[ ! -f "$NANOCODE" ]]; then
    echo -e "${RED}Error: nanocode.py not found at $NANOCODE${NC}"
    exit 1
fi

if [[ -z "${ANTHROPIC_API_KEY:-}" ]]; then
    echo -e "${RED}Error: ANTHROPIC_API_KEY environment variable is required${NC}"
    exit 1
fi

if [[ ! -f "$PROMPT_FILE" ]]; then
    echo -e "${RED}Error: Prompt file not found at $PROMPT_FILE${NC}"
    exit 1
fi

# Banner
echo -e "${CYAN}"
echo "╔═══════════════════════════════════════════════════════════════╗"
echo "║                                                               ║"
echo "║   🧠 Ralph Wiggum Loop for Nanocode                          ║"
echo "║   \"I'm helping!\" - Ralph                                     ║"
echo "║                                                               ║"
echo "╠═══════════════════════════════════════════════════════════════╣"
echo "║   Mode: ${MODE^^}                                                  ║"
echo "║   Project: ${PROJECT_ROOT}                                    "
echo "╚═══════════════════════════════════════════════════════════════╝"
echo -e "${NC}"

# Initialize loop counter
loop_count=0

# Trap for graceful shutdown
trap 'echo -e "\n${YELLOW}Ralph says goodbye! Completed $loop_count iterations.${NC}"; exit 0' INT TERM

# Function to build the full prompt
build_prompt() {
    local prompt=""

    # Add the main mode prompt
    prompt+="$(cat "$PROMPT_FILE")"
    prompt+=$'\n\n'

    # Add AGENTS.md if it exists (operational learnings)
    if [[ -f "${PROJECT_ROOT}/AGENTS.md" ]]; then
        prompt+="---"$'\n'
        prompt+="# Operational Learnings (AGENTS.md)"$'\n\n'
        prompt+="$(cat "${PROJECT_ROOT}/AGENTS.md")"
        prompt+=$'\n\n'
    fi

    # Add IMPLEMENTATION_PLAN.md if it exists
    if [[ -f "${PROJECT_ROOT}/IMPLEMENTATION_PLAN.md" ]]; then
        prompt+="---"$'\n'
        prompt+="# Current Implementation Plan"$'\n\n'
        prompt+="$(cat "${PROJECT_ROOT}/IMPLEMENTATION_PLAN.md")"
        prompt+=$'\n\n'
    fi

    # Add all specs
    if [[ -d "${PROJECT_ROOT}/specs" ]]; then
        for spec_file in "${PROJECT_ROOT}/specs"/*.md; do
            if [[ -f "$spec_file" ]]; then
                local spec_name=$(basename "$spec_file")
                prompt+="---"$'\n'
                prompt+="# Specification: ${spec_name}"$'\n\n'
                prompt+="$(cat "$spec_file")"
                prompt+=$'\n\n'
            fi
        done
    fi

    echo "$prompt"
}

# Main loop
echo -e "${GREEN}Starting Ralph loop in ${MODE} mode...${NC}"
echo -e "${BLUE}Press Ctrl+C to stop${NC}"
echo ""

while true; do
    loop_count=$((loop_count + 1))

    # Check max loops
    if [[ $MAX_LOOPS -gt 0 && $loop_count -gt $MAX_LOOPS ]]; then
        echo -e "${YELLOW}Reached maximum loop count ($MAX_LOOPS). Exiting.${NC}"
        break
    fi

    echo -e "${CYAN}═══════════════════════════════════════════════════════════════${NC}"
    echo -e "${GREEN}Loop iteration #${loop_count} - $(date '+%Y-%m-%d %H:%M:%S')${NC}"
    echo -e "${CYAN}═══════════════════════════════════════════════════════════════${NC}"
    echo ""

    # Build and send prompt to nanocode
    cd "$PROJECT_ROOT"

    # Create a temporary file for the prompt
    PROMPT_CONTENT=$(build_prompt)

    # Run nanocode with the prompt piped in
    # Using a heredoc to pass the prompt
    echo "$PROMPT_CONTENT" | python3 "$NANOCODE" || {
        echo -e "${RED}Nanocode exited with error. Continuing...${NC}"
    }

    echo ""
    echo -e "${YELLOW}Loop iteration #${loop_count} completed.${NC}"
    echo -e "${BLUE}Waiting ${LOOP_DELAY} seconds before next iteration...${NC}"
    echo ""

    sleep "$LOOP_DELAY"
done

echo -e "${GREEN}Ralph completed $loop_count iterations. Goodbye!${NC}"
