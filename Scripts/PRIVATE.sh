#!/bin/bash
# Issue #442: Xiaomi BE6500 (ESMT F50D1G41LB 64B-OOB SPI-NAND) 4-bit BCH ECC fix
set -euo pipefail

BE6500_DTS="./target/linux/qualcommbe/dts/ipq5312-be6500.dts"
if [ ! -f "$BE6500_DTS" ]; then
	echo "ERROR: $BE6500_DTS not found!" >&2
	exit 1
fi

if grep -q 'nand-ecc-strength = <8>;' "$BE6500_DTS"; then
	sed -i 's/nand-ecc-strength = <8>;/nand-ecc-strength = <4>;/' "$BE6500_DTS"
fi

if ! grep -q 'nand-ecc-strength = <4>;' "$BE6500_DTS"; then
	echo "ERROR: failed to verify nand-ecc-strength = <4>; in $BE6500_DTS" >&2
	exit 1
fi

echo "=== Issue #442 patch applied to $BE6500_DTS ==="
git diff "$BE6500_DTS" || true
