# Management of my dotFiles

This repository manages **host-level configuration** using [chezmoi].
Development environments are expected to be provided via **Dev Containers**.

---

## Recommended setup (Windows + WSL2)

1. Install WSL and Ubuntu
2. Install Docker Desktop and VS Code on Windows
3. Open an Ubuntu shell
4. Install chezmoi **inside Ubuntu**:

`sh -c "$(curl -fsLS get.chezmoi.io)"`

5. Initialize the repo:

`chezmoi init JohnyWS`

The first render will prompt once for your Git identity and SSH signing public key.
Those values stay local to the machine and are not committed back to this repository.

6. Review the rendered state:

`chezmoi status`

7. Apply changes:

`chezmoi apply -v`

Repositories should be cloned into `~/src` and opened from WSL using `code .`.

---

## SSH keys

Generate a unique SSH key per machine (recommended) and add the public key
to GitHub and 1Password as required.

Authentication and signing are intentionally separated:

- SSH authentication should come from the 1Password-backed SSH agent.
- Git signing should use a separate SSH public key configured as `user.signingkey`.
- No private keys or identity files are stored in this repository.

## Jujutsu (jj)

Use jj 0.48.0 or newer. The managed config leaves local rewrites unsigned and
signs eligible unsigned, mutable commits selected for publication by
`jj git push`, including commits made with either configured email.

- **Windows:** jj uses the configured native 1Password SSH signing program.
  If an alternate root is configured, it must already exist when chezmoi
  renders jj's config. Existing saved paths are matched to the on-disk
  directory casing; for UNC paths, enter the server and share names exactly
  as the checkout sees them.
- **WSL:** keep Linux-heavy checkouts on the WSL filesystem and use Linux-native
  jj. Follow [1Password's WSL setup][1password-wsl] and make sure
  `command -v op-ssh-sign-wsl.exe` succeeds in the shell where you push.
  The managed signer uses OpenSSH if that shell has an agent socket; otherwise
  it uses the 1Password helper if available. No reapply is needed when changing
  shells. The wrapper is not deployed in Docker or Podman containers.

jj normalizes CRLF on input and does not convert LF to CRLF on checkout,
including on Windows. It does not read `.gitattributes` for EOL conversion.

SSH transport authentication is separate from commit signing. This jj setup
does not change Git transport settings or which signer Git invokes.

[1password-wsl]: https://www.1password.dev/ssh/integrations/wsl
