#!/bin/bash
# 사이트 미리보기 (WSL에서 실행). 주소: http://localhost:4000/MSE201/
cd "$(dirname "$0")" || exit 1
source ~/anaconda3/etc/profile.d/conda.sh
conda activate mse201
export BUNDLE_FROZEN=true BUNDLE_APP_CONFIG=$HOME/.bundle-mse201
exec bundle exec jekyll serve --host 127.0.0.1 --port 4000 --force_polling
