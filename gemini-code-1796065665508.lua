--========================================
-- SUX F VR BY GEMINI
-- FAKE VR EN TERCERA PERSONA (R6 & R15)
-- CON 3 MINI JOYSTICKS (IZQ, DER, CAB)
-- PALETA VERDE Y NEGRO - FIX JOYSTICKS
--========================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- GUI PRINCIPAL

local gui = Instance.new("ScreenGui")
gui.Name = "SUX_F_VR"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = playerGui

-- SONIDO DE CLIC

local clickSound = Instance.new("Sound")
clickSound.Name = "ClickSound"
clickSound.SoundId = "rbxassetid://9119707484"
clickSound.Volume = 0.65
clickSound.Parent = gui

local function playClick()
	pcall(function()
		clickSound:Stop()
		clickSound.TimePosition = 0
		clickSound:Play()
	end)
end

-- NOTIFICACION DE BIENVENIDA

task.spawn(function()
	task.wait(0.8)
	pcall(function()
		game:GetService("StarterGui"):SetCore("SendNotification", {
			Title = "SUX F VR BY GEMINI",
			Text = "Listo! Usa los 3 joysticks o la tecla V",
			Duration = 4
		})
	end)
end)

-- PANEL PRINCIPAL

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.new(0, 360, 0, 295)
main.Position = UDim2.new(0.5, -180, 0.5, -147)
main.BackgroundColor3 = Color3.fromRGB(10, 18, 13)
main.BorderSizePixel = 1
main.BorderColor3 = Color3.fromRGB(57, 255, 136)
main.Active = true
main.Parent = gui

-- BARRA SUPERIOR ARRASTRABLE

local topBar = Instance.new("TextButton")
topBar.Name = "TopBar"
topBar.Size = UDim2.new(1, -68, 0, 36)
topBar.Position = UDim2.new(0, 0, 0, 0)
topBar.BackgroundTransparency = 1
topBar.Text = ""
topBar.Active = true
topBar.ZIndex = 2
topBar.Parent = main

local mainDragging = false
local mainDragStart
local mainStartPos

topBar.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		mainDragging = true
		mainDragStart = input.Position
		mainStartPos = main.Position
	end
end)

UIS.InputChanged:Connect(function(input)
	if mainDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		local delta = input.Position - mainDragStart
		main.Position = UDim2.new(
			mainStartPos.X.Scale,
			mainStartPos.X.Offset + delta.X,
			mainStartPos.Y.Scale,
			mainStartPos.Y.Offset + delta.Y
		)
	end
end)

UIS.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		mainDragging = false
	end
end)

-- TITULO

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -70, 0, 34)
title.Position = UDim2.new(0, 10, 0, 2)
title.BackgroundTransparency = 1
title.Text = "SUX F VR BY GEMINI"
title.TextColor3 = Color3.fromRGB(57, 255, 136)
title.TextSize = 15
title.TextXAlignment = Enum.TextXAlignment.Left
title.Font = Enum.Font.GothamBold
title.ZIndex = 3
title.Parent = main

-- BOTON MINIMIZAR

local minimizeBtn = Instance.new("TextButton")
minimizeBtn.Size = UDim2.new(0, 24, 0, 24)
minimizeBtn.Position = UDim2.new(1, -58, 0, 7)
minimizeBtn.BackgroundColor3 = Color3.fromRGB(18, 38, 26)
minimizeBtn.BorderSizePixel = 1
minimizeBtn.BorderColor3 = Color3.fromRGB(57, 255, 136)
minimizeBtn.Text = "-"
minimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
minimizeBtn.TextSize = 18
minimizeBtn.Font = Enum.Font.GothamBold
minimizeBtn.ZIndex = 3
minimizeBtn.Parent = main

-- BOTON CERRAR

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 24, 0, 24)
closeBtn.Position = UDim2.new(1, -30, 0, 7)
closeBtn.BackgroundColor3 = Color3.fromRGB(18, 38, 26)
closeBtn.BorderSizePixel = 1
closeBtn.BorderColor3 = Color3.fromRGB(57, 255, 136)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.TextSize = 14
closeBtn.Font = Enum.Font.GothamBold
closeBtn.ZIndex = 3
closeBtn.Parent = main

-- BOTON FLOTANTE MINIMIZADO

local miniBtn = Instance.new("TextButton")
miniBtn.Name = "SUX_VR_MINI"
miniBtn.Size = UDim2.new(0, 82, 0, 38)
miniBtn.Position = UDim2.new(0.5, -41, 0.5, -19)
miniBtn.BackgroundColor3 = Color3.fromRGB(10, 18, 13)
miniBtn.BorderSizePixel = 1
miniBtn.BorderColor3 = Color3.fromRGB(57, 255, 136)
miniBtn.Text = "SUX VR"
miniBtn.TextColor3 = Color3.fromRGB(57, 255, 136)
miniBtn.TextSize = 14
miniBtn.Font = Enum.Font.GothamBold
miniBtn.Visible = false
miniBtn.Parent = gui

local miniDragging = false
local miniWasDragged = false
local miniDragStart
local miniStartPos
local hasSavedMiniPos = false

miniBtn.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		miniDragging = true
		miniWasDragged = false
		miniDragStart = input.Position
		miniStartPos = miniBtn.Position
	end
end)

UIS.InputChanged:Connect(function(input)
	if miniDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		local delta = input.Position - miniDragStart
		if math.abs(delta.X) > 4 or math.abs(delta.Y) > 4 then
			miniWasDragged = true
		end
		miniBtn.Position = UDim2.new(
			miniStartPos.X.Scale,
			miniStartPos.X.Offset + delta.X,
			miniStartPos.Y.Scale,
			miniStartPos.Y.Offset + delta.Y
		)
		hasSavedMiniPos = true
	end
end)

UIS.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		if miniDragging then
			miniDragging = false
			if miniWasDragged then
				task.delay(0.05, function()
					miniWasDragged = false
				end)
			end
		end
	end
end)

minimizeBtn.Activated:Connect(function()
	playClick()
	if not hasSavedMiniPos then
		miniBtn.Position = main.Position
	end
	main.Visible = false
	miniBtn.Visible = true
end)

miniBtn.Activated:Connect(function()
	if miniWasDragged then
		miniWasDragged = false
		return
	end
	playClick()
	main.Visible = true
	miniBtn.Visible = false
end)

-- ESTADO Y VARIABLES DE FAKE VR

local vrEnabled = false
local anchorBody = false
local heightOffset = 0
local vrConn = nil
local savedMotors = {}

local leftStickVec = Vector2.zero
local rightStickVec = Vector2.zero
local headStickVec = Vector2.zero

-- CREADOR DE MINI JOYSTICK (CON BOTON SENSOR DEDICADO)

local function createMiniJoystick(labelText, xPos, yPos, onUpdate)
	local container = Instance.new("Frame")
	container.Size = UDim2.new(0, 106, 0, 126)
	container.Position = UDim2.new(0, xPos, 0, yPos)
	container.BackgroundColor3 = Color3.fromRGB(18, 38, 26)
	container.BorderSizePixel = 1
	container.BorderColor3 = Color3.fromRGB(36, 130, 74)
	container.Active = true
	container.ZIndex = 2
	container.Parent = main

	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, 0, 0, 20)
	lbl.Position = UDim2.new(0, 0, 0, 2)
	lbl.BackgroundTransparency = 1
	lbl.Text = labelText
	lbl.TextColor3 = Color3.fromRGB(57, 255, 136)
	lbl.TextSize = 11
	lbl.Font = Enum.Font.GothamBold
	lbl.ZIndex = 3
	lbl.Parent = container

	local padSize = 84
	local knobSize = 30
	local maxRadius = (padSize - knobSize) * 0.5

	local pad = Instance.new("Frame")
	pad.Size = UDim2.new(0, padSize, 0, padSize)
	pad.Position = UDim2.new(0.5, -padSize * 0.5, 0, 26)
	pad.BackgroundColor3 = Color3.fromRGB(10, 18, 13)
	pad.BorderSizePixel = 1
	pad.BorderColor3 = Color3.fromRGB(57, 255, 136)
	pad.ZIndex = 3
	pad.Parent = container

	local padCorner = Instance.new("UICorner")
	padCorner.CornerRadius = UDim.new(1, 0)
	padCorner.Parent = pad

	local knob = Instance.new("Frame")
	knob.Size = UDim2.new(0, knobSize, 0, knobSize)
	knob.Position = UDim2.new(0.5, -knobSize * 0.5, 0.5, -knobSize * 0.5)
	knob.BackgroundColor3 = Color3.fromRGB(57, 255, 136)
	knob.BorderSizePixel = 0
	knob.ZIndex = 4
	knob.Parent = pad

	local knobCorner = Instance.new("UICorner")
	knobCorner.CornerRadius = UDim.new(1, 0)
	knobCorner.Parent = knob

	local sensorBtn = Instance.new("TextButton")
	sensorBtn.Size = UDim2.new(1, 0, 1, 0)
	sensorBtn.Position = UDim2.new(0, 0, 0, 0)
	sensorBtn.BackgroundTransparency = 1
	sensorBtn.Text = ""
	sensorBtn.AutoButtonColor = false
	sensorBtn.Active = true
	sensorBtn.ZIndex = 5
	sensorBtn.Parent = pad

	local holding = false
	local activeInput = nil

	local function updateFromPos(pos2D)
		local center = pad.AbsolutePosition + (pad.AbsoluteSize * 0.5)
		local delta = pos2D - center
		if delta.Magnitude > maxRadius then
			delta = delta.Unit * maxRadius
		end
		knob.Position = UDim2.new(0.5, delta.X - (knobSize * 0.5), 0.5, delta.Y - (knobSize * 0.5))
		local norm = Vector2.new(delta.X / maxRadius, -(delta.Y / maxRadius))
		onUpdate(norm)
	end

	local function resetKnob()
		holding = false
		activeInput = nil
		knob.Position = UDim2.new(0.5, -knobSize * 0.5, 0.5, -knobSize * 0.5)
		onUpdate(Vector2.zero)
	end

	sensorBtn.MouseButton1Down:Connect(function()
		holding = true
		local mouseLoc = UIS:GetMouseLocation()
		updateFromPos(mouseLoc)
	end)

	sensorBtn.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			holding = true
			activeInput = input
			updateFromPos(input.Position)
		end
	end)

	UIS.InputChanged:Connect(function(input)
		if not holding then return end
		if activeInput and input == activeInput and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			updateFromPos(input.Position)
		elseif not activeInput and input.UserInputType == Enum.UserInputType.MouseMovement then
			updateFromPos(input.Position)
		end
	end)

	sensorBtn.MouseButton1Up:Connect(function()
		resetKnob()
	end)

	UIS.InputEnded:Connect(function(input)
		if not holding then return end
		if activeInput and input == activeInput then
			resetKnob()
		elseif not activeInput and input.UserInputType == Enum.UserInputType.MouseButton1 then
			resetKnob()
		end
	end)

	return resetKnob
end

local resetLeftKnob = createMiniJoystick("MANO IZQ", 12, 82, function(v)
	leftStickVec = v
end)

local resetRightKnob = createMiniJoystick("MANO DER", 127, 82, function(v)
	rightStickVec = v
end)

local resetHeadKnob = createMiniJoystick("CABEZA", 242, 82, function(v)
	headStickVec = v
end)

-- FUNCIONES DE PERSONAJE Y MOTOR6D

local function saveAndDisableAnimations(char)
	local hum = char:FindFirstChildOfClass("Humanoid")
	local animator = hum and hum:FindFirstChildOfClass("Animator")
	if animator then
		for _, track in ipairs(animator:GetPlayingAnimationTracks()) do
			track:Stop(0)
		end
	end

	for _, desc in ipairs(char:GetDescendants()) do
		if desc:IsA("Motor6D") then
			if desc.Name == "Right Shoulder" or desc.Name == "Left Shoulder" or desc.Name == "Neck"
				or desc.Name == "RightShoulder" or desc.Name == "LeftShoulder"
				or desc.Name == "RightElbow" or desc.Name == "LeftElbow" then
				if not savedMotors[desc] then
					savedMotors[desc] = { C0 = desc.C0, C1 = desc.C1 }
				end
			end
		end
	end
end

local function restoreCharacter(char)
	for motor, orig in pairs(savedMotors) do
		if motor and motor.Parent then
			motor.C0 = orig.C0
			motor.C1 = orig.C1
		end
	end
	table.clear(savedMotors)

	if char then
		local hrp = char:FindFirstChild("HumanoidRootPart")
		if hrp then
			hrp.Anchored = false
		end
	end
end

local function updateFakeVR()
	if not vrEnabled then return end
	local char = player.Character
	if not char then return end

	local hrp = char:FindFirstChild("HumanoidRootPart")
	local hum = char:FindFirstChildOfClass("Humanoid")
	if not hrp or not hum or hum.Health <= 0 then return end

	hrp.Anchored = anchorBody
	player.CameraMode = Enum.CameraMode.Classic

	local leftTarget = Vector3.new(-1.35 + (leftStickVec.X * 1.6), 0.35 + heightOffset, -0.4 - (leftStickVec.Y * 2.0))
	local rightTarget = Vector3.new(1.35 + (rightStickVec.X * 1.6), 0.35 + heightOffset, -0.4 - (rightStickVec.Y * 2.0))

	-- R6
	local torso = char:FindFirstChild("Torso")
	if torso then
		local neck = torso:FindFirstChild("Neck")
		local rShoulder = torso:FindFirstChild("Right Shoulder")
		local lShoulder = torso:FindFirstChild("Left Shoulder")

		if neck and savedMotors[neck] then
			neck.C0 = savedMotors[neck].C0 * CFrame.Angles(math.clamp(headStickVec.Y * 0.65, -0.7, 0.7), 0, math.clamp(-headStickVec.X * 1.1, -1.1, 1.1))
		end

		if rShoulder and savedMotors[rShoulder] then
			if rightStickVec.Magnitude > 0.02 or math.abs(heightOffset) > 0.01 then
				local shoulderOrigin = Vector3.new(1, 0.5, 0)
				local aimCF = CFrame.lookAt(shoulderOrigin, rightTarget)
				rShoulder.C0 = aimCF * CFrame.Angles(0, math.pi / 2, 0) * CFrame.new(0, -0.5, 0)
			else
				rShoulder.C0 = savedMotors[rShoulder].C0
			end
		end

		if lShoulder and savedMotors[lShoulder] then
			if leftStickVec.Magnitude > 0.02 or math.abs(heightOffset) > 0.01 then
				local shoulderOrigin = Vector3.new(-1, 0.5, 0)
				local aimCF = CFrame.lookAt(shoulderOrigin, leftTarget)
				lShoulder.C0 = aimCF * CFrame.Angles(0, -math.pi / 2, 0) * CFrame.new(0, -0.5, 0)
			else
				lShoulder.C0 = savedMotors[lShoulder].C0
			end
		end
		return
	end

	-- R15
	local head = char:FindFirstChild("Head")
	local neckR15 = head and head:FindFirstChild("Neck")
	if neckR15 and savedMotors[neckR15] then
		neckR15.C0 = savedMotors[neckR15].C0 * CFrame.Angles(math.clamp(headStickVec.Y * 0.65, -0.7, 0.7), math.clamp(-headStickVec.X * 1.1, -1.1, 1.1), 0)
	end

	local rUpper = char:FindFirstChild("RightUpperArm")
	local rShoulder15 = rUpper and rUpper:FindFirstChild("RightShoulder")
	local rLower = char:FindFirstChild("RightLowerArm")
	local rElbow15 = rLower and rLower:FindFirstChild("RightElbow")

	if rShoulder15 and savedMotors[rShoulder15] then
		if rightStickVec.Magnitude > 0.02 or math.abs(heightOffset) > 0.01 then
			local origin = Vector3.new(1, 0.6, 0)
			local aimCF = CFrame.lookAt(origin, rightTarget)
			rShoulder15.C0 = CFrame.new(savedMotors[rShoulder15].C0.Position) * aimCF.Rotation * CFrame.Angles(math.pi / 2, 0, 0)
			if rElbow15 and savedMotors[rElbow15] then
				rElbow15.C0 = CFrame.new(savedMotors[rElbow15].C0.Position)
			end
		else
			rShoulder15.C0 = savedMotors[rShoulder15].C0
			if rElbow15 and savedMotors[rElbow15] then
				rElbow15.C0 = savedMotors[rElbow15].C0
			end
		end
	end

	local lUpper = char:FindFirstChild("LeftUpperArm")
	local lShoulder15 = lUpper and lUpper:FindFirstChild("LeftShoulder")
	local lLower = char:FindFirstChild("LeftLowerArm")
	local lElbow15 = lLower and lLower:FindFirstChild("LeftElbow")

	if lShoulder15 and savedMotors[lShoulder15] then
		if leftStickVec.Magnitude > 0.02 or math.abs(heightOffset) > 0.01 then
			local origin = Vector3.new(-1, 0.6, 0)
			local aimCF = CFrame.lookAt(origin, leftTarget)
			lShoulder15.C0 = CFrame.new(savedMotors[lShoulder15].C0.Position) * aimCF.Rotation * CFrame.Angles(math.pi / 2, 0, 0)
			if lElbow15 and savedMotors[lElbow15] then
				lElbow15.C0 = CFrame.new(savedMotors[lElbow15].C0.Position)
			end
		else
			lShoulder15.C0 = savedMotors[lShoulder15].C0
			if lElbow15 and savedMotors[lElbow15] then
				lElbow15.C0 = savedMotors[lElbow15].C0
			end
		end
	end
end

-- BOTONES SUPERIORES E INFERIORES

local toggleVrBtn = Instance.new("TextButton")
toggleVrBtn.Size = UDim2.new(0, 170, 0, 32)
toggleVrBtn.Position = UDim2.new(0, 12, 0, 42)
toggleVrBtn.BackgroundColor3 = Color3.fromRGB(18, 38, 26)
toggleVrBtn.BorderSizePixel = 1
toggleVrBtn.BorderColor3 = Color3.fromRGB(36, 130, 74)
toggleVrBtn.Text = "VR: OFF [V]"
toggleVrBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleVrBtn.TextSize = 12
toggleVrBtn.Font = Enum.Font.GothamBold
toggleVrBtn.ZIndex = 3
toggleVrBtn.Parent = main

local anchorBtn = Instance.new("TextButton")
anchorBtn.Size = UDim2.new(0, 158, 0, 32)
anchorBtn.Position = UDim2.new(0, 190, 0, 42)
anchorBtn.BackgroundColor3 = Color3.fromRGB(18, 38, 26)
anchorBtn.BorderSizePixel = 1
anchorBtn.BorderColor3 = Color3.fromRGB(36, 130, 74)
anchorBtn.Text = "QUIETO: OFF"
anchorBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
anchorBtn.TextSize = 12
anchorBtn.Font = Enum.Font.GothamBold
anchorBtn.ZIndex = 3
anchorBtn.Parent = main

local resetSticksBtn = Instance.new("TextButton")
resetSticksBtn.Size = UDim2.new(0, 162, 0, 30)
resetSticksBtn.Position = UDim2.new(0, 12, 0, 216)
resetSticksBtn.BackgroundColor3 = Color3.fromRGB(18, 38, 26)
resetSticksBtn.BorderSizePixel = 1
resetSticksBtn.BorderColor3 = Color3.fromRGB(36, 130, 74)
resetSticksBtn.Text = "CENTRAR JOYSTICKS [R]"
resetSticksBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
resetSticksBtn.TextSize = 11
resetSticksBtn.Font = Enum.Font.GothamBold
resetSticksBtn.ZIndex = 3
resetSticksBtn.Parent = main

local heightBtn = Instance.new("TextButton")
heightBtn.Size = UDim2.new(0, 166, 0, 30)
heightBtn.Position = UDim2.new(0, 182, 0, 216)
heightBtn.BackgroundColor3 = Color3.fromRGB(18, 38, 26)
heightBtn.BorderSizePixel = 1
heightBtn.BorderColor3 = Color3.fromRGB(36, 130, 74)
heightBtn.Text = "ALTURA: 0.0 [E / Q]"
heightBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
heightBtn.TextSize = 11
heightBtn.Font = Enum.Font.GothamBold
heightBtn.ZIndex = 3
heightBtn.Parent = main

local infoLabel = Instance.new("TextLabel")
infoLabel.Size = UDim2.new(1, -24, 0, 34)
infoLabel.Position = UDim2.new(0, 12, 0, 252)
infoLabel.BackgroundTransparency = 1
infoLabel.Text = "Arrastra cada joystick para mover Mano Izq, Mano Der o Cabeza."
infoLabel.TextColor3 = Color3.fromRGB(130, 255, 178)
infoLabel.TextSize = 11
infoLabel.TextWrapped = true
infoLabel.Font = Enum.Font.Gotham
infoLabel.ZIndex = 3
infoLabel.Parent = main

local function updateHeightLabel()
	heightBtn.Text = string.format("ALTURA: %.1f [E / Q]", heightOffset)
end

local function resetAllSticksAndHeight()
	resetLeftKnob()
	resetRightKnob()
	resetHeadKnob()
	heightOffset = 0
	updateHeightLabel()
end

local function setFakeVR(state)
	vrEnabled = state
	toggleVrBtn.Text = vrEnabled and "VR: ON [V]" or "VR: OFF [V]"
	toggleVrBtn.BackgroundColor3 = vrEnabled
		and Color3.fromRGB(38, 165, 88)
		or Color3.fromRGB(18, 38, 26)
	toggleVrBtn.TextColor3 = vrEnabled
		and Color3.fromRGB(10, 18, 13)
		or Color3.fromRGB(255, 255, 255)

	if vrConn then
		vrConn:Disconnect()
		vrConn = nil
	end

	local char = player.Character
	if vrEnabled then
		if char then
			saveAndDisableAnimations(char)
		end
		vrConn = RunService.Stepped:Connect(updateFakeVR)
	else
		restoreCharacter(char)
	end
end

toggleVrBtn.Activated:Connect(function()
	playClick()
	setFakeVR(not vrEnabled)
end)

anchorBtn.Activated:Connect(function()
	playClick()
	anchorBody = not anchorBody
	anchorBtn.Text = anchorBody and "QUIETO: ON" or "QUIETO: OFF"
	anchorBtn.BackgroundColor3 = anchorBody
		and Color3.fromRGB(38, 165, 88)
		or Color3.fromRGB(18, 38, 26)
	anchorBtn.TextColor3 = anchorBody
		and Color3.fromRGB(10, 18, 13)
		or Color3.fromRGB(255, 255, 255)
end)

resetSticksBtn.Activated:Connect(function()
	playClick()
	resetAllSticksAndHeight()
end)

heightBtn.Activated:Connect(function()
	playClick()
	heightOffset = heightOffset + 0.35
	if heightOffset > 2.1 then
		heightOffset = -1.4
	end
	updateHeightLabel()
end)

UIS.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	if input.KeyCode == Enum.KeyCode.V then
		setFakeVR(not vrEnabled)
	elseif input.KeyCode == Enum.KeyCode.E and vrEnabled then
		heightOffset = math.clamp(heightOffset + 0.35, -1.75, 2.45)
		updateHeightLabel()
	elseif input.KeyCode == Enum.KeyCode.Q and vrEnabled then
		heightOffset = math.clamp(heightOffset - 0.35, -1.75, 2.45)
		updateHeightLabel()
	elseif input.KeyCode == Enum.KeyCode.R and vrEnabled then
		resetAllSticksAndHeight()
	end
end)

player.CharacterAdded:Connect(function(newChar)
	table.clear(savedMotors)
	if vrEnabled then
		newChar:WaitForChild("HumanoidRootPart", 5)
		task.wait(0.2)
		saveAndDisableAnimations(newChar)
	end
end)

closeBtn.Activated:Connect(function()
	playClick()
	setFakeVR(false)
	gui:Destroy()
end)

--========================================
-- FIN SUX F VR BY GEMINI
--========================================