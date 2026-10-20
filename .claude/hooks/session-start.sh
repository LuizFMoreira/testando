#!/bin/bash
# Instala o Flutter e prepara o projeto atividade/ nas sessões do Claude Code na nuvem.
set -euo pipefail

if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

FLUTTER_VERSION="3.47.6"
FLUTTER_HOME="$HOME/flutter"

# git (usado pelo Flutter) recusa repositórios de outro dono quando roda como root
git config --global --add safe.directory '*'

if [ ! -x "$FLUTTER_HOME/bin/flutter" ]; then
  curl -sSfL "https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_${FLUTTER_VERSION}-stable.tar.xz" \
    | tar -xJ -C "$HOME"
fi

export PATH="$FLUTTER_HOME/bin:$PATH"
if [ -n "${CLAUDE_ENV_FILE:-}" ]; then
  echo "export PATH=\"$FLUTTER_HOME/bin:\$PATH\"" >> "$CLAUDE_ENV_FILE"
fi

flutter config --no-analytics > /dev/null
flutter --version > /dev/null

cd "$CLAUDE_PROJECT_DIR/atividade"
flutter pub get
