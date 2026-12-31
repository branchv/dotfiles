# shellcheck shell=bash
#
# Fetch all secrets from 1Password

# Login
debug "Signing in to 1Password"
eval "$(op signin)"

debug "Fetching credentials"
export PATH="${PATH+$PATH:}/Applications/OrbStack.app/Contents/MacOS/xbin"
op read op://personal/docker/token | docker login --username branchv --password-stdin
op read op://personal/github/token | GH_CONFIG_DIR=~/.local/state/gh gh auth login --with-token
op read op://personal/github/token | xargs printf "protocol=https\nhost=github.com\nusername=branchv\npassword=%s\n" | git credential approve
op read op://personal/pypi/token | UV_PREVIEW=1 uv auth login upload.pypi.org --token -
