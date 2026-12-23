return {
    "iamcco/markdown-preview.nvim",
    cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
    ft = { "markdown" },
    -- The plugin is lazy-loaded, so it has to be loaded before its install function exists
    build = function(plugin)
      require("lazy").load({ plugins = { plugin.name } })
      vim.fn["mkdp#util#install_sync"]()
    end,
}
