return {
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      style = "night",
      transparent = true,
      styles = {
        sidebars = "transparent",
        floats = "transparent",
      },
      on_colors = function(colors)
        colors.bg_statusline = colors.none
      end,
      on_highlights = function(hl, colors)
        -- noice cmdline 弹窗内衬透明（显式定义）：styles.floats 不覆盖
        -- noice 专属组，tokyonight 也未定义 NoiceCmdlinePopup——回退链落
        -- 到何处不受控（noice 若加默认底色即变实底），显式置 none 锁定
        hl.NoiceCmdlinePopup = { bg = "none", fg = colors.fg }
      end,
    },
  },
  {
    "scottmckendry/cyberdream.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      transparent = true,
    },
  },
  {
    "catppuccin/nvim",
    lazy = false,
    priority = 1000,
    opts = {
      transparent_background = true,
      float = {
        transparent = true,
        solid = false,
      },
    },
  },

  {
    "Mofiqul/dracula.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      transparent_bg = true,
      lualine_bg_color = "NONE", -- 官方旋钮：dracula-nvim lualine 主题 b/c 段透底
      -- 对齐 tokyonight 的透明面：chrome/浮层不实底，交互高亮（cursorline/
      -- visual/search…）保留。overrides 函数形式是插件官方扩展点
      overrides = function(colors)
        return {
          StatusLine = { fg = colors.white }, -- 状态栏（lualine auto 主题据此透底）
          StatusLineTerm = { fg = colors.white },
          WinBar = { fg = colors.white }, -- nvim 内置默认带 #07080d 实底
          WinBarNC = { fg = colors.white },
          TabLineFill = {}, -- bufferline 背后衬底
          NormalFloat = { fg = colors.fg }, -- 浮层底窗（lazy/noice/picker）
          MsgSeparator = { fg = colors.comment },
          Terminal = { fg = colors.white }, -- :terminal 空白区
          SnacksBackdrop = {}, -- dashboard 背后整屏压暗层
          -- 同 tokyonight：noice 专属组，显式锁透明防回退链落实底
          NoiceCmdlinePopup = { bg = "NONE", fg = colors.fg },
        }
      end,
    },
  },

  -- colorscheme 走字符串而非 LazyVim 默认的 function：默认那条是直接
  -- require("tokyonight").load()，不认 &background——light 终端会被它反向改写成
  -- dark；字符串经 :colorscheme tokyonight → colors/tokyonight.lua 按当前
  -- &background 选 style（dark→上方 style 的 night，light→day）。&background 由
  -- 0.12 核心 OSC 11 在 init 前探测（Rex/Ghostty 实测正确），不要显式赋值；
  -- 运行期 :set background 切换经 g:colors_name 自动重载，同走这一条路
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "tokyonight",
    },
  },
}
