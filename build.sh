#!/bin/sh
# Regenera a fita (WAV+CAS) a partir do fonte BASIC.
# Uso: ./build.sh   (gera apontar-fogo-mc1000.wav/.cas nesta pasta)
set -e
cd "$(dirname "$0")"
python3 ferramentas/bas2tape.py apontar-fogo.bas --name FOGO --out apontar-fogo-mc1000
