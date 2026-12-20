#!/bin/bash
# Runs every computer check cited in the paper; each output goes to <script>_output.txt.
set -e
cd "$(dirname "$0")"
echo "== tests/ref1d_tests.py"; python3 tests/ref1d_tests.py > tests/ref1d_tests_output.txt
echo "== tests/ref8_tests.py"; python3 tests/ref8_tests.py > tests/ref8_tests_output.txt
echo "== tests/verif_1c.py"; python3 tests/verif_1c.py > tests/verif_1c_output.txt
echo "== tests/verif_1d_scie.py"; python3 tests/verif_1d_scie.py > tests/verif_1d_scie_output.txt
echo "== tests/verif_piste1b.py"; python3 tests/verif_piste1b.py > tests/verif_piste1b_output.txt
