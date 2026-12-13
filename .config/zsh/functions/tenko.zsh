redact_hist() {
    LC_ALL=C sed -i "/$1/d" "$HISTFILE"
    echo "$1"
}

