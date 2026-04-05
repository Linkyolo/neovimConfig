-- WORKFLOW OVERVIEW:
--
--  CAPTURE  →  INBOX  →  PROCESS  →  PROJECTS / AREAS / ARCHIVE
--
--  Vault structure assumed:
--  ~/Documenti/vault/
--  ├── inbox/          ← quick capture, unsorted notes
--  ├── daily/          ← one note per day (journal + tasks)
--  ├── projects/       ← active work projects
--  ├── areas/          ← ongoing topics (learning, health, etc.)
--  ├── resources/      ← reference material
--  ├── archive/        ← done/inactive notes
--  └── templates/      ← all templates live here
--
--  KEYMAPS (all under <leader>o):
--  <leader>od  → open today's daily note
--  <leader>on  → new note (goes to inbox)
--  <leader>ot  → apply a template
--  <leader>os  → search notes (full text)
--  <leader>ob  → show backlinks for current note
--  <leader>ol  → insert a [[link]]
--  <leader>oo  → follow link under cursor
--  <leader>op  → open in Obsidian app

return {
  -- 'epwalsh/obsidian.nvim', its not supported anymore
  'obsidian-nvim/obsidian.nvim',
  version = '*',
  lazy = true,
  ft = 'markdown',
  dependencies = { 'nvim-lua/plenary.nvim' },

  keys = {
    { '<leader>od', '<CMD>ObsidianToday<CR>', desc = 'Daily note' },
    { '<leader>on', '<CMD>ObsidianNew<CR>', desc = 'New note (inbox)' },
    { '<leader>ot', '<CMD>ObsidianTemplate<CR>', desc = 'Insert template' },
    { '<leader>os', '<CMD>ObsidianSearch<CR>', desc = 'Search notes' },
    { '<leader>ob', '<CMD>ObsidianBacklinks<CR>', desc = 'Backlinks' },
    { '<leader>ol', '<CMD>ObsidianLink<CR>', desc = 'Insert link' },
    { '<leader>oo', '<CMD>ObsidianFollowLink<CR>', desc = 'Follow link' },
    { '<leader>op', '<CMD>ObsidianOpen<CR>', desc = 'Open in Obsidian app' },
  },

  opts = {
    workspaces = {
      {
        name = 'work',
        path = '~/Documenti/vault',
      },
    },

    -- New notes always land in inbox first — you process them later
    new_notes_location = 'notes_subdir',
    notes_subdir = 'inbox',

    -- Human-readable filenames instead of random IDs
    -- e.g. "My Note Title" → "my-note-title.md"
    note_id_func = function(title)
      if title ~= nil then
        return title:gsub(' ', '-'):gsub('[^A-Za-z0-9-]', ''):lower()
      else
        -- fallback: timestamp so it's still unique
        return os.date '%Y%m%d%H%M%S'
      end
    end,

    -- Daily notes
    daily_notes = {
      folder = 'daily',
      date_format = '%Y-%m-%d',
      alias_format = '%B %-d, %Y', -- e.g. "March 9, 2026"
      default_tags = { 'daily' },
      template = 'daily.md',
    },

    templates = {
      folder = 'templates',
      date_format = '%Y-%m-%d',
      time_format = '%H:%M',
    },

    -- nvim-cmp completion for [[wikilinks]]
    completion = {
      nvim_cmp = true,
      min_chars = 2,
    },

    -- Open URLs with the system browser
    follow_url_func = function(url)
      vim.fn.jobstart { 'xdg-open', url } -- Linux; change to 'open' on macOS
    end,

    -- Use vim ui.select (Snacks takes this over automatically)
    picker = {
      name = 'snacks',
    },

    -- Attachments (images, PDFs) go to an assets folder
    attachments = {
      img_folder = 'assets',
    },

    ui = {
      enable = true,
      update_debounce = 200,
      max_file_length = 5000,
      checkboxes = {
        [' '] = { char = '󰄱', hl_group = 'ObsidianTodo' },
        ['x'] = { char = '', hl_group = 'ObsidianDone' },
        ['>'] = { char = '', hl_group = 'ObsidianRightArrow' },
        ['~'] = { char = '󰰱', hl_group = 'ObsidianTilde' },
        ['!'] = { char = '', hl_group = 'ObsidianImportant' },
      },
      bullets = { char = '•', hl_group = 'ObsidianBullet' },
      external_link_icon = { char = '', hl_group = 'ObsidianExtLinkIcon' },
      reference_text = { hl_group = 'ObsidianRefText' },
      highlight_text = { hl_group = 'ObsidianHighlightText' },
      tags = { hl_group = 'ObsidianTag' },
      block_ids = { hl_group = 'ObsidianBlockID' },
      hl_groups = {
        ObsidianTodo = { bold = true, fg = '#f78c6c' },
        ObsidianDone = { bold = true, fg = '#89ddff' },
        ObsidianRightArrow = { bold = true, fg = '#f78c6c' },
        ObsidianTilde = { bold = true, fg = '#ff5370' },
        ObsidianImportant = { bold = true, fg = '#d73128' },
        ObsidianBullet = { bold = true, fg = '#89ddff' },
        ObsidianRefText = { underline = true, fg = '#c792ea' },
        ObsidianExtLinkIcon = { fg = '#c792ea' },
        ObsidianTag = { italic = true, fg = '#89ddff' },
        ObsidianBlockID = { italic = true, fg = '#89ddff' },
        ObsidianHighlightText = { bg = '#75662e' },
      },
    },
  },
}
