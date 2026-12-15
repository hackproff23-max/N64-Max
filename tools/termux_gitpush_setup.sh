#!/data/data/com.termux/files/usr/bin/bash
# Cria o comando "gitpush" no Termux.
pkg install -y git
cat > "$PREFIX/bin/gitpush" <<'EOS'
#!/data/data/com.termux/files/usr/bin/bash
# Uso: gitpush "mensagem do commit"   (sem mensagem usa data/hora)
msg="${1:-update $(date '+%Y-%m-%d %H:%M')}"
git add -A
git commit -m "$msg" || echo "(nada novo para commitar)"
branch="$(git rev-parse --abbrev-ref HEAD)"
git push -u origin "$branch"
EOS
chmod +x "$PREFIX/bin/gitpush"
git config --global credential.helper store
echo "OK. Use:  gitpush \"mensagem\""
