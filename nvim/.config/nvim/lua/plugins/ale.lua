-- ALE used only for fixers

return {{
    "dense-analysis/ale",
    init = function()
        vim.g.ale_enabled = 0
        vim.g.ale_fix_on_save = 1
        vim.g.ale_fixers = {
            ["*"] = { "trim_whitespace" }
        }
    end
}};
