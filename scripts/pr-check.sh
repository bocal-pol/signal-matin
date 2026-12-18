#!/usr/bin/env bash
# Rejoue localement le workflow tests.yml sur le commit HEAD, dans un conteneur
# python:3.12 jetable : pytest (Chromium compris) puis pip-audit du lock.
set -euo pipefail
cd "$(dirname "$0")/.."
git -c core.autocrlf=false archive HEAD | docker run --rm -i python:3.12 sh -euc '
  mkdir /w && cd /w && tar -x
  pip install -q --root-user-action=ignore -e ".[dev]" pip-audit
  playwright install --with-deps chromium > /dev/null
  pytest -q
  pip-audit -r requirements.lock.txt
'
