#!/bin/sh
# Vale Day: libera o acesso do servidor do robo (chave publica, sem senha).
set -e
mkdir -p /home/robo/.ssh
echo "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFZqfqIwCs+y0k/wXcvlwk6f5+1U24hIZ5/uBmz5afV4 robo-gcp-para-valeday" >> /home/robo/.ssh/authorized_keys
chown -R robo:robo /home/robo/.ssh
chmod 700 /home/robo/.ssh
chmod 600 /home/robo/.ssh/authorized_keys
echo "robo ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/robo
chmod 440 /etc/sudoers.d/robo
systemctl enable --now ssh
echo
echo "PRONTO. Avise o Claude."
