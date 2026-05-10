return {
  {
    "tpope/vim-fugitive",
    config = function()
      require("kiran.keymaps").fugitive()
    end,
  },
}
