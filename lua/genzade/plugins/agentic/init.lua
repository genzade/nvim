-- local config = function()
-- end

return {
  'carlos-algms/agentic.nvim',

  --- @type agentic.PartialUserConfig
  opts = {
    -- Any ACP-compatible provider works. Built-in:
    -- "claude-agent-acp" | "gemini-acp" | "codex-acp" | "opencode-acp" | "cursor-acp" |
    -- "copilot-acp" | "auggie-acp" | "mistral-vibe-acp" | "cline-acp" | "goose-acp"
    -- provider = 'copilot-acp', -- setting the name here is all you need to get started
    provider = 'claude-agent-acp', -- setting the name here is all you need to get started
    -- provider = 'cursor-acp', -- setting the name here is all you need to get started
    -- acp_providers = {
    --   ['cursor-acp'] = {
    --     default_mode = 'plan',
    --   },
    -- },
    acp_providers = {
      ['claude-agent-acp'] = {
        command = os.getenv('HOME') .. '/.asdf/installs/nodejs/24.12.0/bin/claude-agent-acp',
      },
    },
  },

  -- these are just suggested keymaps; customize as desired
  keys = {
    {
      -- '<C-\\>',
      '<LEADER>E',
      function()
        require('agentic').toggle()
      end,
      mode = { 'n', 'v' },
      desc = '[AGENTIC] Toggle Agentic Chat',
    },
    {
      "<C-'>",
      function()
        require('agentic').add_selection_or_file_to_context()
      end,
      mode = { 'n', 'v' },
      desc = '[AGENTIC] Add file or selection to Agentic to Context',
    },
    {
      '<C-,>',
      function()
        require('agentic').new_session()
      end,
      mode = { 'n', 'v', 'i' },
      desc = '[AGENTIC] New Agentic Session',
    },
    {
      '<A-i>r', -- ai Restore
      function()
        require('agentic').restore_session()
      end,
      desc = '[AGENTIC] Agentic Restore session',
      silent = true,
      mode = { 'n', 'v', 'i' },
    },
    {
      '<leader>ad', -- ai Diagnostics
      function()
        require('agentic').add_current_line_diagnostics()
      end,
      desc = '[AGENTIC] Add current line diagnostic to Agentic',
      mode = { 'n' },
    },
    {
      '<leader>aD', -- ai all Diagnostics
      function()
        require('agentic').add_buffer_diagnostics()
      end,
      desc = '[AGENTIC] Add all buffer diagnostics to Agentic',
      mode = { 'n' },
    },
  },
  enabled = true, -- set to true to enable the plugin
}
