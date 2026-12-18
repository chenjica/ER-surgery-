#!/usr/bin/env bash
# 擋下可能含病人資料的檔案（Excel、CSV、回顧檔）。
set -euo pipefail
found=$(git ls-files | grep -Ei '\.(xlsx|xlsm|xls|csv)$|\.review\.(html|json)$' || true)
if [ -n "$found" ]; then
  echo "::error::repo 內發現可能含病人資料的檔案，請移除後再提交："
  echo "$found"
  exit 1
fi
echo "沒有發現 Excel、CSV 或回顧檔。"
