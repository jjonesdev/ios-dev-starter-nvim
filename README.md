# iOS Neovim

A Neovim configuration for day-to-day iOS and macOS development. It includes
Xcode project workflows, SourceKit-LSP, simulator builds and runs, LLDB
debugging, tests, diagnostics, formatting, linting, code coverage, and an
Xcode Dark High Contrast-inspired interface.

This repository started as a fork of
[wojciech-kulik/ios-dev-starter-nvim](https://github.com/wojciech-kulik/ios-dev-starter-nvim).

## Requirements

- macOS with Xcode 26 or Xcode 27
- Neovim 0.12 or newer
- A terminal with true-color and Nerd Font support
- [XcodeProjectCLI](https://github.com/wojciech-kulik/XcodeProjectCLI)
- [xcode-build-server](https://github.com/SolaWing/xcode-build-server)
- [pymobiledevice3](https://github.com/doronz88/pymobiledevice3) for physical-device workflows
- [SwiftLint](https://github.com/realm/SwiftLint)
- [SwiftFormat](https://github.com/nicklockwood/SwiftFormat)
- [xcbeautify](https://github.com/cpisciotta/xcbeautify)
- [LazyGit](https://github.com/jesseduffield/lazygit)
- [Delta](https://github.com/dandavison/delta)
- [TUICR](https://github.com/agavra/tuicr)

The included installer handles the Homebrew and `pipx` dependencies. To install
them manually instead:

```bash
brew install neovim xcp xcode-build-server xcbeautify swiftformat swiftlint lazygit git-delta tuicr \
  pipx ripgrep fd jq coreutils
pipx install pymobiledevice3
```

The interface was designed with **Lilex Nerd Font Mono Medium**. Any Nerd Font
will work, but icon alignment and text weight may differ.

## Use It as Your Default Neovim Configuration

Clone the repository into your development directory and run the installer:

```bash
git clone https://github.com/jjonesdev/ios-dev-starter-nvim.git \
  ~/Developer/ios-dev-starter-nvim
cd ~/Developer/ios-dev-starter-nvim
./install.sh
```

The installer:

- installs missing formulae from `Brewfile` without upgrading existing ones
- installs `pymobiledevice3` with `pipx` when it is missing
- safely backs up an existing `~/.config/nvim`
- links `~/.config/nvim` to the cloned repository
- installs the pinned Neovim plugins

It is safe to rerun after updating the repository. The custom `xcode-dark-hc`
colorscheme is already selected in `init.lua`, so no additional theme
configuration is required.

To update the configuration later:

```bash
git -C ~/Developer/ios-dev-starter-nvim pull --ff-only
~/Developer/ios-dev-starter-nvim/install.sh
```

### Use Only the Theme in Another Configuration

Copy `colors/xcode-dark-hc.lua` into the `colors` directory of your existing
Neovim configuration, then load it before plugins that derive their colors from
the active theme:

```lua
vim.cmd.colorscheme("xcode-dark-hc")
```

The colorscheme provides general Neovim, Tree-sitter, LSP, diagnostic, DAP,
Telescope, nvim-tree, completion, and WhichKey highlights. Swift receives extra
Tree-sitter and SourceKit semantic-token mappings to more closely match Xcode's
project-symbol and system-symbol distinctions.

## Keep It Isolated Instead

To try the configuration without replacing `~/.config/nvim`:

```bash
git clone https://github.com/jjonesdev/ios-dev-starter-nvim.git \
  ~/.config/ios-dev-starter-nvim
NVIM_APPNAME=ios-dev-starter-nvim nvim
```

## Xcode Selection

The configuration uses the Xcode selected by `xcode-select` or the
`DEVELOPER_DIR` environment variable. Restart Neovim after switching Xcode so
`xcodebuild`, `xcrun`, SourceKit-LSP, LLDB, and the simulator runtime all come
from the same installation.

The pinned `xcodebuild.nvim` fork recognizes destination output from both Xcode
26 and Xcode 27. It does not hard-code an Xcode version; it accepts both the old
and new destination section headers.

## First Project Setup

Open Neovim from the directory containing the Xcode project or workspace:

```bash
cd /path/to/MyApp
nvim .
```

Then run:

```vim
:XcodebuildSetup
:checkhealth
```

Press `<C-r>` inside the device picker to refresh its device list.

xcodebuild.nvim stores its logs, result bundles, device cache, and debugger
state under Neovim's data directory rather than inside the project. The
SourceKit-LSP integration still generates a machine-specific `buildServer.json`
in the project root. Ignore it locally without changing the team's
`.gitignore`:

```bash
printf "buildServer.json\n" >> .git/info/exclude
```

## Key Bindings

`<leader>` is the Space key. Tap it once and pause to open WhichKey. Press
`<leader>x` for the complete iOS development hub or `<leader>?` to open the
complete leader map immediately.

The `<leader>x` hub contains the Xcode actions below plus:

- `<leader>xD` — debugging
- `<leader>xn` — navigation and search
- `<leader>xm` — formatting, linting, messages, and saving

The original shorter bindings remain available.

### Xcode

- `<leader>xo` — open the full Xcode Actions picker
- `<leader>xf` — manage the Xcode project
- `<leader>xb` — build
- `<leader>xB` — build for testing
- `<leader>xr` — build and run
- `<leader>xt` — run tests; in visual mode, run selected tests
- `<leader>xT` — run the current test class
- `<leader>xd` — select a device
- `<leader>xp` — select a test plan
- `<leader>xl` — toggle build logs
- `<leader>xe` — toggle the test explorer
- `<leader>xc` — toggle code coverage
- `<leader>xC` — show the code coverage report
- `<leader>xq` — show the quickfix list

### Git

- `<leader>gg` — open LazyGit
- `<leader>gr` — review uncommitted changes in TUICR

LazyGit uses Delta for syntax-highlighted diff previews when Delta is installed.
In TUICR, press `c` to leave a line-level comment or `y` to copy the complete,
structured review for an agent.

### Debugging

- `<leader>b` — toggle a breakpoint
- `<leader>B` — toggle a message breakpoint
- `<leader>dd` — build and debug
- `<leader>dr` — debug without rebuilding
- `<leader>dt` — debug tests
- `<leader>dT` — debug the current test class
- `<leader>dx` — terminate the debugger

Step, continue, hover, and evaluation mappings appear under `<leader>d` while a
debug session is active.

### Navigation and Tools

- `<leader>e` — toggle the file tree
- `<leader>ff` — find files
- `<leader>fg` — live grep
- `<leader>tt` — toggle Trouble/quickfix results
- `<leader>mp` — format the current buffer or visual selection
- `<leader>ml` — lint the current buffer
- `<leader>mm` — show Neovim messages
- `<leader>w` — save all changes

## Formatting and Linting

Formatting and linting are manual. This configuration does not format on save.
Use visual mode with `<leader>mp` when you want SwiftFormat to operate on a
selection, and review the diff before committing changes in established
codebases.

SwiftLint reads the project's own configuration when present. SwiftFormat uses
the project's configuration when present; otherwise its defaults apply.

## More Information

- [xcodebuild.nvim documentation](https://github.com/wojciech-kulik/xcodebuild.nvim)
- [The Complete Guide to iOS & macOS Development in Neovim](https://wojciechkulik.pl/ios/the-complete-guide-to-ios-macos-development-in-neovim)
