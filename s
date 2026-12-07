#!/bin/sh
# Vale Day: prepara a maquina do robo (acesso remoto). So instala; nada de senha aqui.
set -e
echo "== atualizando a lista de programas"
apt-get update
echo "== instalando o acesso remoto (ssh e curl)"
apt-get install -y openssh-server curl
echo "== instalando o Tailscale"
curl -fsSL https://tailscale.com/install.sh | sh
usermod -aG sudo robo
echo
echo "== AGORA: leia o QR code abaixo com a camera do celular e entre na sua conta do Tailscale"
tailscale up --qr
echo
echo "PRONTO. Avise o Claude."
