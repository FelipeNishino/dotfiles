hl='\u2500'
uc='\u250C'
bc='\u2514'
lambda='\u03BB'
build_prompt(){
	echo -n "%F{blue}${uc}${hl}[ %n@%m ]${hl}${hl}[ %~ ]\n${bc}${hl}${hl}${lambda} "
}

garuda_setup() {
    export PS1=$(build_prompt)
    export RPS1='%(?.%F{green}λ.%F{red}λ %?)'
    
    setopt transientrprompt
}

garuda_setup "$@"
