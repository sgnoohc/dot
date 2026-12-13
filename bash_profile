# ~/.bash_profile -> ~/dot/bash_profile
#
# Read by LOGIN bash shells only: macOS terminals (Terminal, iTerm, Rex) and
# ssh logins on Linux. Interactive non-login shells read ~/.bashrc directly.
#
# Keep this file thin and portable (macOS + Linux):
#   1. environment / PATH setup that should happen once per login
#   2. per-machine extras from ~/.bash_profile.local (NOT in git)
#   3. hand off to ~/.bashrc for everything interactive (aliases, prompt, jv)

# --- Homebrew (macOS: Apple Silicon first, then Intel; Linuxbrew) -----------
for _brew in /opt/homebrew/bin/brew /usr/local/bin/brew \
             /home/linuxbrew/.linuxbrew/bin/brew; do
  if [ -x "$_brew" ]; then
    eval "$("$_brew" shellenv bash)"
    break
  fi
done
unset _brew

# --- chruby (only if installed; pinned Ruby only if that version exists) ----
for _chruby in "${HOMEBREW_PREFIX:-/nonexistent}/opt/chruby/share/chruby" \
               /usr/local/share/chruby /usr/share/chruby; do
  if [ -f "$_chruby/chruby.sh" ]; then
    . "$_chruby/chruby.sh"
    . "$_chruby/auto.sh"
    [ -d "$HOME/.rubies/ruby-3.4.1" ] && chruby ruby-3.4.1
    break
  fi
done
unset _chruby

# --- Per-machine extras (conda init, cluster modules, secrets...) ----------
# Anything that only makes sense on ONE machine goes here, not in git.
[ -f "$HOME/.bash_profile.local" ] && . "$HOME/.bash_profile.local"

# --- Interactive config ------------------------------------------------------
# Only for interactive shells, so `bash -l -c cmd` / scp / rsync stay quiet.
case $- in
  *i*) [ -f "$HOME/.bashrc" ] && . "$HOME/.bashrc" ;;
esac
