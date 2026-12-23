wtc() {
    if git ls-remote --exit-code --heads origin "$1" >/dev/null 2>&1; then
        wt switch "$@"
    else
        wt switch --create "$@"
    fi
}
