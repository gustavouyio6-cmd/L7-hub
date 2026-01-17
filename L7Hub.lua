local p=game.Players.LocalPlayer
local r=game:GetService("RunService")
local t=game:GetService("TweenService")
local h=(p.Character or p.CharacterAdded:Wait()):WaitForChild("HumanoidRootPart")
local sp,rd,on=45,12,false

local g=Instance.new("ScreenGui",p.PlayerGui)
local f=Instance.new("Frame",g)
f.Size=UDim2.fromScale(.24,.28)
f.Position=UDim2.fromScale(.38,.36)
f.BackgroundColor3=Color3.fromRGB(35,0,60)
f.Active,f.Draggable=true,true
Instance.new("UICorner",f).CornerRadius=UDim.new(0,14)

local grad=Instance.new("UIGradient",f)
grad.Color=ColorSequence.new{
	ColorSequenceKeypoint.new(0,Color3.fromRGB(120,0,255)),
	ColorSequenceKeypoint.new(1,Color3.fromRGB(60,0,120))
}

local ttl=Instance.new("TextLabel",f)
ttl.Size=UDim2.fromScale(1,.22)
ttl.BackgroundTransparency=1
ttl.Text="L7 HUB"
ttl.Font=Enum.Font.GothamBold
ttl.TextScaled=true
ttl.TextColor3=Color3.fromRGB(230,210,255)

local b=Instance.new("TextButton",f)
b.Size=UDim2.fromScale(.7,.26)
b.Position=UDim2.fromScale(.15,.5)
b.Text="DESYNC: OFF"
b.Font=Enum.Font.Gotham
b.TextScaled=true
b.TextColor3=Color3.new(1,1,1)
b.BackgroundColor3=Color3.fromRGB(90,0,160)
Instance.new("UICorner",b).CornerRadius=UDim.new(0,12)

-- vento (animação leve)
local wind=Instance.new("Frame",f)
wind.Size=UDim2.fromScale(1,1)
wind.BackgroundTransparency=1
for i=1,6 do
	local l=Instance.new("Frame",wind)
	l.Size=UDim2.new(.3,0,.01,0)
	l.Position=UDim2.new(-.3,0,math.random(),0)
	l.BackgroundColor3=Color3.fromRGB(180,140,255)
	l.BackgroundTransparency=.6
	t:Create(l,TweenInfo.new(2,Enum.EasingStyle.Linear,Enum.EasingDirection.Infinite),
		{Position=UDim2.new(1.2,0,l.Position.Y.Scale,0)}):Play()
end

b.MouseButton1Click:Connect(function()
	on=not on
	b.Text=on and"DESYNC: ON"or"DESYNC: OFF"
	b.BackgroundColor3=on and Color3.fromRGB(140,0,255)or Color3.fromRGB(90,0,160)
end)

r.Heartbeat:Connect(function()
	if on then
		h.AssemblyLinearVelocity=h.CFrame.LookVector*sp+
		Vector3.new(math.random(-rd,rd),0,math.random(-rd,rd))
	end
end)
