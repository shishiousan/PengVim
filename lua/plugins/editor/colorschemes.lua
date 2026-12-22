return {
  {
    "bluz71/vim-nightfly-colors",
    name = "nightfly",
    lazy = false,
    priority = 1000,
    config = function()
      -- vim.g.nightflyTransparent = true
      -- vim.cmd.colorscheme("nightfly")
    end,
  },
  {
    "bluz71/vim-moonfly-colors",
    name = "moonfly",
    lazy = false,
    priority = 1000,
    -- config = function()
    --   vim.cmd.colorscheme("moonfly")
    -- end,
  },
  {
    "shishiousan/shiki",
    lazy = false,
    priority = 1000,
    config = function()
      require("shiki").setup({
        -- times = { asa = 5, hiru = 10, yuu = 16, yoru = 19 },
        -- seasons = { haru = {3,4,5}, natsu = {6,7,8}, aki = {9,10,11}, fuyu = {12,1,2} },
        -- auto_update = true, update_interval = 10,  -- 分
        transparent = false,
        italic_comments = true,
        -- overrides = function(p) return { Comment = { fg = p.comment } } end,
        -- contains / private / public (custom capture in queries/fortran/highlights.scm)
        overrides = function(p)
          return {
            ["@keyword.access"] = { fg = p.red },
            -- .true./.false. and dotted operators (.eq. .and. ...) in Fortran
            ["@boolean.fortran"] = { fg = p.pink },
          }
        end,
      })
      vim.cmd.colorscheme("shiki") -- 日時に合わせて自動選択・自動切替
      -- vim.cmd.colorscheme("shiki-aki-yuu") -- 固定する場合
    end,
  },
}
