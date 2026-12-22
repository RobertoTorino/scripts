#!/bin/bash

# Set your Git author config for this repository.

git config --global user.name "Philip"
git config --global user.email "RobertoTorino@users.noreply.github.com"

echo "$(git config user.email) $(cat ~/.ssh/id_ed25519.pub)" >> ~/.ssh/allowed_signers
git config --global gpg.ssh.allowedSignersFile ~/.ssh/allowed_signers

