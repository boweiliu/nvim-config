# nvim-config

Personal neovim configuration.

## Setup

```bash
# Clone this repo as nvim config
git clone https://github.com/boweiliu/nvim-config ~/.config/nvim

# Install llama.vim plugin (fork with completion logging + timeout fixes)
mkdir -p ~/.config/nvim/pack/llama/start
git clone https://github.com/boweiliu/llama.vim ~/.config/nvim/pack/llama/start/llama.vim
cd ~/.config/nvim/pack/llama/start/llama.vim
git checkout bowei/remote-server-fixes
```

## Code Completion (llama.vim)

Uses [boweiliu/llama.vim](https://github.com/boweiliu/llama.vim) fork on `bowei/remote-server-fixes` branch.

### Local server (recommended)

```bash
# Install
brew install llama.cpp

# Download model via ollama
ollama pull qwen2.5-coder:1.5b-base-q8_0

# Symlink model blob for llama-server
mkdir -p ~/code/models
HASH=$(cat ~/.ollama/models/manifests/registry.ollama.ai/library/qwen2.5-coder/1.5b-base-q8_0 \
  | python3 -c "import sys,json; d=json.load(sys.stdin); [print(l['digest'].replace(':','-')) for l in d['layers'] if 'model' in l['mediaType']]")
ln -sf ~/.ollama/models/blobs/$HASH ~/code/models/qwen2.5-coder-1.5b-q8_0.gguf

# Start server
llama-server -m ~/code/models/qwen2.5-coder-1.5b-q8_0.gguf --port 8012 -ngl 99 --ctx-size 4096
```

### Keybindings

| Key | Action |
|-----|--------|
| `<C-F>` | Trigger completion manually |
| `Tab` | Accept full suggestion |
| `Shift-Tab` | Accept one line |
| `<C-x><C-l>` | Force retry (bypass cache) |
| `\lld` | Toggle debug pane |

### Benchmarks (M2 Pro, 16GB)

| Model | Location | Latency | Speed |
|-------|----------|---------|-------|
| 1.5B Q8 | Local Metal | 770ms | 85 t/s |
| 1.5B Q8 | Remote VPS | 1500ms | 28 t/s |
| 7B Q4 | Local Metal | 1500ms | 31 t/s |

## Secrets

Create `secrets.lua` (gitignored) for API keys:

```lua
return {
  openhost_api_key = "your-key-here",
}
```
