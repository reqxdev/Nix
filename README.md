```console
sudo -i
```
```console
nmtui
```

```console
nix --extra-experimental-features "nix-command flakes" run github:reqxdev/Nix#install
```
```console
nix --extra-experimental-features "nix-command flakes" run "https://github.com/reqxdev/Nix/archive/refs/heads/master.tar.gz#install"
```

the second command is required since Nix flake's don't support SHA-256 yet.


## Dual booting Win 10 + Secure Boot
One drive per OS. The installer wipes every drive it's given. Windows boots with F8

1. BIOS: disable Secure Boot.
2. Install: Win 10 on drive 1 | Keep BitLocker off.
3. Install: NixOS on drive 2  | Do not add drive 1 as an additional drive.
4. Boot NixOS then run `sudo sbctl verify` you should see "Signed".
5. BIOS: Secure Boot → Key Management → *Clear Secure Boot keys*.
6. Boot NixOS to auto-enroll keys.
7. BIOS: Enable Secure Boot.
8. BIOS: move *Linux Boot Manager* to first.

