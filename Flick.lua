local Power=120
local Delay=0.001

local P=game.Players.LocalPlayer
local C=workspace.CurrentCamera
local Run=false

local G=Instance.new("ScreenGui",P.PlayerGui)

local B=Instance.new("TextButton",G)
B.Size=UDim2.new(0,120,0,50)
B.Position=UDim2.new(0,20,0.5,-25)
B.Text="OFF"

B.MouseButton1Click:Connect(function()
	Run=not Run
	B.Text=Run and "ON" or "OFF"
end)

task.spawn(function()
	while true do
		if Run then
			local O=C.CFrame
			C.CFrame=O*CFrame.Angles(0,math.rad(Power),0)
			task.wait()
			C.CFrame=O
		end
		task.wait(Delay)
	end
end)
