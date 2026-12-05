# 🍎 macOS setup

My dotfiles and the steps to turn a fresh Mac into _my_ Mac. ✨

## 📁 What's inside

```
.
├── macports/
│   └── ports.txt          # 📦 every port I install on purpose
├── mise/
│   └── config.toml        # 🧰 language runtimes (Elixir, Ruby, Node, Go, Rust, ...)
├── vim/
│   ├── vimrc              # ✏️  Vim config (plugins via vim-plug)
│   └── colors/
│       └── zed_dark.vim   # 🎨 One Dark–inspired colorscheme
├── zed/
│   └── settings.json      # ⚡ Zed editor settings
└── zsh/
    └── zshrc              # 🐚 Zsh config (Oh My Zsh + jovial theme)
```

## 🖥️ My terminal

Nothing fancy: the **built-in macOS Terminal.app** 🍏, no iTerm, no extra installs.

- 🎨 **Profile:** _Pro_ (Terminal → Settings → Profiles → Pro → **Default**)
- 🔤 **Font:** Monaco, 10 pt
- 🐚 **Shell:** zsh + [Oh My Zsh](https://ohmyz.sh/) with the [jovial](https://github.com/zthxxx/jovial) theme

Terminal.app has no 24-bit colour, so `vimrc` only turns on `termguicolors` where it's supported. That's why the `zed_dark` colorscheme also ships 256-colour values. 🌈

## 🚀 How to set up a new Mac

Start by cloning this repo. Every command below runs from inside it. 👇

```sh
git clone git@github.com:clovisphere/macos-setup.git ~/Code/macos-setup
cd ~/Code/macos-setup
```

### 1. 📦 MacPorts and the packages

```sh
# Apple's command line tools (MacPorts needs them)
xcode-select --install
```

Then install MacPorts with the `.pkg` for your macOS version from [macports.org/install.php](https://www.macports.org/install.php), open a new terminal, and:

```sh
sudo port selfupdate
sudo port install $(cat macports/ports.txt)
```

### 2. 🐚 Zsh

```sh
# Oh My Zsh
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

# 🎨 jovial theme (its installer also adds the jovial and zsh-history-enquirer plugins)
curl -sSL https://github.com/zthxxx/jovial/raw/master/installer.sh | sudo -E bash -s ${USER:=$(id -un)}

# 💡 Autosuggestions and 🌈 syntax highlighting
git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions
git clone https://github.com/zsh-users/zsh-syntax-highlighting ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting

# 🔗 Link the config (backs up any existing one first)
[ -f ~/.zshrc ] && mv ~/.zshrc ~/.zshrc.bak
ln -s "$PWD/zsh/zshrc" ~/.zshrc
```

### 3. 🧰 mise (runtimes)

```sh
# Installs mise to ~/.local/bin
curl https://mise.run | sh

# 🔗 Link the config, then install every runtime (grab a coffee ☕, this takes a while)
mkdir -p ~/.config/mise
ln -s "$PWD/mise/config.toml" ~/.config/mise/config.toml
~/.local/bin/mise install
```

### 4. 🐳 Docker (via colima)

No Docker Desktop here 🙅: [colima](https://github.com/abiosoft/colima) runs the Docker engine in a lightweight [lima](https://lima-vm.io/) VM. All the pieces are already installed by the steps above:

- 🧰 `colima` comes from mise (`mise/config.toml`)
- 📦 `lima`, the `docker` CLI, `docker-compose-plugin` and the Keychain credential helper come from MacPorts (`macports/ports.txt`)

```sh
# 🚀 Create and start the VM (also switches the docker context to "colima")
colima start

# ✅ Check it works
docker run --rm hello-world
docker compose version
```

The VM doesn't start on login, so run `colima start` after a reboot (and `colima stop` to free up the RAM 🧠).

#### 🔐 Docker Hub login (kept in the Keychain)

Tell Docker to store credentials in the macOS Keychain instead of in plain text, then sign in:

```sh
mkdir -p ~/.docker
echo '{ "credsStore": "osxkeychain" }' > ~/.docker/config.json

# 🌐 No username: opens the browser, pick "Continue with GitHub"
docker login
```

`docker-credential-osxkeychain list` should now show `https://index.docker.io/v1/`. 🎉

### 5. 🐍 Python tools (via uv)

```sh
curl -LsSf https://astral.sh/uv/install.sh | sh
uv tool install ruff
uv tool install ty
uv tool install pre-commit
```

### 6. ✏️ Vim

```sh
# 🔌 vim-plug
curl -fLo ~/.vim/autoload/plug.vim --create-dirs \
  https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim

# 🔗 Link the config and colorscheme (backs up any existing vimrc first)
[ -f ~/.vimrc ] && mv ~/.vimrc ~/.vimrc.bak
ln -s "$PWD/vim/vimrc" ~/.vimrc
mkdir -p ~/.vim/colors
ln -s "$PWD/vim/colors/zed_dark.vim" ~/.vim/colors/zed_dark.vim

# 📦 Install the plugins
vim +PlugInstall +qall
```

### 7. ⚡ Zed

Install [Zed](https://zed.dev/download), then:

```sh
mkdir -p ~/.config/zed
ln -s "$PWD/zed/settings.json" ~/.config/zed/settings.json
```

### 8. 🔄 Reload

Open a new terminal (or run `reload` 😉) and you're home. 🏠

## ✍️ Making changes

The config files in `~` are symlinks into this repo, so editing `~/.vimrc`, `~/.zshrc` and friends edits the repo directly. Just commit and push. 🎉

Installed a new port you want to keep? Refresh the list:

```sh
port -q installed requested | awk '{print $1}' | sort -u > macports/ports.txt
```

## 🙏 Credits

Thanks to [Doug](https://dougblack.io/about.html) for the [A Good Vimrc](https://dougblack.io/words/a-good-vimrc.html) article, as well as [Vincent Driessen](http://nvie.com/about/) for his [vimrc repo](https://github.com/nvie/vimrc.git).
