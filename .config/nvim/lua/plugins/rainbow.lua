return {
    "hiphish/rainbow-delimiters.nvim",
    options = {
        strategy = {
            [""] = "rainbow-delimiters.strategy.global",
            commonlisp = "rainbow-delimiters.strategy.local",
        },
        query = {
            [""] = "rainbow-delimiters",
            lua = "rainbow-blocks",
        },
        priority = {
            [""] = 110,
            lua = 210,
        },
        highlight = {
            "RainbowDelimiterRed",
            "RainbowDelimiterYellow",
            "RainbowDelimiterBlue",
            "RainbowDelimiterOrange",
            "RainbowDelimiterGreen",
            "RainbowDelimiterViolet",
            "RainbowDelimiterCyan",
        },
        blacklist = { "c", "cpp" },
    },
}
