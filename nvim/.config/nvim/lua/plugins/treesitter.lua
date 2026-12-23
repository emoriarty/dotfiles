-- Treesitter plugin for syntax highlighting, indentation, etc.
return {
  "nvim-treesitter/nvim-treesitter",
  -- The main branch is a rewrite that needs Neovim 0.12 or later, and Ubuntu 26.04 has 0.11
  branch = "master",
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter.configs").setup({
      -- Both parsers share a download, so they fail when auto_install gets them in parallel
      ensure_installed = { "markdown", "markdown_inline" },
      sync_install = true,
      auto_install = true,
      highlight = { enable = true },
      indent = { enable = false }
    })
  end
}
