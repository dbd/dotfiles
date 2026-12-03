-- :ghi <num> / :ghp [num] -- view a GitHub issue / PR from the current repo
-- in a markdown scratch buffer. Extra args are passed through to gh,
-- e.g. `:ghi 42 --comments`. Command modifiers work: `:vert ghp 7`.

local function gh_view(kind, opts)
    local cmd = { "gh", kind, "view" }
    vim.list_extend(cmd, opts.fargs)

    vim.system(cmd, { text = true }, vim.schedule_wrap(function(res)
        if res.code ~= 0 then
            vim.notify(vim.trim(res.stderr ~= "" and res.stderr or res.stdout), vim.log.levels.ERROR)
            return
        end

        vim.cmd((opts.mods ~= "" and opts.mods .. " " or "") .. "new")
        local buf = vim.api.nvim_get_current_buf()
        local name = string.format("gh://%s/%s", kind, opts.fargs[1] or "current")
        -- reuse the name if the same issue is already open
        local existing = vim.fn.bufnr("^" .. name .. "$")
        if existing ~= -1 then vim.api.nvim_buf_delete(existing, { force = true }) end
        pcall(vim.api.nvim_buf_set_name, buf, name)

        vim.api.nvim_buf_set_lines(buf, 0, -1, false, vim.split((res.stdout:gsub("\r", ""):gsub("\n+$", "")), "\n"))
        vim.bo[buf].buftype = "nofile"
        vim.bo[buf].bufhidden = "wipe"
        vim.bo[buf].swapfile = false
        vim.bo[buf].modifiable = false
        vim.bo[buf].filetype = "markdown"
        vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = buf, silent = true })
    end))
end

vim.api.nvim_create_user_command("Ghi", function(opts) gh_view("issue", opts) end,
    { nargs = "+", desc = "gh issue view in a markdown buffer" })
vim.api.nvim_create_user_command("Ghp", function(opts) gh_view("pr", opts) end,
    { nargs = "*", desc = "gh pr view in a markdown buffer (no arg = current branch)" })

-- user commands must be capitalised; let lowercase :ghi / :ghp work too
for _, c in ipairs({ "ghi", "ghp" }) do
    vim.cmd(string.format(
        "cnoreabbrev <expr> %s getcmdtype() ==# ':' && getcmdline() ==# '%s' ? '%s' : '%s'",
        c, c, c:sub(1, 1):upper() .. c:sub(2), c))
end
