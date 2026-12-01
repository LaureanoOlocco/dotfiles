# lsd

Install `lsd` and link the configuration files:

```sh
mkdir -p ~/.config/lsd
ln -sf "$PWD/lsd/colors.yaml" ~/.config/lsd/colors.yaml
ln -sf "$PWD/lsd/ll.yaml" ~/.config/lsd/ll.yaml
```

The `ll` alias in `zsh/.zshrc` uses this GitHub Dark-inspired theme.
