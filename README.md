# Neovim Config

Esta es una configuración de Neovim personalizada que utiliza [lazy.nvim](https://github.com/folke/lazy.nvim) como gestor de plugins.

## Requisitos Previos

- **Neovim v0.11.0** o superior.
- **Git** (para clonar el repositorio y los plugins).
- Una **Nerd Font** instalada (ej. DroidSansMono Nerd Font) para los iconos.

## Instalación

Para instalar esta configuración, clona este repositorio en tu directorio de configuración de Neovim:

```bash
# En Linux/macOS
git clone https://github.com/JoseloFlores/nvim ~/.config/nvim
```

## Configuración de Lazy.nvim

No necesitas instalar `lazy.nvim` manualmente. El archivo `init.lua` incluye un script de arranque (bootstrap) que hará lo siguiente automáticamente la primera vez que abras Neovim:

1.  Detectará si `lazy.nvim` está instalado.
2.  Si no lo está, lo clonará desde GitHub.
3.  Instalará todos los plugins listados en la configuración.

Simplemente abre Neovim después de clonar el repo:

```bash
nvim
```

## Atajos de Teclado (Keymaps)

El **Leader** está configurado como la tecla `Espacio`.

| Atajo | Acción |
| :--- | :--- |
| `<leader>b` | Abrir NERDTree en el archivo actual |
| `<leader>w` | Guardar archivo (`:w`) |
| `<leader>q` | Salir (`:q`) |
| `<leader>x` | Guardar y salir (`:x`) |
| `<leader>e` | Ejecutar script Python actual |
| `<leader>t` | Ejecutar Python de forma asíncrona (AsyncRun) |

## Plugins Incluidos

- **Tema:** Gruvbox (Contraste hard).
- **Explorador:** NERDTree.
- **Línea de estado:** Vim-Airline.
- **Sintaxis:** Nvim-Treesitter.
- **Otros:** Vim-Tmux-Navigator, IndentLine, Auto-pairs, AsyncRun, Vim-Autoformat.
