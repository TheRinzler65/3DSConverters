#!/bin/bash

cd "$(dirname "$0")"

# ============================================================================
# VERSION INFO
# ============================================================================
Version="v1.1"
ReleaseDate="2025-01-12"
BuildNumber="110"

printf "\033]0;3DS ROM Manager Suite ${Version}\007"

# ============================================================================
# TIMESTAMP GENERATION
# ============================================================================
Timestamp=$(date +"%Y%m%d_%H%M%S")

mkdir -p log

LogFile="log/operations_${Timestamp:0:8}.log"


# ============================================================================
# STATISTICS
# ============================================================================
totalSuccess=0
totalFailed=0
totalSkipped=0
sessionStartTime=$(date +"%T")
totalBytesProcessed=0
largestFile=0
largestFileName=""

# ============================================================================
# TOOL DETECTION
# ============================================================================
hasDecryptor=0
has3dsconv=0
hasZ3dsCompressor=0
hasCtrtool=0

[ -f "Batch CIA 3DS Decryptor.sh" ] && hasDecryptor=1
[ -f "bin/3dsconv" ] && has3dsconv=1
[ -f "bin/z3ds_compressor" ] && hasZ3dsCompressor=1
[ -f "bin/ctrtool" ] && hasCtrtool=1