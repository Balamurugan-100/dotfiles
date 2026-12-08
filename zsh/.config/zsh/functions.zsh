
function vaultsync() {
    git add -A &&
    git commit -m "Vault update: $(date '+%d %B %Y, %I:%M %p')" &&
    git push
}
