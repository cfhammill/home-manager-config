# Home-manager configuration

Some home-manager configuration for my computers.

To use on a fresh server, add a home configuration file to `hm`
and import it in `flake.nix` with the name `username@hostname`.

On the fresh machine install nix and bootstrap home-manager with

```
# higher priority number is *lower* priority
nix profile install --priority 10 nixpkgs#home-manager
```

Symlink this repo to `~/.config/home-manager`

then activate the config with

```
# -b backup backups .bashrc/.profile
home-manager switch -b backup
```

then you can remove the bootstrap home-manager with

```
nix profile uninstall home-manager
```