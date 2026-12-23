_RELEASE_MODE = true
_DEMO = false

function love.conf(t)
	t.console = not _RELEASE_MODE
	t.title = 'Balatro Mod'
	t.identity = 'BalatroMod'
	t.window.width = 0
    t.window.height = 0
	t.window.minwidth = 100
	t.window.minheight = 100
	t.window.resizable = true
	t.window.highdpi = true
	t.modules.touch = true
	if t.modules.joystick ~= nil then t.modules.joystick = true end
end 
