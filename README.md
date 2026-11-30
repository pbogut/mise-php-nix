# mise-php-nix

Run native PHP CLI with `mise use php@74`. PHP inherits your shell environment
and filesystem, so `exec('mytool')` can run executables on your `PATH`.

The plugin supports PHP 7.1 through 7.4 (`71`–`74`) and 8.0 through 8.5
(`80`–`85`) on x86_64 Linux. Every version includes GD, ZIP, intl, bcmath,
mysqli, PDO MySQL, and Xdebug. PHP and its extensions come from
[fossar/nix-phps](https://github.com/fossar/nix-phps) as binaries.

## Prepare Arch Linux

Install mise and Nix, then enable the Nix daemon socket:

```sh
sudo pacman -S --needed mise nix
sudo systemctl enable --now nix-daemon.socket
```

Add these lines to `/etc/nix/nix.conf` once. They let Nix download and verify
packages from [Fossar's binary cache](https://app.cachix.org/cache/fossar)
alongside the default Nix cache.

```ini
extra-substituters = https://fossar.cachix.org
extra-trusted-public-keys = fossar.cachix.org-1:Zv6FuqIboeHPWQS7ysLCJ7UT7xExb4OE8c4LyGb5AsE=
```

Restart the daemon, then check that your user can reach it:

```sh
sudo systemctl restart nix-daemon.service
nix --extra-experimental-features nix-command store info
```

No Nix channel or global flakes setting is needed. The plugin enables flakes
for its own commands.

## Install and use PHP

```sh
mise plugins install php https://github.com/pbogut/mise-php-nix.git
```

For a local checkout, run `mise plugins link php .` from the plugin root instead.

In your PHP project:

```sh
mise use php@74
mise exec -- php -v
mise exec -- php -m
```

`mise use` records the selection in `mise.toml`. With mise activated in your
shell, `php` runs directly. Use `mise ls-remote php` to list versions.

The installer stops if it can't fetch the PHP or extension binaries. On the
first install, Nix may report two local builds: it writes `php.ini` and creates
the launcher that loads the extensions.
