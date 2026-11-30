export PROTON_PASS_PERSONAL_ACCESS_TOKEN="$(cat /home/archbtw/.ssh-pat)"
export SSH_AUTH_SOCK=/home/archbtw/.ssh/proton-pass-agent.sock

export EDITOR=nvim
export POWERSHELL_TELEMETRY_OPTOUT=1
export DOTNET_CLI_TELEMETRY_OPTOUT=1
export DOTNET_ROOT="$HOME/.dotnet"
export WORKFLOW_DIR=~/Programming/personal/workflow
export XDG_SCREENSHOTS_DIR=~/Pictures/screenshots

export PATH="$PATH:$HOME/.local/bin:$WORKFLOW_DIR/git/custom commands:$HOME/.dotnet/tools"

export NVM_DIR="$([ -z "${XDG_CONFIG_HOME-}" ] && printf %s "${HOME}/.nvm" || printf %s "${XDG_CONFIG_HOME}/nvm")"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh" # This loads nvm
