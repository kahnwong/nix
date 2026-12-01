#!/bin/bash

# coding agents
curl -fsSL https://antigravity.google/cli/install.sh | bash
curl -fsSL https://cli.kiro.dev/install | bash
curl -fsSL https://pi.dev/install.sh | sh

### pi plugins
curl -fsSL https://hypabolic.github.io/Hypa/install.sh | sh
pi install git:github.com/DietrichGebert/ponytail
pi install npm:context-mode
pi install npm:@hypabolic/pi-hypa
pi install npm:@juicesharp/rpiv-ask-user-question
pi install npm:@juicesharp/rpiv-todo
pi install npm:@pi-spice/prefer-modern-cli
pi install npm:pi-web-access
pi update --extensions

# tools
curl -fsSL https://install.microsandbox.dev | sh
curl -fsSL https://raw.githubusercontent.com/raine/workmux/main/scripts/install.sh | bash
curl -sSL https://usegitai.com/install.sh | bash
npx @colbymchenry/codegraph

curl -fsSL https://raw.githubusercontent.com/rtk-ai/rtk/refs/heads/master/install.sh | sh
rtk init -g --agent pi

# skills
if [ -d "$HOME/.agents" ]; then git -C "$HOME/.agents" pull; else git clone git@github.com:kahnwong/.agents.git "$HOME/.agents" --depth 1; fi
npx skills add JetBrains/go-modern-guidelines -g -a pi
npx skills add mattpocock/skills --skill grill-me -g -a pi
npx skills add superradcompany/skills -g -a pi
npx skills add JetBrains/go-modern-guidelines -g -a pi
npx skills add mattpocock/skills --skill grill-me -g -a pi
npx skills add superradcompany/skills -g -a pi

## web
#npx skills add GoogleChrome/modern-web-guidance -a pi
#npx skills add addyosmani/agent-skills --skill frontend-ui-engineering -a pi
#npx skills add addyosmani/agent-skills --skill code-simplification -a pi
#npx skills add addyosmani/agent-skills --skill security-and-hardening -a pi
#npx skills add addyosmani/agent-skills --skill performance-optimization -a pi

## android
#android skills add --all
