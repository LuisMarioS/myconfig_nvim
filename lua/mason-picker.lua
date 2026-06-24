local M = {}

function M.mason_telescope()
    local registry_ok, registry = pcall(require, "mason-registry")
    if not registry_ok then
        vim.notify("Mason registry no disponible", vim.log.levels.WARN)
        return
    end

    local telescope_ok, pickers = pcall(require, "telescope.pickers")
    if not telescope_ok then
        vim.notify("Telescope no disponible", vim.log.levels.WARN)
        return
    end

    local finders = require("telescope.finders")
    local conf = require("telescope.config").values
    local actions = require("telescope.actions")
    local action_state = require("telescope.actions.state")

    registry.refresh(function()
        local installed_pkgs = registry.get_installed_packages()
        local installed = {}
        for _, pkg in ipairs(installed_pkgs) do
            installed[pkg.name] = true
        end

        local all_packages = registry.get_all_packages()
        local items = {}
        for _, pkg in ipairs(all_packages) do
            local is_installed = installed[pkg.name]
            table.insert(items, {
                name = pkg.name,
                display = (is_installed and "✓ " or "  ") .. pkg.name,
                ordinal = pkg.name,
                is_installed = is_installed,
                pkg = pkg,
            })
        end

        table.sort(items, function(a, b)
            if a.is_installed ~= b.is_installed then
                return a.is_installed
            end
            return a.name < b.name
        end)

        local function reopen()
            vim.schedule(function()
                M.mason_telescope()
            end)
        end

        pickers
            .new({
                layout_strategy = "vertical",
                layout_config = {
                    width = 0.5,
                    height = 0.7,
                    prompt_position = "top",
                    preview_cutoff = 20,
                    vertical = { mirror = true },
                },
                prompt_title = "  Mason Packages",
                results_title = false,
                finder = finders.new_table({
                    results = items,
                    entry_maker = function(entry)
                        return {
                            value = entry,
                            display = entry.display,
                            ordinal = entry.ordinal,
                        }
                    end,
                }),
                sorter = conf.generic_sorter({}),
                previewer = false,
                attach_mappings = function(prompt_bufnr, map)
                    local function toggle_package()
                        local selection = action_state.get_selected_entry()
                        if not selection then
                            return
                        end
                        local pkg = selection.value.pkg

                        if selection.value.is_installed then
                            vim.ui.input(
                                { prompt = "Desinstalar " .. pkg.name .. "? (y/n): " },
                                function(input)
                                    if input == "y" or input == "Y" then
                                        pkg:uninstall()
                                        vim.notify("Desinstalando " .. pkg.name, vim.log.levels.INFO)
                                        actions.close(prompt_bufnr)
                                        reopen()
                                    end
                                end
                            )
                        else
                            pkg:install()
                            vim.notify("Instalando " .. pkg.name, vim.log.levels.INFO)
                            actions.close(prompt_bufnr)
                            reopen()
                        end
                    end

                    map("n", "<CR>", toggle_package, { desc = "Instalar/desinstalar" })
                    map("i", "<CR>", toggle_package, { desc = "Instalar/desinstalar" })
                    actions.select_default:replace(toggle_package)

                    return true
                end,
            })
            :find()
    end)
end

return M
