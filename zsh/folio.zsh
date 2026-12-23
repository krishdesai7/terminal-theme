# Folio theme hooks: copied by sync.py from $ZDOTDIR/shell.zsh; edit there, then re-run.
# Install: paste into shell.zsh after `starship init` (or source this file there).
# Expects XDG_CONFIG_HOME and STARSHIP_CACHE to be set (shell.zsh sets both).

# Folio theme hooks (reference: ~/Developer/terminal-theme/theme.toml).
# Before each prompt, check macOS appearance once (~8 ms), then:
#   1. Starship: it has no light/dark switch, so point STARSHIP_CONFIG at the
#      real config (dark) or a cached copy selecting the 'folio_light' palette.
#      The copy is rebuilt whenever starship.toml is newer; edit only that file.
#   2. Wildcard: each shell picks one random pigment for the cursor and keeps it.
#      The dark or light version is re-sent every prompt, so it follows
#      appearance changes. `folio-accent` names it; `folio-accent reroll` re-picks.
if [[ $OSTYPE == darwin* ]]; then
  autoload -Uz add-zsh-hook
  typeset -gi _folio_is_dark=1

  _folio_appearance() {
    [[ $(defaults read -g AppleInterfaceStyle 2>/dev/null) == Dark ]]
    _folio_is_dark=$(( ! $? ))
  }
  add-zsh-hook precmd _folio_appearance

  if (( $+commands[starship] )); then
    _folio_starship_mode() {
      local dark=$XDG_CONFIG_HOME/starship.toml light=$STARSHIP_CACHE/light.toml
      if (( _folio_is_dark )); then
        STARSHIP_CONFIG=$dark
      else
        if [[ ! -f $light || $dark -nt $light ]]; then
          mkdir -p ${light:h}
          sed "s/^palette = .*/palette = 'folio_light'/" $dark >| $light
        fi
        STARSHIP_CONFIG=$light
      fi
    }
    add-zsh-hook precmd _folio_starship_mode
  fi

  # Pigments: theme.toml [wildcard.pigments], same order in all three arrays.
  typeset -ga _folio_pigments=(cochineal terracotta ochre malachite verdigris lapis heliotrope umber)
  typeset -ga _folio_pigments_dark=(f92672 fd971f e6db74 a6e22e 58d1eb 5f9ff5 ae81ff d7a77a)
  typeset -ga _folio_pigments_light=(9b1b30 a3472f 7a5a12 2f6b35 1f6a6c 2a5aab 6a4a8a 5a4636)
  typeset -gi FOLIO_ACCENT=$(( RANDOM % ${#_folio_pigments} + 1 ))

  _folio_accent() {
    [[ $TERM_PROGRAM == (ghostty|vscode) ]] || return 0   # OSC 12 = set cursor colour
    if (( _folio_is_dark )); then
      printf '\e]12;#%s\a' $_folio_pigments_dark[FOLIO_ACCENT]
    else
      printf '\e]12;#%s\a' $_folio_pigments_light[FOLIO_ACCENT]
    fi
  }
  add-zsh-hook precmd _folio_accent

  folio-accent() {
    [[ $1 == reroll ]] && FOLIO_ACCENT=$(( RANDOM % ${#_folio_pigments} + 1 ))
    print -r -- "$_folio_pigments[FOLIO_ACCENT]"
  }
fi
