#!/bin/bash
# ============================================================
# Literature-to-Paper Pipeline Initialization Script
# ============================================================
# This script sets up the working environment for the
# Literature-to-Paper pipeline.
#
# Usage: bash scripts/init-pipeline.sh [working_directory]
# ============================================================

set -euo pipefail

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

WORK_DIR="${1:-.}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${BLUE}  Literature-to-Paper Pipeline Initialization ${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""

# ---- Check dependencies ----
echo -e "${YELLOW}[1/5] Checking dependencies...${NC}"

# Check for pdf-to-markdown
if command -v pdf-to-markdown &> /dev/null; then
    echo -e "  ${GREEN}✓${NC} pdf-to-markdown found"
elif [ -d "../pdf-to-markdown" ]; then
    echo -e "  ${GREEN}✓${NC} pdf-to-markdown directory found (../pdf-to-markdown)"
elif [ -d "${HOME}/pdf-to-markdown" ]; then
    echo -e "  ${GREEN}✓${NC} pdf-to-markdown directory found (~/pdf-to-markdown)"
else
    echo -e "  ${YELLOW}⚠ pdf-to-markdown not found${NC}"
    echo -e "  ${YELLOW}  Install from: https://github.com/SCmzlyyy/pdf-to-markdown${NC}"
    echo -e "  ${YELLOW}  Or: git clone https://github.com/SCmzlyyy/pdf-to-markdown.git${NC}"
fi

# Check for git
if command -v git &> /dev/null; then
    echo -e "  ${GREEN}✓${NC} git found"
else
    echo -e "  ${RED}✗ git not found (recommended for version control)${NC}"
fi

echo ""

# ---- Create working directory structure ----
echo -e "${YELLOW}[2/5] Creating pipeline directory structure...${NC}"

mkdir -p "${WORK_DIR}/pipeline/01_raw"        # Original input files (PDF + Markdown)
mkdir -p "${WORK_DIR}/pipeline/02_corpus"      # Normalized Markdown corpus
mkdir -p "${WORK_DIR}/pipeline/03_synthesis"   # Cross-paper synthesis outputs
mkdir -p "${WORK_DIR}/pipeline/04_gaps"        # Gap analysis outputs
mkdir -p "${WORK_DIR}/pipeline/05_innovations" # Innovation engine outputs
mkdir -p "${WORK_DIR}/pipeline/06_directions"  # Research direction outputs
mkdir -p "${WORK_DIR}/pipeline/07_manuscript"  # Paper drafts

echo -e "  ${GREEN}✓${NC} Created pipeline directory structure"
echo ""

# ---- Housekeeping ----
echo -e "${YELLOW}[3/5] Creating auxiliary files...${NC}"
touch "${WORK_DIR}/pipeline/.gitkeep"
echo -e "  ${GREEN}✓${NC} Pipeline ready"
echo ""

# ---- Summary ----
echo -e "${YELLOW}[4/5] Pipeline structure summary...${NC}"
echo ""
echo -e "  ${WORK_DIR}/pipeline/"
echo -e "  ├── 01_raw/           ${GREEN}←${NC} Put your PDF and Markdown files here"
echo -e "  ├── 02_corpus/        ${GREEN}←${NC} Normalized Markdown corpus (auto)"
echo -e "  ├── 03_synthesis/     ${GREEN}←${NC} Cross-paper synthesis outputs"
echo -e "  ├── 04_gaps/          ${GREEN}←${NC} Gap analysis results"
echo -e "  ├── 05_innovations/   ${GREEN}←${NC} Innovation engine outputs"
echo -e "  ├── 06_directions/    ${GREEN}←${NC} Research direction proposals"
echo -e "  └── 07_manuscript/    ${GREEN}←${NC} Manuscript drafts"
echo ""

# ---- Ready ----
echo -e "${YELLOW}[5/5] Final instructions...${NC}"
echo ""
echo -e "  ${GREEN}✅ Pipeline initialized!${NC}"
echo ""
echo -e "  Next steps:"
echo -e "  1. Place your papers in: ${WORK_DIR}/pipeline/01_raw/"
echo -e "  2. Run Claude Code and invoke: /literature-to-paper"
echo -e "  3. Or use the skill directly:"
echo -e "     'Process these papers in literature-driven mode'"
echo ""
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
