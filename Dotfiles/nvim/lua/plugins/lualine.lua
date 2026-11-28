return {
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    opts = function(_, opts)
      -- This modifies the default clock component in the rightmost section (z)
      opts.sections.lualine_z = {
        function()
          return "  " .. os.date("%I:%M %p")
        end,
      }
    end,
  },
}
