local M = {}

function M.setup(hl)

	local variables = require("modules.variables")

	local mainMod = variables.mainMod
	local terminal = variables.terminal
	local fileManager = variables.fileManager
	local menu = variables.menu
	local browser = variables.browser
    
    hl.bind(
        mainMod .. " + K",
        hl.dsp.window.close()
    )

    hl.bind(
        mainMod .. " + B",
        hl.dsp.exec_cmd(browser)
    )

    hl.bind(
        mainMod .. " + T",
        hl.dsp.exec_cmd(terminal)
    )

    hl.bind(
        mainMod .. " + F",
        hl.dsp.exec_cmd(fileManager)
    )

    hl.bind(
	mainMod .. " + P",
	hl.dsp.exec_cmd("prismlauncher")
    )

    hl.bind(
        mainMod .. " + SPACE",
        hl.dsp.exec_cmd(menu .. " -show drun")
    )
    
    hl.bind(
    "PRINT",
    hl.dsp.exec_cmd("hyprshot-freeze -m region")
    ) 

    local workspaces = require("modules.workspaces")

    local function current_id(n)
        local monitor = hl.get_active_monitor()
        return workspaces.id(monitor and monitor.name, n)
    end

    for n = 1, workspaces.count do
        hl.bind(
            mainMod .. " + " .. n,
            function()
                hl.dispatch(hl.dsp.focus({
                    workspace = current_id(n),
                    on_current_monitor = true,
                }))
            end
        )
        hl.bind(
            mainMod .. " + SHIFT + " .. n,
            function()
                hl.dispatch(hl.dsp.window.move({ workspace = current_id(n) }))
            end
        )
    end

    hl.bind(
        mainMod .. " + mouse:272",
        hl.dsp.window.drag(),
        { mouse = true }
    )

end

return M
