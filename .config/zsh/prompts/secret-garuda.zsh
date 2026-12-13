# secretgaruda prompt theme

prompt_secretgaruda_help() {
  cat <<'EOF'
This prompt is usable as-is, You can invoke it thus:

  prompt adam1 [ignored]

EOF
}

lambda='\u03BB'

secretgaruda_prompt() {
    local hl='\u2500'
    local uc='\u250C'
    local bc='\u2514'
    echo -n "%F{magenta}${uc}${hl}[(secret)%n@%m]${hl}${hl}[ %~ ]\n${bc}${hl}${hl}${lambda} "
}

secretgaruda_rprompt() {
    echo -n "%(?.%F{green}λ.%F{red}λ %?)"
}

prompt_secretgaruda_setup() {
    PS1=$(secretgaruda_prompt)
    RPS1=$(secretgaruda_rprompt)
    
    setopt transientrprompt
}

prompt_secretgaruda_setup "$@"
