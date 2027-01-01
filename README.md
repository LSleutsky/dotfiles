# dotfiles

niri + DankMaterialShell (DMS) on Arch.

## Layout

| Path | Goes to |
|---|---|
| `niri/`, `ghostty/`, `lazygit/`, `atuin/`, `fastfetch/`, `serie/`, `DankMaterialShell/` | `~/.config/<name>` (directory symlink) |
| `starship.toml` | `~/.config/starship.toml` |
| `.zshrc`, `.vimrc`, `.nanorc`, `.gitconfig` | `~/` |
| `system/` | mirrors absolute paths under `/` |
| `packages/` | `pacman.txt`, `aur.txt` — refreshed automatically by a pacman hook |
| `wallpapers/` | referenced by `spawn-at-startup` in `niri/config.kdl` |
| `sync-agents` | `~/.local/bin/sync-agents` (clones/updates, verifies, and installs detected AI agent setups) |

## New machine

    git clone https://github.com/LSleutsky/dotfiles.git ~/.local/share/dotfiles
    cd ~/.local/share/dotfiles && ./bootstrap.sh

Or one step at a time: `links`, `packages`, `system`, `units`, `dconf`, `gtk`, `agents`.
Run `sync-agents [target_dir]` anytime from anywhere (defaults to `~/.local/share`; pass `--all` to pre-install before installing CLIs, or `--only claude,codex,antigravity`).

## Gotchas

**Symlink directories, not individual files.** DMS rewrites `niri/dms/*.kdl` and
`DankMaterialShell/settings.json` at runtime. Through a directory symlink those
writes land in this repo; with per-file symlinks an atomic write (temp + rename)
would silently replace the link with a regular file.

**Don't delete `niri/dms/*.kdl`.** `niri/config.kdl` has `include "dms/*.kdl"`
lines and niri *hard-fails* to load if any included file is missing — even the
auto-generated ones that churn on theme changes.

**Ghostty doesn't watch its config.** `gtk-single-instance = true` means one
process serves every window, so edits do nothing until you hit `ctrl+shift+,`
(`reload_config`). The reload notification is disabled, so there's no toast.

## Manual Setup

**Hibernate.** `system/usr/lib/systemd/system-sleep/hibernate-delay.sh` (suspend,
then hibernate 20 min later via an RTC alarm) installs fine but does nothing
until the new machine has:

- a swapfile or partition at least as large as RAM
- `resume=UUID=<swap-device-uuid>` on the kernel cmdline
- `resume_offset=` too, if the swap is a file rather than a partition

The hook *must* live in `/usr/lib/systemd/system-sleep/`. systemd only ever
scans that one directory — `/etc/systemd/system-sleep/` is never read, so a
hook placed there fails silently and the machine simply never hibernates.
pacman does not delete files it doesn't own, so a custom script there survives
systemd upgrades.

**Fingerprint reader.** `system/etc/udev/rules.d/90-fingerprint-no-autosuspend.rules`
matches Goodix `27c6:609c` specifically. That reader autosuspends after 2s and
then fails to answer verification, so unlocking silently falls back to a password
prompt. Different hardware needs new IDs from `lsusb` — the rule won't match and
will fail silently.

`system/usr/lib/systemd/system-sleep/zz-fingerprint-reset.sh` covers a second,
separate problem. The lock screen opens an fprintd verify session before sleeping
and holds it open through the whole suspend, so on resume the reader reports
"still busy with another operation" and PAM fails with PAM_AUTHINFO_UNAVAIL --
the prompt appears but no finger will ever be accepted. The hook stops fprintd in
`pre`; it gets D-Bus activated fresh on the next auth attempt.

This must run in `pre`. logind emits `PrepareForSleep(false)` as soon as the
kernel returns, so DMS has already made its first attempt roughly 200ms before
any `post` hook gets to run -- gating on resume is too late by construction.

## Niri DMS Greeter

If you have to set it up again (_new install, or after deleting `~/.cache`_), run these three in order:

```sh
setfacl -m u:greeter:x /home/lush ~/.local/state/dms ~/.cache/dms
dms-greeter sync --profile -y
sudo dms-greeter sync -y
```

The setfacl line only lasts as long as those folders do. If something deletes and recreates `~/.cache/dms`, run it again.
