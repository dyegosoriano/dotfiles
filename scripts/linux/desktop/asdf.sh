#!/bin/bash

set -Eeuo pipefail

ASDF_DIR="$HOME/.asdf"

if ! command -v asdf &> /dev/null; then
  git clone https://github.com/asdf-vm/asdf.git "$ASDF_DIR" --branch v0.12.0
fi

. "$ASDF_DIR/asdf.sh"

asdf plugin add cloudflared https://github.com/threkk/asdf-cloudflared.git && asdf install cloudflared latest && asdf set cloudflared latest # Instala CloudFlared
asdf plugin add ollama https://github.com/virtualstaticvoid/asdf-ollama.git && asdf install ollama latest && asdf set ollama latest          # Instala Ollama
asdf plugin add golang https://github.com/asdf-community/asdf-golang.git && asdf install golang latest && asdf set golang latest             # Instala GoLang
asdf plugin add awscli https://github.com/MetricMike/asdf-awscli.git && asdf install awscli latest && asdf set awscli latest                 # Instala AWS CLI
asdf plugin add nodejs https://github.com/asdf-vm/asdf-nodejs.git && asdf install nodejs latest && asdf set nodejs latest                    # Instala NodeJS
asdf plugin add deno https://github.com/asdf-community/asdf-deno.git && asdf install deno latest && asdf set deno latest                     # Instala Deno
asdf plugin add rust https://github.com/asdf-community/asdf-rust.git && asdf install rust latest && asdf set rust latest                     # Instala Rust
asdf plugin add ruby https://github.com/asdf-vm/asdf-ruby.git && asdf install ruby latest && asdf set ruby latest                            # Install Runy
asdf plugin add yarn https://github.com/twuni/asdf-yarn.git && asdf install yarn latest && asdf set yarn latest                              # Instala Yarn
asdf plugin add lua https://github.com/Stratus3D/asdf-lua.git && asdf install lua latest && asdf set lua latest                              # Instala Lua
asdf plugin add pnpm && asdf install pnpm latest && asdf set pnpm latest                                                                     # Instala PNPM
asdf plugin add python                                                                                                                       # Instala Python
