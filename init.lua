-- Load local secrets (api keys etc) if present
local secrets = {}
pcall(function() secrets = dofile(vim.fn.stdpath('config') .. '/secrets.lua') end)

-- llama.vim code completion config
-- Plugin: https://github.com/boweiliu/llama.vim (fork with completion logging)
-- Install: clone into pack/llama/start/llama.vim
vim.g.llama_config = {
  -- Remote server (default)
  -- endpoint_fim = "https://code-completion.oh.bowei.in/infill",
  -- api_key = secrets.openhost_api_key or "",

  -- Local server (preferred — start with: llama-server -m ~/code/models/qwen2.5-coder-1.5b-q8_0.gguf --port 8012 -ngl 99 --ctx-size 4096)
  endpoint_fim = "http://localhost:8012/infill",

  n_predict = 128,
  t_max_predict_ms = 3000,
  t_max_predict_first_ms = 1000,
  keymap_fim_trigger = "<C-F>",
}

-- Force-retry completion: hides current hint, clears cache for position, retriggers
vim.keymap.set('i', '<C-x><C-l>', function()
  vim.fn['llama#fim_hide']()
  vim.fn['llama#fim'](-1, -1, false, {}, false)
  return ''
end, { expr = true, silent = true, desc = 'Force retry llama completion' })
