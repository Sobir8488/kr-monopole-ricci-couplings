#!/usr/bin/env bash
# Quick verification of the deposit (about 3 minutes on two cores).
# Run from the top folder: ./run_quick_checks.sh
set -euo pipefail
cd "$(dirname "$0")"
step() { echo; echo "== $1"; }
step "file integrity (SHA256SUMS)"
sha256sum -c SHA256SUMS --quiet && echo "all files match SHA256SUMS"
step "original archives (hashes and 410 manifest entries)"
python3 -I archives/verify_archives.py
step "unpack archives"
./prepare_archives.sh
step "Appendix C: second variation and the minimum"
(cd second_variation && python3 -I check_second_variation.py)
step "Theorem 4: interior bounds on F and l over all tubes of the 128 slabs"
(cd geometry && python3 -I interior_geom.py)
step "Theorem 3: summary of the 32 slab certificates of the xi2 branch"
(cd xi2_branch && python3 -I run_branch.py summary)
step "Theorems 2 and 5: inputs of the point certificates rebuilt symbolically"
(cd points && python3 -I regress_inputs.py)
echo; echo "QUICK CHECKS COMPLETED"
