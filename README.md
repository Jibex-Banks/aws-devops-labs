# Week 1: Linux Users, Permissions & SSH Key Auth (WSL2)

## Commands & Concepts Learned
- `adduser <user>` — create a non-root user
- `whoami` / `id` — confirm active user and group memberships
- `uname -a` — inspect kernel/OS info
- `su - <user>` — switch user with login environment; `sudo` runs a single elevated command
- `sudo usermod -aG sudo <user>` — add a user to the `sudo` group (group first, username second)
- `ssh-keygen -t ed25519 -C "comment" -f ~/.ssh/<name>` — generate an Ed25519 keypair
- Permissions: `700` on `~/.ssh`, `600` on private keys & `authorized_keys`, `644` on public keys
- `cat ~/.ssh/<name>.pub >> ~/.ssh/authorized_keys` & `sort -u` — authorize key without duplicates
- `sudo sshd -t` — validate SSH daemon config before reloading; `sudo service ssh start|reload`

## Sample `~/.ssh/config`
```sshconfig
Host wsl-lab
  HostName 127.0.0.1
  User jibex
  IdentityFile ~/.ssh/id_jibex_lab
  IdentitiesOnly yes
  ServerAliveInterval 60

Real Bug & Fix (Break & Fix Log)
Symptom: ssh -v wsl-lab offered the key but fell back to a password prompt.

Root cause: Case-sensitive User mismatch (Jibex vs jibex), plus learning not to put authorized_keys in IdentityFile.

Verification: ssh -o BatchMode=yes wsl-lab "whoami" returned jibex.
