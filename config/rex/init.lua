-- Rex configuration
-- =====================

-- rex_sessionizer: fuzzy-pick a project directory and switch to its session.
-- Runs the shell script in a floating popup terminal, like fzf-tmux did.
local shell = "com.superlogical.terminal.shell"

rex.action({
	name = "rim",
	title = "Go To Directory",
	run = function(ctx)
		local _, err = rex.session.new_layer({
			bounds = { 0.15, 0.15, 0.7, 0.7 },
			layout = rex.layout.block({
				flavor = shell,
				options = {
					command = { "dash", os.getenv("HOME") .. "/.local/bin/rim" },
				},
			}),
			focus = true,
		})
		if err ~= nil then
			error(err, 0)
		end
	end,
})

rex.bind("ctrl+b", "rim")
