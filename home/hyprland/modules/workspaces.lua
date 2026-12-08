local M = {}

M.count = 5
M.monitors = { "DP-1", "DP-2", "DP-3" }

M.minecraft = { monitor = "DP-1", slot = 2 }

function M.id(monitor, n)
    for k, name in ipairs(M.monitors) do
        if name == monitor then
            return (k - 1) * M.count + n
        end
    end
    return n
end

function M.setup(hl)

    local mc_id = M.id(M.minecraft.monitor, M.minecraft.slot)

    for _, name in ipairs(M.monitors) do
        for n = 1, M.count do
            local id = M.id(name, n)
            if id ~= mc_id then
                hl.workspace_rule({
                    workspace = tostring(id),
                    monitor = name,
                    default = (n == 1),
                })
            end
        end
    end

    hl.workspace_rule({
        workspace = tostring(mc_id),
        monitor = M.minecraft.monitor,
        default = (M.minecraft.slot == 1),
        persistent = true,

        layout = "lua:mc-grid",

        gaps_in = 0,
        gaps_out = 1,

        no_border = true,
        no_shadow = true,
        no_rounding = true,
    })

end

return M
