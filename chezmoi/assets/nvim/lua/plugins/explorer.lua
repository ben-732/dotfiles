-- Make <leader>fe focus the explorer if it's already open, instead of toggling it closed
return {
  "folke/snacks.nvim",
  keys = {
    {
      "<leader>fe",
      function()
        local picker = Snacks.picker.get({ source = "explorer" })[1]
        if picker then
          picker:focus()
        else
          Snacks.explorer({ cwd = LazyVim.root() })
        end
      end,
      desc = "Explorer (root dir, focus)",
    },
  },
}
