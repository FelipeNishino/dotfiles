local nvim_lint = require('lint')

nvim_lint.linters_by_ft = {
    bash = { "shellcheck" },
    sh = { "shellcheck" },
    zsh = { "shellcheck" },
    yaml = { "dclint" },
}
