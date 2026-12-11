-- This file was generated at discord.gg/syncrypt

local t1 = {}
local unpack_ = unpack or table.unpack
local t2 = {
	value1 = game:GetService("ReplicatedStorage")
}
local Players = game:GetService("Players")

t2.value2 = game:GetService("RunService")

local UserInputService = game:GetService("UserInputService")

t2.value3 = game:GetService("CoreGui")
t2.value4 = game:GetService("Lighting")
t2.value5 = Players.LocalPlayer
t2.value6 = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()

local v6 = (function()
	local HttpService = game:GetService("HttpService")
	local t3 = {
		Folder = "FluentSettings",
		Ignore = {}
	}

	t3.Parser = {
		Toggle = {
			Save = function(p1, p2)
				return {
					type = "Toggle",
					idx = p1,
					value = p2.Value
				}
			end,
			Load = function(p3, p4)
				if not t3.Options[p3] then
					return
				end

				t3.Options[p3]:SetValue(p4.value)
			end
		},
		Slider = {
			Save = function(p5, p6)
				local Value = p6.Value

				return {
					type = "Slider",
					idx = p5,
					value = tostring(Value)
				}
			end,
			Load = function(p7, p8)
				if not t3.Options[p7] then
					return
				end

				t3.Options[p7]:SetValue(p8.value)
			end
		},
		Dropdown = {
			Save = function(p9, p10)
				return {
					type = "Dropdown",
					idx = p9,
					value = p10.Value,
					mutli = p10.Multi
				}
			end,
			Load = function(p11, p12)
				if not t3.Options[p11] then
					return
				end

				t3.Options[p11]:SetValue(p12.value)
			end
		},
		Colorpicker = {
			Save = function(p13, p14)
				return {
					type = "Colorpicker",
					idx = p13,
					value = p14.Value:ToHex(),
					transparency = p14.Transparency
				}
			end,
			Load = function(p15, p16)
				if not t3.Options[p15] then
					return
				end

				t3.Options[p15]:SetValueRGB(Color3.fromHex(p16.value), p16.transparency)
			end
		},
		Keybind = {
			Save = function(p17, p18)
				return {
					type = "Keybind",
					idx = p17,
					mode = p18.Mode,
					key = p18.Value
				}
			end,
			Load = function(p19, p20)
				if not t3.Options[p19] then
					return
				end

				t3.Options[p19]:SetValue(p20.key, p20.mode)
			end
		},
		Input = {
			Save = function(p21, p22)
				return {
					type = "Input",
					idx = p21,
					text = p22.Value
				}
			end,
			Load = function(p23, p24)
				local v10 = t3.Options[p23]

				if v10 then
					local text = p24.text

					v10 = type(text) == "string"
				end

				if not v10 then
					return
				end

				t3.Options[p23]:SetValue(p24.text)
			end
		}
	}

	function t3.SetIgnoreIndexes(p25, p26)
		local next_ = next
		local key = nil

		while true do
			local v14

			key, v14 = next_(p26, key)

			if not key then
				break
			end

			p25.Ignore[v14] = true
		end
	end
	function t3.SetFolder(p27, p28)
		p27.Folder = p28
		p27:BuildFolderTree()
	end
	function t3.Save(p29, p30)
		if p30 then
			local v15 = p29.Folder .. "/settings/" .. p30 .. ".json"
			local next_ = next
			local Options = t3.Options
			local key = nil
			local t4 = {
				objects = {}
			}

			while true do
				local v20

				key, v20 = next_(Options, key)

				if not key then
					break
				end

				if p29.Parser[v20.Type] and not p29.Ignore[key] then
					local objects = t4.objects
					local Save = p29.Parser[v20.Type].Save

					table.insert(objects, Save(key, v20))
				end
			end

			local t5 = { pcall(HttpService.JSONEncode, HttpService, t4) }
			local v24 = t5[2]

			if t5[1] then
				writefile(v15, v24)

				return true
			else
				return false, "failed to encode data"
			end
		else
			return false, "no config file is selected"
		end
	end
	function t3.Load(p31, p32)
		if not p32 then
			return false, "no config file is selected"
		end

		local v25 = p31.Folder .. "/settings/" .. p32 .. ".json"

		if not isfile(v25) then
			return false, "invalid file"
		end

		local t6 = { pcall(HttpService.JSONDecode, HttpService, readfile(v25)) }
		local v27 = t6[2]

		if not t6[1] then
			return false, "decode error"
		end

		local next_ = next
		local objects = v27.objects
		local key = nil

		while true do
			local v31

			key, v31 = next_(objects, key)

			if not key then
				break
			end

			if p31.Parser[v31.type] then
				task.spawn(function()
					p31.Parser[v31.type].Load(v31.idx, v31)
				end)
			end
		end

		return true
	end
	function t3.IgnoreThemeSettings(p33)
		p33:SetIgnoreIndexes({
			"InterfaceTheme",
			"AcrylicToggle",
			"TransparentToggle",
			"MenuKeybind"
		})
	end
	function t3.BuildFolderTree(p34)
		local t7 = { p34.Folder, p34.Folder .. "/settings" }

		for i = 1, #t7 do
			local v34 = t7[i]

			if not isfolder(v34) then
				makefolder(v34)
			end
		end
	end
	function t3.RefreshConfigList(p35)
		local v35 = listfiles(p35.Folder .. "/settings")
		local t8 = {}

		for i = 1, #v35 do
			local v38 = v35[i]

			if v38:sub(-5) == ".json" then
				local pos = v38:find(".json", 1, true)
				local v40 = v38:sub(pos, pos)
				local v41 = pos

				while true do
					local v42 = v40 ~= "/"

					if v42 then
						if v40 == "\\" then
							v42 = false
						else
							v42 = v40 ~= ""
						end
					end

					if not v42 then
						break
					end

					pos = pos - 1
					v40 = v38:sub(pos, pos)
				end

				if v40 == "/" and true or v40 == "\\" then
					local v43 = v38:sub(pos + 1, v41 - 1)

					if v43 ~= "options" then
						table.insert(t8, v43)
					end
				end
			end
		end

		return t8
	end
	function t3.SetLibrary(p36, p37)
		p36.Library = p37
		p36.Options = p37.Options
	end
	function t3.LoadAutoloadConfig(p38)
		if not isfile(p38.Folder .. "/settings/autoload.txt") then
			return
		end

		local v44 = readfile(p38.Folder .. "/settings/autoload.txt")
		local v45, failedToLoadAutoloadConfig = p38:Load(v44)

		if not v45 then
			local Library = p38.Library
			local t9 = {
				Title = "Interface",
				Content = "Config loader",
				SubContent = "Failed to load autoload config: " .. failedToLoadAutoloadConfig,
				Duration = 7
			}

			return Library.Notify(Library, t9)
		end

		local Library = p38.Library
		local string_ = string

		Library.Notify(Library, {
			Title = "Interface",
			Content = "Config loader",
			SubContent = string_.format("Auto loaded config %q", v44),
			Duration = 7
		})
	end
	function t3.BuildConfigSection(p39, p40)
		local Library = p39.Library

		assert(Library, "Must set SaveManager.Library")

		local Configuration = p40:AddSection("Configuration")

		Configuration:AddInput("SaveManager_ConfigName", {
			Title = "Config name"
		})
		Configuration:AddDropdown("SaveManager_ConfigList", {
			Title = "Config list",
			Values = p39:RefreshConfigList(),
			AllowNull = true
		})

		local t10 = {
			Title = "Create config",
			Callback = function()
				local Value = t3.Options.SaveManager_ConfigName.Value

				if Value:gsub(" ", "") == "" then
					local Library2 = p39.Library

					return Library2.Notify(Library2, {
						Title = "Interface",
						Content = "Config loader",
						SubContent = "Invalid config name (empty)",
						Duration = 7
					})
				else
					local v56, failedToSaveConfig = p39:Save(Value)

					if v56 then
						local Library2 = p39.Library
						local string_ = string

						Library2.Notify(Library2, {
							Title = "Interface",
							Content = "Config loader",
							SubContent = string_.format("Created config %q", Value),
							Duration = 7
						})

						local v60 = p39

						t3.Options.SaveManager_ConfigList:SetValues(unpack_({ v60.RefreshConfigList(v60) }))
						t3.Options.SaveManager_ConfigList:SetValue(nil)

						return
					else
						local Library2 = p39.Library
						local t11 = {
							Title = "Interface",
							Content = "Config loader",
							SubContent = "Failed to save config: " .. failedToSaveConfig,
							Duration = 7
						}

						return Library2.Notify(Library2, t11)
					end
				end
			end
		}

		Configuration.AddButton(Configuration, t10)

		local t12 = {
			Title = "Load config",
			Callback = function()
				local Value = t3.Options.SaveManager_ConfigList.Value
				local t13 = { p39:Load(Value) }
				local failedToLoadConfig = t13[2]

				if t13[1] then
					local Library2 = p39.Library

					Library2.Notify(Library2, {
						Title = "Interface",
						Content = "Config loader",
						SubContent = string.format("Loaded config %q", Value),
						Duration = 7
					})
				else
					local Library2 = p39.Library
					local t14 = {
						Title = "Interface",
						Content = "Config loader",
						SubContent = "Failed to load config: " .. failedToLoadConfig,
						Duration = 7
					}

					return Library2.Notify(Library2, t14)
				end
			end
		}

		Configuration.AddButton(Configuration, t12)
		Configuration:AddButton({
			Title = "Overwrite config",
			Callback = function()
				local Value = t3.Options.SaveManager_ConfigList.Value
				local v71, failedToOverwriteConfig = p39:Save(Value)

				if v71 then
					p39.Library:Notify({
						Title = "Interface",
						Content = "Config loader",
						SubContent = string.format("Overwrote config %q", Value),
						Duration = 7
					})
				else
					local Library2 = p39.Library
					local t15 = {
						Title = "Interface",
						Content = "Config loader",
						SubContent = "Failed to overwrite config: " .. failedToOverwriteConfig,
						Duration = 7
					}

					return Library2.Notify(Library2, t15)
				end
			end
		})

		local t16 = {
			Title = "Refresh list",
			Callback = function()
				t3.Options.SaveManager_ConfigList:SetValues(unpack_({ p39:RefreshConfigList() }))
				t3.Options.SaveManager_ConfigList:SetValue(nil)
			end
		}

		Configuration.AddButton(Configuration, t16)

		local v76 = nil

		v76 = Configuration:AddButton({
			Title = "Set as autoload",
			Description = "Current autoload config: none",
			Callback = function()
				local Value = t3.Options.SaveManager_ConfigList.Value

				writefile(p39.Folder .. "/settings/autoload.txt", Value)
				v76:SetDesc("Current autoload config: " .. Value)
				p39.Library:Notify({
					Title = "Interface",
					Content = "Config loader",
					SubContent = string.format("Set %q to auto load", Value),
					Duration = 7
				})
			end
		})

		if not isfile(p39.Folder .. "/settings/autoload.txt") then
			t3:SetIgnoreIndexes({ "SaveManager_ConfigList", "SaveManager_ConfigName" })

			return
		end

		v76:SetDesc("Current autoload config: " .. readfile(p39.Folder .. "/settings/autoload.txt"))
		t3:SetIgnoreIndexes({ "SaveManager_ConfigList", "SaveManager_ConfigName" })
	end

	t3:BuildFolderTree()

	return t3
end)()
local v78 = (function()
	local game_ = game
	local v80 = game_.GetService(game_, "HttpService")
	local v_u_151
	local t17 = {
		Folder = "FluentSettings",
		Settings = {
			Theme = "Dark",
			Acrylic = true,
			Transparency = true,
			MenuKeybind = "LeftControl"
		},
		SetFolder = function(p41, p42)
			p41.Folder = p42
			p41:BuildFolderTree()
		end,
		SetLibrary = function(p43, p44)
			p43.Library = p44
		end,
		BuildFolderTree = function(p45)
			local parts = p45.Folder:split("/")
			local t18 = {}

			for i = 1, #parts do
				t18[#t18 + 1] = table.concat(parts, "/", 1, i)
			end

			local Folder = p45.Folder

			table.insert(t18, Folder)

			local v86 = p45.Folder .. "/settings"

			table.insert(t18, v86)

			for i = 1, #t18 do
				local v88 = t18[i]

				if not isfolder(v88) then
					makefolder(v88)
				end
			end
		end,
		SaveSettings = function(p46)
			writefile(p46.Folder .. "/options.json", v80:JSONEncode(v_u_151.Settings))
		end,
		LoadSettings = function(p47)
			local v89 = p47.Folder .. "/options.json"

			if not isfile(v89) then
				return
			end

			local v90 = readfile(v89)
			local ok, result = pcall(v80.JSONDecode, v80, v90)

			if not ok then
				return
			end

			local next_ = next
			local key = nil

			while true do
				local v95

				key, v95 = next_(result, key)

				if not key then
					break
				end

				v_u_151.Settings[key] = v95
			end
		end,
		BuildInterfaceSection = function(p48, p49)
			local Library = p48.Library

			assert(Library, "Must set InterfaceManager.Library")

			local Library2 = p48.Library
			local Settings = v_u_151.Settings

			v_u_151:LoadSettings()

			local Interface = p49:AddSection("Interface")

			Interface.AddDropdown(Interface, "InterfaceTheme", {
				Title = "Theme",
				Description = "Changes the interface theme.",
				Values = Library2.Themes,
				Default = Settings.Theme,
				Callback = function(p50)
					Library2:SetTheme(p50)
					Settings.Theme = p50
					v_u_151:SaveSettings()
				end
			}):SetValue(Settings.Theme)

			if Library2.UseAcrylic then
				Interface:AddToggle("AcrylicToggle", {
					Title = "Acrylic",
					Description = "The blurred background requires graphic quality 8+",
					Default = Settings.Acrylic,
					Callback = function(p51)
						Library2:ToggleAcrylic(p51)
						Settings.Acrylic = p51
						v_u_151:SaveSettings()
					end
				})
			end

			Interface.AddToggle(Interface, "TransparentToggle", {
				Title = "Transparency",
				Description = "Makes the interface transparent.",
				Default = Settings.Transparency,
				Callback = function(p52)
					Library2:ToggleTransparency(p52)
					Settings.Transparency = p52
					v_u_151:SaveSettings()
				end
			})

			local v100 = Interface.AddKeybind(Interface, "MenuKeybind", {
				Title = "Minimize Bind",
				Default = Settings.MenuKeybind
			})

			v100:OnChanged(function()
				Settings.MenuKeybind = v100.Value
				v_u_151:SaveSettings()
			end)
			Library2.MinimizeKeybind = v100
		end
	}

	v_u_151 = t17

	return t17
end)()
local value6 = t2.value6
local v102 = value6.CreateWindow(value6, {
	Title = "Deluxed Hub",
	SubTitle = "by VearyTry",
	TabWidth = 160,
	Size = UDim2.fromOffset(520, 460),
	Acrylic = true,
	Theme = "Dark",
	MinimizeKey = Enum.KeyCode.LeftControl
})
local v103 = v102:AddTab({
	Title = "Auto Farm",
	Icon = "cpu"
})
local v104 = v102:AddTab({
	Title = "Visuals",
	Icon = "eye"
})
local v105 = v102:AddTab({
	Title = "Movement",
	Icon = "arrow-up"
})
local v106 = v102:AddTab({
	Title = "Music",
	Icon = "music"
})
local v107 = v102.AddTab(v102, {
	Title = "Settings",
	Icon = "settings"
})

t2.value7 = {}
t2.value7.Enabled = false
t2.value7.AutoInteract = true
t2.value7.AutoTeleport = true
t2.value7.AutoElevator = true
t2.value7.UseSafeZone = true
t2.value7.SafeDistance = 45
t2.value7.CachedGenerators = {}
t2.value7.SafeZone = nil

function t2.value7.Init(p53)
	t2.value1:WaitForChild("Events"):WaitForChild("SkillcheckUpdate").OnClientInvoke = function(p54, ...)
		return p54 and p54:GetAttribute("MinigameType") == "Circle" and {
			hit = true,
			circle = "great"
		} or "supercomplete"
	end
	p53.SafeZone = workspace:FindFirstChild("AutoGenSafeZone")

	if not p53.SafeZone then
		p53.SafeZone = Instance.new("Part")
		p53.SafeZone.Name = "AutoGenSafeZone"
		p53.SafeZone.Size = Vector3.new(50, 1, 50)
		p53.SafeZone.Anchored = true
		p53.SafeZone.Transparency = 1
		p53.SafeZone.CanCollide = true
		p53.SafeZone.Parent = workspace
	end

	local ipairs_ = ipairs
	local workspace_ = workspace

	local function v110(descendant)
		local isModel = descendant:IsA("Model")

		if isModel then
			isModel = descendant:GetAttribute("MinigameType")
		end

		if not isModel then
			return
		end

		p53.CachedGenerators[descendant] = true
	end

	for _, descendant in ipairs_(workspace_.GetDescendants(workspace_)) do
		v110(descendant)
	end

	workspace.DescendantAdded:Connect(v110)
	workspace.DescendantRemoving:Connect(function(descendant)
		p53.CachedGenerators[descendant] = nil
	end)
	task.spawn(function()
		while task.wait(0.2) do
			if p53.Enabled then
				p53:Step()
			end
		end
	end)
end
function t2.value7.GetNearestMonsterDistance(_, p55)
	local CurrentRoom = workspace:FindFirstChild("CurrentRoom")

	if CurrentRoom then
		local GetChildren = CurrentRoom.GetChildren
		local v116, v117, v118 = pairs(GetChildren(CurrentRoom))
		local v119 = nil
		local Monsters, huge, PrimaryPart, Magnitude

		while true do
			v118, v181 = v116(v117, v118)

			if not v118 then
				break
			end

			if v181:IsA("Model") or v181:IsA("Folder") then
				if v181 then
					Monsters = v181:FindFirstChild("Monsters")

					if Monsters then
						huge = math.huge

						for _, child in pairs(Monsters.GetChildren(Monsters)) do
							if child:IsA("Model") then
								PrimaryPart = child.PrimaryPart or child:FindFirstChildWhichIsA("BasePart")

								if PrimaryPart then
									Magnitude = (PrimaryPart.Position - p55).Magnitude

									if Magnitude < huge then
										huge = Magnitude
									end
								end
							end
						end

						return huge
					else
						return math.huge
					end
				else
					return math.huge
				end
			end
		end

		local v126 = v119

		if v126 then
			Monsters = v126:FindFirstChild("Monsters")

			if Monsters then
				huge = math.huge

				for _, child in pairs(Monsters.GetChildren(Monsters)) do
					if child:IsA("Model") then
						PrimaryPart = child.PrimaryPart or child:FindFirstChildWhichIsA("BasePart")

						if PrimaryPart then
							Magnitude = (PrimaryPart.Position - p55).Magnitude

							if Magnitude < huge then
								huge = Magnitude
							end
						end
					end
				end

				return huge
			else
				return math.huge
			end
		else
			return math.huge
		end
	else
		return math.huge
	end
end
function t2.value7.GetGeneratorTargetCFrame(_, p56)
	local TeleportPositions = p56:FindFirstChild("TeleportPositions") or p56:FindFirstChild("TreadmillTeleportPositions")
	local v130

	if TeleportPositions then
		v130 = #TeleportPositions:GetChildren() > 0
	else
		v130 = TeleportPositions
	end

	if v130 then
		return TeleportPositions:GetChildren()[1].CFrame
	end

	local TeleportPosition = p56:FindFirstChild("TeleportPosition") or p56:FindFirstChild("TreadmillTeleportPosition")

	if TeleportPosition then
		return TeleportPosition.CFrame
	end

	local PrimaryPart = p56.PrimaryPart

	if not PrimaryPart then
		v188 = PrimaryPart or p56:GetPivot().Position

		return CFrame.new(v188) * CFrame.new(0, 0, 4)
	end

	PrimaryPart = p56.PrimaryPart.Position

	local Position = PrimaryPart or p56:GetPivot().Position

	return CFrame.new(Position) * CFrame.new(0, 0, 4)
end
function t2.value7.GoToSafeZone(p57, p58, p59)
	if not p57.UseSafeZone then
		return
	end

	local Position = p59.Position
	local key = next(p57.CachedGenerators)

	if key then
		local PrimaryPart = key.PrimaryPart

		if PrimaryPart then
			PrimaryPart = key.PrimaryPart.Position
		end

		Position = PrimaryPart or key:GetPivot().Position
	end

	p57.SafeZone.Position = Vector3.new(Position.X, Position.Y + 50, Position.Z)

	local v137 = p59.Position.Y - p57.SafeZone.Position.Y

	if not (math.abs(v137) > 10) then
		return
	end

	p58:PivotTo(p57.SafeZone.CFrame * CFrame.new(0, 3, 0))
end
function t2.value7.Step(p60)
	local Character = t2.value5.Character
	local HumanoidRootPart

	if Character then
		HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
	else
		HumanoidRootPart = Character
	end

	if not HumanoidRootPart then
		return
	end

	local Info = workspace:FindFirstChild("Info")
	local Panic

	if Info then
		Panic = Info:FindFirstChild("Panic")

		if Panic then
			Panic = Info.Panic.Value == true
		end
	else
		Panic = Info
	end

	local v142 = p60:GetNearestMonsterDistance(HumanoidRootPart.Position) < p60.SafeDistance
	local huge = math.huge
	local v144, v145, v146 = pairs(p60.CachedGenerators)
	local n1 = 0
	local n2 = 0
	local v149 = false
	local v150 = nil
	local v151 = nil

	while true do
		v146 = v144(v145, v146)

		if not v146 then
			break
		end

		local Stats, Magnitude

		if v146:IsDescendantOf(workspace) then
			n1 = n1 + 1
			Stats = v146:FindFirstChild("Stats")

			if Stats then
				local Completed = Stats:FindFirstChild("Completed")
				local ActivePlayer = Stats:FindFirstChild("ActivePlayer")
				local v156

				if ActivePlayer then
					v156 = ActivePlayer.Value == Character
				else
					v156 = ActivePlayer
				end

				if v156 then
					v149 = true
				else
					Stats = v150
				end

				if Completed then
					Completed = not Completed.Value
				end

				if Completed then
					n2 = n2 + 1

					if ActivePlayer then
						ActivePlayer = ActivePlayer.Value == nil
					end

					if ActivePlayer then
						local PrimaryPart = v146.PrimaryPart

						if PrimaryPart then
							PrimaryPart = v146.PrimaryPart.Position
						end

						local Position = PrimaryPart or v146:GetPivot().Position

						if p60:GetNearestMonsterDistance(Position) >= p60.SafeDistance then
							Magnitude = (Position - HumanoidRootPart.Position).Magnitude

							if Magnitude < huge then
								v151 = v146
							else
								Magnitude = huge
							end
						else
							Magnitude = huge
						end
					else
						Magnitude = huge
					end
				else
					Magnitude = huge
				end
			else
				Stats = v150
				Magnitude = huge
			end
		else
			p60.CachedGenerators[v146] = nil
			Stats = v150
			Magnitude = huge
		end

		v150 = Stats
		huge = Magnitude
	end

	local v159

	if v149 then
		v159 = v142 or Panic
	else
		v159 = v149
	end

	if v159 then
		local StopInteracting = v150:FindFirstChild("StopInteracting")
		local isRemoteEvent

		if StopInteracting then
			isRemoteEvent = StopInteracting:IsA("RemoteEvent")
		else
			isRemoteEvent = StopInteracting
		end

		if isRemoteEvent then
			StopInteracting:FireServer()
			v149 = false
		else
			v149 = false
		end
	end

	local AutoElevator = p60.AutoElevator

	if AutoElevator then
		if not Panic then
			if n1 > 0 then
				Panic = n2 == 0
			else
				Panic = false
			end
		end
	else
		Panic = AutoElevator
	end

	if Panic then
		local Elevators = workspace:FindFirstChild("Elevators")

		if Elevators then
			Elevators = Elevators:FindFirstChild("Elevator")
		end

		if not Elevators then
			return
		end

		local PrimaryPart = Elevators.PrimaryPart

		if PrimaryPart then
			PrimaryPart = Elevators.PrimaryPart.CFrame
		end

		local pivot = PrimaryPart or Elevators:GetPivot()

		if not ((HumanoidRootPart.Position - pivot.Position).Magnitude > 8) then
			return
		end

		Character:PivotTo(pivot * CFrame.new(0, 3, 0))
	else
		if n1 == 0 then
			return
		end

		local v166 = not v149

		if v166 then
			v166 = p60.AutoTeleport
		end

		if v166 then
			if v151 then
				local generatorTargetCFrame = p60:GetGeneratorTargetCFrame(v151)

				if (generatorTargetCFrame.Position - HumanoidRootPart.Position).Magnitude > 5 then
					Character:PivotTo(generatorTargetCFrame)
					task.wait(0.3)
				end
			else
				p60:GoToSafeZone(Character, HumanoidRootPart)
			end
		end

		local AutoInteract = p60.AutoInteract

		if AutoInteract then
			local v169 = HumanoidRootPart.Position.Y - p60.SafeZone.Position.Y

			AutoInteract = math.abs(v169) > 10
		end

		if not AutoInteract then
			return
		end

		for k in pairs(p60.CachedGenerators) do
			local Stats = k:FindFirstChild("Stats")

			if Stats then
				local Completed = Stats:FindFirstChild("Completed")
				local ActivePlayer = Stats:FindFirstChild("ActivePlayer")

				if Completed then
					Completed = not Completed.Value
				end

				if Completed then
					if ActivePlayer then
						ActivePlayer = ActivePlayer.Value == nil and true or ActivePlayer.Value == Character
					end

					if ActivePlayer then
						local PrimaryPart = k.PrimaryPart

						if PrimaryPart then
							PrimaryPart = k.PrimaryPart.Position
						end

						local Position = PrimaryPart or k:GetPivot().Position
						local ProximityPrompt = k:FindFirstChildWhichIsA("ProximityPrompt", true)
						local Enabled

						if ProximityPrompt then
							Enabled = ProximityPrompt.Enabled

							if Enabled then
								Enabled = (Position - HumanoidRootPart.Position).Magnitude <= ProximityPrompt.MaxActivationDistance + 2
							end
						else
							Enabled = ProximityPrompt
						end

						if Enabled then
							fireproximityprompt(ProximityPrompt, 1)
						end
					end
				end
			end
		end
	end
end

t2.value7:Init()
t2.value8 = {}
t2.value8.Enabled = false
t2.value8.Color = Color3.fromRGB(0, 255, 0)
t2.value8.Objects = {}
t2.value8.CurrentFolder = nil
t2.value8.Connections = {}

function t2.value8.GetCurrentMap(_)
	local CurrentRoom = workspace:FindFirstChild("CurrentRoom")

	if CurrentRoom then
		local GetChildren = CurrentRoom.GetChildren

		for _, v in pairs(GetChildren(CurrentRoom)) do
			if v:IsA("Model") or v:IsA("Folder") then
				return v
			end
		end

		return nil
	else
		return nil
	end
end
function t2.value8.GetGeneratorsFolder(p61)
	local currentMap = p61:GetCurrentMap()

	if currentMap then
		return currentMap.FindFirstChild(currentMap, "Generators")
	else
		return nil
	end
end
function t2.value8.AddESP(p62, p63)
	if p62.Enabled then
		if p62.Objects[p63] then
			return
		else
			local Highlight = Instance.new("Highlight")

			Highlight.Adornee = p63
			Highlight.FillColor = p62.Color
			Highlight.FillTransparency = 0.5
			Highlight.OutlineColor = p62.Color
			Highlight.OutlineTransparency = 0
			Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
			Highlight.Parent = t2.value3
			p62.Objects[p63] = Highlight

			return
		end
	end
end
function t2.value8.RemoveESP(p64, p65)
	if not p64.Objects[p65] then
		return
	end

	p64.Objects[p65]:Destroy()
	p64.Objects[p65] = nil
end
function t2.value8.ClearAll(p66)
	for k in pairs(p66.Objects) do
		p66:RemoveESP(k)
	end
end
function t2.value8.Scan(p67)
	if p67.Enabled then
		local generatorsFolder = p67:GetGeneratorsFolder()

		if generatorsFolder then
			local v186, v187, v189 = pairs(generatorsFolder:GetChildren())

			while true do
				local v190

				v189, v190 = v186(v187, v189)

				if not v189 then
					break
				end

				if v190:IsA("Model") or v190:IsA("BasePart") then
					p67:AddESP(v190)
				end
			end

			for k in pairs(p67.Objects) do
				if not k.Parent or k.Parent ~= generatorsFolder then
					p67:RemoveESP(k)
				end
			end

			return
		else
			p67:ClearAll()

			return
		end
	end
end
function t2.value8.ConnectFolder(p68)
	local generatorsFolder = p68:GetGeneratorsFolder()

	if generatorsFolder == p68.CurrentFolder then
		return
	end

	if p68.Connections.ChildAdded then
		p68.Connections.ChildAdded:Disconnect()
	end

	if p68.Connections.ChildRemoved then
		p68.Connections.ChildRemoved:Disconnect()
	end

	p68.CurrentFolder = generatorsFolder

	if not generatorsFolder then
		return
	end

	p68.Connections.ChildAdded = generatorsFolder.ChildAdded:Connect(function(child)
		local isModel = child:IsA("Model") or child:IsA("BasePart")

		if isModel then
			isModel = p68.Enabled
		end

		if not isModel then
			return
		end

		task.wait(0.1)
		p68:AddESP(child)
	end)
	p68.Connections.ChildRemoved = generatorsFolder.ChildRemoved:Connect(function(child)
		p68:RemoveESP(child)
	end)
end
function t2.value8.Start(p69)
	p69.Enabled = true
	p69:ConnectFolder()
	p69:Scan()
end
function t2.value8.Stop(p70)
	p70.Enabled = false
	p70:ClearAll()

	if p70.Connections.ChildAdded then
		p70.Connections.ChildAdded:Disconnect()
	end

	if not p70.Connections.ChildRemoved then
		p70.CurrentFolder = nil

		return
	end

	p70.Connections.ChildRemoved:Disconnect()
	p70.CurrentFolder = nil
end
function t2.value8.UpdateColor(p71, p72)
	p71.Color = p72

	for _, object in pairs(p71.Objects) do
		local Parent

		if object then
			Parent = object.Parent
		else
			Parent = object
		end

		if Parent then
			object.FillColor = p72
			object.OutlineColor = p72
		end
	end
end

t2.value9 = {}
t2.value9.Enabled = false
t2.value9.Color = Color3.fromRGB(255, 0, 0)
t2.value9.Objects = {}
t2.value9.CurrentFolder = nil
t2.value9.Connections = {}

function t2.value9.CleanName(_, p73)
	if p73:sub(-7) == "Monster" then
		return p73.sub(p73, 1, -8)
	else
		return p73
	end
end
function t2.value9.GetCurrentMap(_)
	local CurrentRoom = workspace:FindFirstChild("CurrentRoom")

	if CurrentRoom then
		for _, child in pairs(CurrentRoom:GetChildren()) do
			if child:IsA("Model") or child:IsA("Folder") then
				return child
			end
		end

		return nil
	else
		return nil
	end
end
function t2.value9.GetMonstersFolder(p74)
	local currentMap = p74:GetCurrentMap()

	if currentMap then
		return currentMap.FindFirstChild(currentMap, "Monsters")
	else
		return nil
	end
end
function t2.value9.AddESP(p75, p76)
	if not p75.Enabled then
		return
	end

	if p75.Objects[p76] then
		return
	end

	local PrimaryPart = p76.PrimaryPart or p76:FindFirstChildWhichIsA("BasePart")

	if PrimaryPart then
		local Highlight = Instance.new("Highlight")

		Highlight.Adornee = p76
		Highlight.FillColor = p75.Color
		Highlight.FillTransparency = 0.5
		Highlight.OutlineColor = p75.Color
		Highlight.OutlineTransparency = 0
		Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		Highlight.Parent = t2.value3

		local BillboardGui = Instance.new("BillboardGui")

		BillboardGui.AlwaysOnTop = true
		BillboardGui.Size = UDim2.new(0, 150, 0, 25)
		BillboardGui.StudsOffset = Vector3.new(0, 3, 0)
		BillboardGui.LightInfluence = 0
		BillboardGui.Adornee = PrimaryPart
		BillboardGui.Parent = t2.value3

		local TextLabel = Instance.new("TextLabel")

		TextLabel.BackgroundTransparency = 1
		TextLabel.Size = UDim2.new(1, 0, 1, 0)
		TextLabel.Font = Enum.Font.GothamBold
		TextLabel.Text = p75:CleanName(p76.Name)
		TextLabel.TextColor3 = p75.Color
		TextLabel.TextSize = 15
		TextLabel.TextStrokeTransparency = 0.3
		TextLabel.TextStrokeColor3 = Color3.fromRGB(80, 0, 0)
		TextLabel.Parent = BillboardGui
		p75.Objects[p76] = {
			Highlight = Highlight,
			Billboard = BillboardGui
		}

		return
	end

	local connection = nil

	connection = p76.ChildAdded:Connect(function(child)
		if not child:IsA("BasePart") then
			return
		end

		connection:Disconnect()
		p75:AddESP(p76)
	end)
end
function t2.value9.RemoveESP(p77, p78)
	if not p77.Objects[p78] then
		return
	end

	p77.Objects[p78].Highlight:Destroy()
	p77.Objects[p78].Billboard:Destroy()
	p77.Objects[p78] = nil
end
function t2.value9.ClearAll(p79)
	for k in pairs(p79.Objects) do
		p79:RemoveESP(k)
	end
end
function t2.value9.Scan(p80)
	if p80.Enabled then
		local monstersFolder = p80:GetMonstersFolder()

		if monstersFolder then
			local v207, v208, v209 = pairs(monstersFolder:GetChildren())

			while true do
				local v210

				v209, v210 = v207(v208, v209)

				if not v209 then
					break
				end

				if v210:IsA("Model") then
					p80:AddESP(v210)
				end
			end

			for k in pairs(p80.Objects) do
				if not k.Parent or k.Parent ~= monstersFolder then
					p80:RemoveESP(k)
				end
			end

			return
		else
			p80:ClearAll()

			return
		end
	end
end
function t2.value9.ConnectFolder(p81)
	local monstersFolder = p81:GetMonstersFolder()

	if monstersFolder == p81.CurrentFolder then
		return
	end

	if p81.Connections.ChildAdded then
		p81.Connections.ChildAdded:Disconnect()
	end

	if p81.Connections.ChildRemoved then
		p81.Connections.ChildRemoved:Disconnect()
	end

	p81.CurrentFolder = monstersFolder

	if not monstersFolder then
		return
	end

	p81.Connections.ChildAdded = monstersFolder.ChildAdded:Connect(function(child)
		local isModel = child:IsA("Model")

		if isModel then
			isModel = p81.Enabled
		end

		if not isModel then
			return
		end

		task.wait(0.1)
		p81:AddESP(child)
	end)
	p81.Connections.ChildRemoved = monstersFolder.ChildRemoved:Connect(function(child)
		p81:RemoveESP(child)
	end)
end
function t2.value9.Start(p82)
	p82.Enabled = true
	p82:ConnectFolder()
	p82:Scan()
end
function t2.value9.Stop(p83)
	p83.Enabled = false
	p83:ClearAll()

	if p83.Connections.ChildAdded then
		p83.Connections.ChildAdded:Disconnect()
	end

	if not p83.Connections.ChildRemoved then
		p83.CurrentFolder = nil

		return
	end

	p83.Connections.ChildRemoved:Disconnect()
	p83.CurrentFolder = nil
end
function t2.value9.UpdateColor(p84, p85)
	p84.Color = p85

	for _, object in pairs(p84.Objects) do
		if object then
			local Highlight = object.Highlight

			if Highlight then
				Highlight = object.Highlight.Parent
			end

			if Highlight then
				object.Highlight.FillColor = p85
				object.Highlight.OutlineColor = p85
			end

			if object.Billboard then
				local TextLabel = object.Billboard:FindFirstChildWhichIsA("TextLabel")

				if TextLabel then
					TextLabel.TextColor3 = p85
				end
			end
		end
	end
end

t2.value10 = {}
t2.value10.Enabled = false
t2.value10.Color = Color3.fromRGB(0, 150, 255)
t2.value10.HealthColor = Color3.fromRGB(0, 255, 0)
t2.value10.Objects = {}
t2.value10.CurrentFolder = nil
t2.value10.Connections = {}

function t2.value10.GetCurrentMap(_)
	local CurrentRoom = workspace:FindFirstChild("CurrentRoom")

	if CurrentRoom then
		local GetChildren = CurrentRoom.GetChildren

		for _, v in pairs(GetChildren(CurrentRoom)) do
			if v:IsA("Model") or v:IsA("Folder") then
				return v
			end
		end

		return nil
	else
		return nil
	end
end
function t2.value10.GetItemsFolder(p86)
	local currentMap = p86:GetCurrentMap()

	if currentMap then
		return currentMap.FindFirstChild(currentMap, "Items")
	else
		return nil
	end
end
function t2.value10.AddESP(p87, p88)
	if not p87.Enabled then
		return
	end

	if p87.Objects[p88] then
		return
	end

	local isModel = p88:IsA("Model")

	if isModel then
		isModel = p88.PrimaryPart or p88:FindFirstChildWhichIsA("BasePart")
	end

	local v224 = isModel or p88

	if not (v224 and v224:IsA("BasePart")) then
		local connection = nil

		connection = p88.ChildAdded:Connect(function(child)
			if not child:IsA("BasePart") then
				return
			end

			connection:Disconnect()
			p87:AddESP(p88)
		end)

		return
	end

	local v226 = p88.Name == "HealthKit" or p88.Name == "Bandage"
	local v227

	if not v226 then
		v316 = v226 or p87.Color
		v317 = Instance.new("Highlight")

		if p88:IsA("Model") then
			v227 = p88 or v224
		else
			v227 = v224
		end

		v317.Adornee = v227
		v317.FillColor = v316
		v317.FillTransparency = 0.5
		v317.OutlineColor = v316
		v317.OutlineTransparency = 0
		v317.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		v317.Parent = t2.value3
		v318 = Instance.new("BillboardGui")
		v318.AlwaysOnTop = true
		v318.Size = UDim2.new(0, 150, 0, 25)
		v318.StudsOffset = Vector3.new(0, 1.5, 0)
		v318.LightInfluence = 0
		v318.Adornee = v224
		v318.Parent = t2.value3
		v319 = Instance.new("TextLabel")
		v319.BackgroundTransparency = 1
		v319.Size = UDim2.new(1, 0, 1, 0)
		v319.Font = Enum.Font.GothamBold
		v319.Text = p88.Name:gsub("(%l)(%u)", "%1 %2")
		v319.TextColor3 = v316
		v319.TextSize = 13
		v319.TextStrokeTransparency = 0.3
		v319.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
		v319.Parent = v318
		p87.Objects[p88] = {
			Highlight = v317,
			Billboard = v318
		}

		return
	end

	v226 = p87.HealthColor

	local Color = v226 or p87.Color
	local Highlight = Instance.new("Highlight")

	if p88:IsA("Model") then
		v227 = p88 or v224
	else
		v227 = v224
	end

	Highlight.Adornee = v227
	Highlight.FillColor = Color
	Highlight.FillTransparency = 0.5
	Highlight.OutlineColor = Color
	Highlight.OutlineTransparency = 0
	Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	Highlight.Parent = t2.value3

	local BillboardGui = Instance.new("BillboardGui")

	BillboardGui.AlwaysOnTop = true
	BillboardGui.Size = UDim2.new(0, 150, 0, 25)
	BillboardGui.StudsOffset = Vector3.new(0, 1.5, 0)
	BillboardGui.LightInfluence = 0
	BillboardGui.Adornee = v224
	BillboardGui.Parent = t2.value3

	local TextLabel = Instance.new("TextLabel")

	TextLabel.BackgroundTransparency = 1
	TextLabel.Size = UDim2.new(1, 0, 1, 0)
	TextLabel.Font = Enum.Font.GothamBold
	TextLabel.Text = p88.Name:gsub("(%l)(%u)", "%1 %2")
	TextLabel.TextColor3 = Color
	TextLabel.TextSize = 13
	TextLabel.TextStrokeTransparency = 0.3
	TextLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
	TextLabel.Parent = BillboardGui
	p87.Objects[p88] = {
		Highlight = Highlight,
		Billboard = BillboardGui
	}
end
function t2.value10.RemoveESP(p89, p90)
	if not p89.Objects[p90] then
		return
	end

	if p89.Objects[p90].Highlight then
		p89.Objects[p90].Highlight:Destroy()
	end

	if p89.Objects[p90].Billboard then
		p89.Objects[p90].Billboard:Destroy()
	end

	p89.Objects[p90] = nil
end
function t2.value10.ClearAll(p91)
	for k in pairs(p91.Objects) do
		p91:RemoveESP(k)
	end
end
function t2.value10.Scan(p92)
	if p92.Enabled then
		local itemsFolder = p92:GetItemsFolder()

		if itemsFolder then
			local v234, v235, v236 = pairs(itemsFolder:GetChildren())

			while true do
				local v237

				v236, v237 = v234(v235, v236)

				if not v236 then
					break
				end

				if v237:IsA("Model") or v237:IsA("BasePart") then
					p92:AddESP(v237)
				end
			end

			for k in pairs(p92.Objects) do
				if not k.Parent or k.Parent ~= itemsFolder then
					p92:RemoveESP(k)
				end
			end

			return
		else
			p92:ClearAll()

			return
		end
	end
end
function t2.value10.ConnectFolder(p93)
	local itemsFolder = p93:GetItemsFolder()

	if itemsFolder == p93.CurrentFolder then
		return
	end

	if p93.Connections.ChildAdded then
		p93.Connections.ChildAdded:Disconnect()
	end

	if p93.Connections.ChildRemoved then
		p93.Connections.ChildRemoved:Disconnect()
	end

	p93.CurrentFolder = itemsFolder

	if not itemsFolder then
		return
	end

	p93.Connections.ChildAdded = itemsFolder.ChildAdded:Connect(function(child)
		local isModel = child:IsA("Model") or child:IsA("BasePart")

		if isModel then
			isModel = p93.Enabled
		end

		if not isModel then
			return
		end

		task.wait(0.1)
		p93:AddESP(child)
	end)
	p93.Connections.ChildRemoved = itemsFolder.ChildRemoved:Connect(function(child)
		p93:RemoveESP(child)
	end)
end
function t2.value10.Start(p94)
	p94.Enabled = true
	p94:ConnectFolder()
	p94:Scan()
end
function t2.value10.Stop(p95)
	p95.Enabled = false
	p95:ClearAll()

	if p95.Connections.ChildAdded then
		p95.Connections.ChildAdded:Disconnect()
	end

	if not p95.Connections.ChildRemoved then
		p95.CurrentFolder = nil

		return
	end

	p95.Connections.ChildRemoved:Disconnect()
	p95.CurrentFolder = nil
end
function t2.value10.UpdateColor(p96, p97)
	p96.Color = p97

	for k, object in pairs(p96.Objects) do
		if object then
			if k then
				local v243 = k.Name == "HealthKit" or k.Name == "Bandage"
			end

			local HealthColor

			if k then
				HealthColor = p96.HealthColor or p97
			else
				HealthColor = p97
			end

			local Highlight = object.Highlight

			if Highlight then
				Highlight = object.Highlight.Parent
			end

			if Highlight then
				object.Highlight.FillColor = HealthColor
				object.Highlight.OutlineColor = HealthColor
			end

			if object.Billboard then
				local TextLabel = object.Billboard:FindFirstChildWhichIsA("TextLabel")

				if TextLabel then
					TextLabel.TextColor3 = HealthColor
				end
			end
		end
	end
end
function t2.value10.UpdateHealthColor(p98, p99)
	p98.HealthColor = p99

	for k, object in pairs(p98.Objects) do
		if object then
			if k then
				local v249 = k.Name == "HealthKit" or k.Name == "Bandage"
			end

			if k then
				local Highlight = object.Highlight

				if Highlight then
					Highlight = object.Highlight.Parent
				end

				if Highlight then
					object.Highlight.FillColor = p99
					object.Highlight.OutlineColor = p99
				end

				if object.Billboard then
					local TextLabel = object.Billboard:FindFirstChildWhichIsA("TextLabel")

					if TextLabel then
						TextLabel.TextColor3 = p99
					end
				end
			end
		end
	end
end

t2.value11 = {}
t2.value11.FOVEnabled = false
t2.value11.FOV = 70
t2.value11.FullbrightEnabled = false
t2.value11.LightingConns = {}
t2.value11.OriginalLighting = {}

function t2.value11.Init(p100)
	t2.value2.RenderStepped:Connect(function()
		if not p100.FOVEnabled then
			return
		end

		local CurrentCamera = workspace.CurrentCamera
		local v253

		if CurrentCamera then
			v253 = CurrentCamera.FieldOfView ~= p100.FOV
		else
			v253 = CurrentCamera
		end

		if not v253 then
			return
		end

		CurrentCamera.FieldOfView = p100.FOV
	end)
end
function t2.value11.SetFOV(p101, p102)
	p101.FOV = p102
end
function t2.value11.ToggleFOV(p103, p104)
	p103.FOVEnabled = p104
end
function t2.value11.ToggleFullbright(p105, p106)
	p105.FullbrightEnabled = p106

	if not p106 then
		for _, lightingConn in pairs(p105.LightingConns) do
			lightingConn:Disconnect()
		end

		p105.LightingConns = {}

		if not p105.OriginalLighting.Brightness then
			return
		end

		t2.value4.Brightness = p105.OriginalLighting.Brightness
		t2.value4.ClockTime = p105.OriginalLighting.ClockTime
		t2.value4.FogEnd = p105.OriginalLighting.FogEnd
		t2.value4.GlobalShadows = p105.OriginalLighting.GlobalShadows
		t2.value4.OutdoorAmbient = p105.OriginalLighting.OutdoorAmbient

		return
	end

	p105.OriginalLighting = {
		Brightness = t2.value4.Brightness,
		ClockTime = t2.value4.ClockTime,
		FogEnd = t2.value4.FogEnd,
		GlobalShadows = t2.value4.GlobalShadows,
		OutdoorAmbient = t2.value4.OutdoorAmbient
	}

	local function v256()
		t2.value4.Brightness = 1
		t2.value4.ClockTime = 14
		t2.value4.FogEnd = 100000
		t2.value4.GlobalShadows = false
		t2.value4.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
	end

	v256()
	p105.LightingConns.Brightness = t2.value4:GetPropertyChangedSignal("Brightness"):Connect(v256)
	p105.LightingConns.ClockTime = t2.value4:GetPropertyChangedSignal("ClockTime"):Connect(v256)
	p105.LightingConns.FogEnd = t2.value4:GetPropertyChangedSignal("FogEnd"):Connect(v256)
	p105.LightingConns.GlobalShadows = t2.value4:GetPropertyChangedSignal("GlobalShadows"):Connect(v256)
	p105.LightingConns.OutdoorAmbient = t2.value4:GetPropertyChangedSignal("OutdoorAmbient"):Connect(v256)
end

t2.value11:Init()
t2.value12 = {}
t2.value12.SoundId = "rbxassetid://88523902860927"
t2.value12.Volume = 0.8
t2.value12.StartTime = 8.7
t2.value12.LoopEnabled = false
t2.value12.IsPlaying = false
t2.value12.Sound = nil
t2.value12.EndedConn = nil

function t2.value12.GetSoundParent(_)
	return t2.value5
end
function t2.value12.GetSound(p107)
	local soundParent = p107:GetSoundParent()

	if not soundParent then
		return nil
	end

	local Sound = p107.Sound

	if Sound then
		Sound = p107.Sound.Parent == soundParent
	end

	if Sound then
		return p107.Sound
	end

	if p107.EndedConn then
		p107.EndedConn:Disconnect()
		p107.EndedConn = nil
	end

	local Sound2 = Instance.new("Sound")

	Sound2.Name = "DeluxedHubMusic"
	Sound2.SoundId = p107.SoundId
	Sound2.Volume = p107.Volume
	Sound2.Parent = soundParent
	p107.EndedConn = Sound2.Ended:Connect(function()
		local IsPlaying = p107.IsPlaying

		if not IsPlaying then
			if IsPlaying then
				Sound2.TimePosition = p107.StartTime
				Sound2:Play()
			else
				p107.IsPlaying = false
			end

			return
		end

		IsPlaying = p107.LoopEnabled

		if IsPlaying then
			Sound2.TimePosition = p107.StartTime
			Sound2:Play()
		else
			p107.IsPlaying = false
		end
	end)
	p107.Sound = Sound2

	return Sound2
end
function t2.value12.Play(p108)
	local sound = p108:GetSound()

	if sound then
		p108.IsPlaying = true
		sound.SoundId = p108.SoundId
		sound.Volume = p108.Volume
		sound.TimePosition = p108.StartTime
		sound:Play()
	end
end
function t2.value12.Stop(p109)
	p109.IsPlaying = false

	local sound = p109:GetSound()

	if sound then
		sound:Stop()
		sound.TimePosition = p109.StartTime
	end
end
function t2.value12.SetLoop(p110, p111)
	p110.LoopEnabled = p111 and true or false
end

t2.value13 = {}
t2.value13.Enabled = false
t2.value13.JumpForce = 50

function t2.value13.Jump(p112)
	if p112.Enabled then
		local Character = t2.value5.Character

		if Character then
			local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

			if HumanoidRootPart then
				local Humanoid = Character:FindFirstChildOfClass("Humanoid")

				if not Humanoid or Humanoid.Health <= 0 then
					return
				else
					HumanoidRootPart.Velocity = Vector3.new(HumanoidRootPart.Velocity.X, p112.JumpForce, HumanoidRootPart.Velocity.Z)

					return
				end
			else
				return
			end
		else
			return
		end
	end
end

t2.value14 = {}
t2.value14.Enabled = false
t2.value14.Speed = 16
t2.value14.LoopConn = nil
t2.value14.CharConn = nil

function t2.value15()
	local Character = t2.value5.Character

	if not Character then
		return Character
	end

	Character = Character:FindFirstChildWhichIsA("Humanoid")

	return Character
end
function t2.value16(p113)
	local v267 = t2.value15()

	if not v267 then
		return
	end

	v267.WalkSpeed = p113
end
function t2.value14.Start(p114)
	p114.Enabled = true

	local Speed = p114.Speed

	t2.value16(Speed)

	local v269 = t2.value15()

	if v269 then
		if p114.LoopConn then
			p114.LoopConn:Disconnect()
		end

		local function v270()
			if not p114.Enabled then
				return
			end

			t2.value16(p114.Speed)
		end

		p114.LoopConn = v269:GetPropertyChangedSignal("WalkSpeed"):Connect(v270)
	end

	if p114.CharConn then
		p114.CharConn:Disconnect()
	end

	p114.CharConn = t2.value5.CharacterAdded:Connect(function(character)
		if not p114.Enabled then
			return
		end

		local Humanoid = character:WaitForChild("Humanoid")

		t2.value16(p114.Speed)

		if p114.LoopConn then
			p114.LoopConn:Disconnect()
		end

		local function v272()
			if not p114.Enabled then
				return
			end

			t2.value16(p114.Speed)
		end

		p114.LoopConn = Humanoid:GetPropertyChangedSignal("WalkSpeed"):Connect(v272)
	end)
end
function t2.value14.Stop(p115)
	p115.Enabled = false

	if p115.LoopConn then
		p115.LoopConn:Disconnect()
		p115.LoopConn = nil
	end

	if not p115.CharConn then
		t2.value16(16)

		return
	end

	p115.CharConn:Disconnect()
	p115.CharConn = nil
	t2.value16(16)
end
function t2.value14.SetSpeed(p116, p117)
	p116.Speed = p117

	if not p116.Enabled then
		return
	end

	t2.value16(p117)
end

t2.value17 = {}
t2.value17.Enabled = false
t2.value17.Speed = 1
t2.value17.Conn = nil

function t2.value17.Start(p118)
	p118.Enabled = true

	if p118.Conn then
		p118.Conn:Disconnect()
	end

	p118.Conn = t2.value2.Heartbeat:Connect(function(dt)
		local Character = t2.value5.Character
		local Humanoid

		if Character then
			Humanoid = Character:FindFirstChildWhichIsA("Humanoid")
		else
			Humanoid = Character
		end

		local Parent

		if Character then
			if Humanoid then
				Parent = Humanoid.Parent
			else
				Parent = Humanoid
			end
		else
			Parent = Character
		end

		if not Parent then
			return
		end

		if not (Humanoid.MoveDirection.Magnitude > 0) then
			return
		end

		Character:TranslateBy(Humanoid.MoveDirection * p118.Speed * dt * 10)
	end)
end
function t2.value17.Stop(p119)
	p119.Enabled = false

	if not p119.Conn then
		return
	end

	p119.Conn:Disconnect()
	p119.Conn = nil
end
function t2.value17.SetSpeed(p120, p121)
	p120.Speed = p121

	if not p120.Enabled then
		return
	end

	p120:Stop()
	p120:Start()
end

v103:AddSection("Main")

local AutoFarmMaster = v103:AddToggle("AutoFarmMaster", {
	Title = "Enable Auto Farm",
	Description = "Toggles the entire auto farm loop.",
	Default = false
})

t2.value18 = nil
t2.value18 = AutoFarmMaster
t2.value18:OnChanged(function()
	t2.value7.Enabled = t2.value18.Value

	if t2.value18.Value then
		t2.value6:Notify({
			Title = "Auto Farm",
			Content = "Enabled",
			Duration = 3
		})
	else
		t2.value6:Notify({
			Title = "Auto Farm",
			Content = "Disabled",
			Duration = 3
		})
	end
end)

local AutoInteract = v103:AddToggle("AutoInteract", {
	Title = "Auto Fix Generators",
	Description = "Automatically interacts with generators to fix them.",
	Default = true
})

t2.value19 = nil
t2.value19 = AutoInteract
t2.value19:OnChanged(function()
	t2.value7.AutoInteract = t2.value19.Value
end)
t2.value20 = v103:AddToggle("AutoTeleport", {
	Title = "Auto TP to Generators",
	Description = "Teleports to the best generator available.",
	Default = true
})
t2.value20:OnChanged(function()
	t2.value7.AutoTeleport = t2.value20.Value
end)
t2.value21 = v103:AddToggle("AutoElevator", {
	Title = "Auto Elevator",
	Description = "Teleports to elevator when all generators are done.",
	Default = true
})
t2.value21:OnChanged(function()
	t2.value7.AutoElevator = t2.value21.Value
end)
v103:AddSection("Safety")
t2.value22 = v103:AddToggle("UseSafeZone", {
	Title = "Auto Save from Monsters",
	Description = "Teleports high into the sky when monsters are nearby.",
	Default = true
})
t2.value22:OnChanged(function()
	t2.value7.UseSafeZone = t2.value22.Value
end)

local SafeDistance = v103:AddSlider("SafeDistance", {
	Title = "Safe Distance from Monsters",
	Description = "Distance at which you consider a monster too close.",
	Default = 45,
	Min = 10,
	Max = 150,
	Rounding = 0
})

t2.value23 = nil
t2.value23 = SafeDistance
t2.value23:OnChanged(function()
	t2.value7.SafeDistance = t2.value23.Value
end)
v104:AddSection("Generator ESP")

local GeneratorESP = v104:AddToggle("GeneratorESP", {
	Title = "Generator ESP",
	Description = "Highlights all generators through walls.",
	Default = false
})

t2.value24 = nil
t2.value24 = GeneratorESP
t2.value24:OnChanged(function()
	if t2.value24.Value then
		t2.value8:Start()
		t2.value6:Notify({
			Title = "Generator ESP",
			Content = "Enabled",
			Duration = 3
		})
	else
		t2.value8:Stop()
	end
end)
t2.value25 = v104.AddColorpicker(v104, "GenColor", {
	Title = "Generator ESP Color",
	Default = Color3.fromRGB(0, 255, 0)
})
t2.value25:OnChanged(function()
	t2.value8:UpdateColor(t2.value25.Value)
end)
v104:AddSection("Monster ESP")
t2.value26 = v104:AddToggle("MonsterESP", {
	Title = "Monster ESP",
	Description = "Highlights all monsters.",
	Default = false
})
t2.value26:OnChanged(function()
	if t2.value26.Value then
		t2.value9:Start()
		t2.value6:Notify({
			Title = "Monster ESP",
			Content = "Enabled",
			Duration = 3
		})
	else
		t2.value9:Stop()
	end
end)

local v280 = v104.AddColorpicker(v104, "MonsterColor", {
	Title = "Monster ESP Color",
	Default = Color3.fromRGB(255, 0, 0)
})

t2.value27 = nil
t2.value27 = v280
t2.value27:OnChanged(function()
	t2.value9:UpdateColor(t2.value27.Value)
end)
v104:AddSection("Item ESP")
t2.value28 = v104:AddToggle("ItemESP", {
	Title = "Item ESP",
	Description = "Highlights all items on the ground.",
	Default = false
})
t2.value28:OnChanged(function()
	if t2.value28.Value then
		t2.value10:Start()
		t2.value6:Notify({
			Title = "Item ESP",
			Content = "Enabled",
			Duration = 3
		})
	else
		t2.value10:Stop()
	end
end)

local color3 = Color3.fromRGB
local v282 = v104.AddColorpicker(v104, "ItemColor", {
	Title = "Item ESP Color",
	Default = color3(0, 150, 255)
})

t2.value29 = nil
t2.value29 = v282
t2.value29:OnChanged(function()
	t2.value10:UpdateColor(t2.value29.Value)
end)

local Color3_ = Color3
local v284 = v104.AddColorpicker(v104, "HealthItemColor", {
	Title = "Custom Health Items Color ESP",
	Default = Color3_.fromRGB(0, 255, 0)
})

t2.value30 = nil
t2.value30 = v284
t2.value30:OnChanged(function()
	t2.value10:UpdateHealthColor(t2.value30.Value)
end)
v104:AddSection("Camera & Lighting")
t2.value31 = v104:AddToggle("FOVTOGGLE", {
	Title = "Enable Custom FOV",
	Description = "Overrides default FOV.",
	Default = false
})
t2.value31:OnChanged(function()
	t2.value11:ToggleFOV(t2.value31.Value)
end)
t2.value32 = v104:AddSlider("FOVSlider", {
	Title = "Field Of View",
	Description = "Adjust camera FOV",
	Default = 70,
	Min = 30,
	Max = 120,
	Rounding = 0
})
t2.value32:OnChanged(function()
	t2.value11:SetFOV(t2.value32.Value)
end)
t2.value33 = v104:AddToggle("FullbrightToggle", {
	Title = "Fullbright",
	Description = "Makes the game entirely bright and removes fog.",
	Default = false
})
t2.value33:OnChanged(function()
	t2.value11:ToggleFullbright(t2.value33.Value)
end)
v105:AddSection("Stamina")

local infStamina = { Conns = {}, Disabled = {} }

local function stopInfStamina()
	for _, conn in ipairs(infStamina.Conns) do
		pcall(function() conn:Disconnect() end)
	end
	infStamina.Conns = {}
	for _, conn in ipairs(infStamina.Disabled) do
		pcall(function() conn:Enable() end)
	end
	infStamina.Disabled = {}
	pcall(function()
		local char = t2.value5.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if hum then hum.WalkSpeed = 16 end
	end)
end

local function startInfStamina()
	pcall(function()
		local plr = t2.value5
		local char = plr.Character or plr.CharacterAdded:Wait()
		local sprintEvent = t2.value1:WaitForChild("Events"):WaitForChild("SprintEvent")
		local sprinting = char:WaitForChild("Stats"):WaitForChild("Sprinting")
		local humanoid = char:WaitForChild("Humanoid")
		local screengui = plr:WaitForChild("PlayerGui"):FindFirstChild("ScreenGui")
		local active = false

		local function sprintOn()
			active = true
			local maxSpeed = plr:GetAttribute("KM_MAX_PLAYER_SPEED")
			if maxSpeed then humanoid.WalkSpeed = maxSpeed end
			sprinting.Value = true
		end

		local function sprintOff()
			active = false
			humanoid.WalkSpeed = 16
			sprinting.Value = false
		end

		table.insert(infStamina.Conns, humanoid:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
			if not active then return end
			local maxSpeed = plr:GetAttribute("KM_MAX_PLAYER_SPEED")
			if maxSpeed and humanoid.WalkSpeed < maxSpeed and humanoid.WalkSpeed > 0 then
				task.defer(function()
					if active then humanoid.WalkSpeed = maxSpeed end
				end)
			end
		end))

		-- silence the game's own sprint handler, then use ours
		for _, conn in ipairs(getconnections(sprintEvent.OnClientEvent)) do
			conn:Disable()
			table.insert(infStamina.Disabled, conn)
		end
		table.insert(infStamina.Conns, sprintEvent.OnClientEvent:Connect(function()
			sprintOn()
		end))

		-- mobile sprint button
		if screengui and screengui:FindFirstChild("MobileRun") then
			local btn = screengui.MobileRun
			for _, conn in ipairs(getconnections(btn.Activated)) do
				conn:Disable()
				table.insert(infStamina.Disabled, conn)
			end
			table.insert(infStamina.Conns, btn.Activated:Connect(function()
				if btn.TextLabel.Text == "SPRINT: OFF" then
					btn.TextLabel.Text = "SPRINT: ON"
					btn.Image = "rbxassetid://11866539249"
					sprintEvent:FireServer(true)
					screengui.SprintIcon.Visible = false
					sprintOn()
				else
					sprintOff()
					btn.TextLabel.Text = "SPRINT: OFF"
					btn.Image = "rbxassetid://11866517702"
					screengui.SprintIcon.Visible = false
					sprintEvent:FireServer(false)
				end
			end))
		end

		-- PC / controller sprint keys
		local r1Held = false
		table.insert(infStamina.Conns, UserInputService.InputBegan:Connect(function(input, processed)
			if processed then return end
			if input.KeyCode == Enum.KeyCode.LeftShift then
				sprintOn()
				sprintEvent:FireServer(true)
			elseif input.KeyCode == Enum.KeyCode.ButtonR1 and not r1Held then
				r1Held = true
				sprintOn()
			end
		end))
		table.insert(infStamina.Conns, UserInputService.InputEnded:Connect(function(input, processed)
			if processed then return end
			if input.KeyCode == Enum.KeyCode.LeftShift then
				sprintOff()
				sprintEvent:FireServer(false)
			elseif input.KeyCode == Enum.KeyCode.ButtonR1 then
				r1Held = false
				sprintOff()
			end
		end))
	end)
end

local InfStaminaToggle = v105:AddToggle("InfStamina", {
	Title = "Infinite Stamina",
	Description = "Sprint without running out. Toggle off and on again after you respawn.",
	Default = false
})
InfStaminaToggle:OnChanged(function()
	if InfStaminaToggle.Value then
		startInfStamina()
		t2.value6:Notify({
			Title = "Infinite Stamina",
			Content = "Enabled - hold Shift to sprint",
			Duration = 3
		})
	else
		stopInfStamina()
	end
end)
v105:AddSection("Grip")

local noSlippery = {
	Enabled = false,
	Defaults = {},
	BrakeConn = nil,
	Props = PhysicalProperties.new(15.0, 3.0, 0.0, 1.0, 1.0)
}

local function applyNoSlippery(char)
	if not char then return end
	for _, part in ipairs(char:GetDescendants()) do
		if part:IsA("BasePart") then
			if noSlippery.Defaults[part] == nil then
				noSlippery.Defaults[part] = part.CustomPhysicalProperties or false
			end
			part.CustomPhysicalProperties = noSlippery.Props
		end
	end
end

local function restoreNoSlippery()
	for part, default in pairs(noSlippery.Defaults) do
		pcall(function()
			part.CustomPhysicalProperties = default or nil
		end)
	end
	noSlippery.Defaults = {}
end

t2.value5.CharacterAdded:Connect(function(char)
	if not noSlippery.Enabled then return end
	task.delay(1, function()
		if noSlippery.Enabled and char then
			applyNoSlippery(char)
		end
	end)
end)

local NoSlipperyToggle = v105:AddToggle("NoSlippery", {
	Title = "No Slippery",
	Description = "Stops you from sliding when you let go of the movement keys.",
	Default = false
})
NoSlipperyToggle:OnChanged(function()
	noSlippery.Enabled = NoSlipperyToggle.Value

	if noSlippery.Enabled then
		applyNoSlippery(t2.value5.Character)

		if not noSlippery.BrakeConn then
			noSlippery.BrakeConn = t2.value2.RenderStepped:Connect(function(dt)
				if not noSlippery.Enabled then return end
				local char = t2.value5.Character
				if not char then return end

				local humanoid = char:FindFirstChildOfClass("Humanoid")
				local rootPart = char:FindFirstChild("HumanoidRootPart")

				if humanoid and rootPart and humanoid.Health > 0 then
					local velocity = rootPart.AssemblyLinearVelocity
					local horizontal = Vector3.new(velocity.X, 0, velocity.Z)
					if humanoid.MoveDirection.Magnitude == 0 and horizontal.Magnitude > 0.5 then
						local brake = math.clamp(dt * 25, 0, 1)
						rootPart.AssemblyLinearVelocity = Vector3.new(velocity.X * (1 - brake), velocity.Y, velocity.Z * (1 - brake))
					end
				end
			end)
		end
	else
		if noSlippery.BrakeConn then
			noSlippery.BrakeConn:Disconnect()
			noSlippery.BrakeConn = nil
		end
		restoreNoSlippery()
	end
end)
v105:AddSection("Walk Speed")
t2.value36 = v105:AddToggle("WalkSpeed", {
	Title = "WalkSpeed",
	Description = "Forces your WalkSpeed.",
	Default = false
})
t2.value36:OnChanged(function()
	if t2.value36.Value then
		t2.value14:Start()
		t2.value6:Notify({
			Title = "Walk Speed",
			Content = "Enabled — speed: " .. t2.value14.Speed,
			Duration = 3
		})
	else
		t2.value14:Stop()
	end
end)
t2.value37 = v105:AddSlider("WalkSpeedValue", {
	Title = "Speed",
	Description = "Character walk speed (default 16)",
	Default = 16,
	Min = 1,
	Max = 500,
	Rounding = 0
})
t2.value37:OnChanged(function()
	t2.value14:SetSpeed(t2.value37.Value)
end)
v105:AddSection("TP Walk")

local TpWalk = v105:AddToggle("TpWalk", {
	Title = "TP Walk",
	Description = "Teleports character forward each frame.",
	Default = false
})

t2.value38 = nil
t2.value38 = TpWalk
t2.value38:OnChanged(function()
	if t2.value38.Value then
		t2.value17:Start()

		local value62 = t2.value6

		value62.Notify(value62, {
			Title = "TP Walk",
			Content = "Enabled — speed: " .. t2.value17.Speed,
			Duration = 3
		})
	else
		t2.value17:Stop()
	end
end)
t2.value39 = v105:AddSlider("TpWalkSpeed", {
	Title = "TP Speed",
	Description = "TP Walk speed: The walkspeed is default, but you teleport while walking.",
	Default = 1,
	Min = 1,
	Max = 10,
	Rounding = 0
})
t2.value39:OnChanged(function()
	t2.value17:SetSpeed(t2.value39.Value)
end)
v106:AddSection("Unhappy - s0rrow")

local MusicPlay = v106:AddToggle("MusicPlay", {
	Title = "Play Music",
	Description = "My bad, only one song for now - no luck finding more :c",
	Default = false
})

t2.value40 = nil
t2.value40 = MusicPlay
t2.value40:OnChanged(function()
	if t2.value40.Value then
		t2.value12:Play()
		t2.value6:Notify({
			Title = "Music",
			Content = "Playing Unhappy - s0rrow",
			Duration = 3
		})
	else
		t2.value12:Stop()
	end
end)
t2.value41 = v106:AddToggle("MusicLoop", {
	Title = "Loop",
	Description = "Repeats the track.",
	Default = false
})
t2.value41:OnChanged(function()
	t2.value12:SetLoop(t2.value41.Value)
	t2.value6:Notify({
		Title = "Music",
		Content = t2.value41.Value and "Loop enabled" or "Loop disabled",
		Duration = 3
	})
end)
v106:AddParagraph({
	Title = "Some Info",
	Content = "SoundId: 88523902860927 | plz comment what music add here"
})
t2.value2.RenderStepped:Connect(function()
	local v288 = math.abs(math.sin(tick() * 2))

	if t2.value8.Enabled then
		for k, object in pairs(t2.value8.Objects) do
			if k then
				local Parent = k.Parent

				if Parent then
					if object then
						Parent = object.Parent
					else
						Parent = object
					end
				end
			end

			if k then
				local R = t2.value8.Color.R
				local G = t2.value8.Color.G
				local B = t2.value8.Color.B

				object.FillTransparency = 0.4 + v288 * 0.4

				local color3New = Color3.new
				local v296 = R + v288 * 0.2
				local v297 = math.clamp(v296, 0, 1)
				local v298 = G + v288 * 0.2
				local v299 = math.clamp(v298, 0, 1)
				local v300 = B + v288 * 0.2

				object.OutlineColor = color3New(v297, v299, (math.clamp(v300, 0, 1)))
			end
		end
	end

	if t2.value9.Enabled then
		for k, object in pairs(t2.value9.Objects) do
			local Parent

			if k then
				Parent = k.Parent and object
			else
				Parent = k
			end

			if Parent then
				local PrimaryPart = k.PrimaryPart or k:FindFirstChildWhichIsA("BasePart")
				local Billboard

				if PrimaryPart then
					Billboard = object.Billboard

					if Billboard then
						Billboard = object.Billboard.Adornee ~= PrimaryPart
					end
				else
					Billboard = PrimaryPart
				end

				if Billboard then
					object.Billboard.Adornee = PrimaryPart
				end

				local Highlight = object.Highlight

				if Highlight then
					Highlight = object.Highlight.Parent
				end

				if Highlight then
					local R = t2.value9.Color.R
					local G = t2.value9.Color.G
					local B = t2.value9.Color.B

					object.Highlight.FillTransparency = 0.4 + v288 * 0.4

					local Highlight2 = object.Highlight
					local color3New = Color3.new
					local v312 = R + v288 * 0.2
					local v313 = math.clamp(v312, 0, 1)
					local v314 = G + v288 * 0.2
					local v315 = math.clamp(v314, 0, 1)
					local v320 = B + v288 * 0.2

					Highlight2.OutlineColor = color3New(v313, v315, (math.clamp(v320, 0, 1)))
				end
			end
		end
	end

	if not t2.value10.Enabled then
		return
	end

	for k, object in pairs(t2.value10.Objects) do
		local Parent

		if k then
			Parent = k.Parent and object
		else
			Parent = k
		end

		if Parent then
			local isModel = k:IsA("Model")

			if isModel then
				isModel = k.PrimaryPart or k:FindFirstChildWhichIsA("BasePart")
			end

			local v321 = isModel or k
			local Billboard

			if v321 then
				Billboard = object.Billboard

				if Billboard then
					Billboard = object.Billboard.Adornee ~= v321
				end
			else
				Billboard = v321
			end

			if Billboard then
				object.Billboard.Adornee = v321
			end

			local Highlight = object.Highlight

			if Highlight then
				Highlight = object.Highlight.Parent
			end

			if Highlight then
				local v324 = k.Name == "HealthKit" or k.Name == "Bandage"

				if v324 then
					v324 = t2.value10.HealthColor
				end

				local Color = v324 or t2.value10.Color
				local R = Color.R
				local G = Color.G
				local B = Color.B

				object.Highlight.FillTransparency = 0.4 + v288 * 0.4

				local Highlight2 = object.Highlight
				local color3New = Color3.new
				local v331 = R + v288 * 0.2
				local v332 = math.clamp(v331, 0, 1)
				local v333 = G + v288 * 0.2
				local v334 = math.clamp(v333, 0, 1)
				local v335 = B + v288 * 0.2

				Highlight2.OutlineColor = color3New(v332, v334, (math.clamp(v335, 0, 1)))
			end
		end
	end
end)

local CurrentRoom = workspace:FindFirstChild("CurrentRoom")

if CurrentRoom then
	function t1.value1()
		task.wait(0.5)

		if t2.value8.Enabled then
			t2.value8:ClearAll()
			t2.value8:ConnectFolder()
			t2.value8:Scan()
		end

		if t2.value9.Enabled then
			t2.value9:ClearAll()
			t2.value9:ConnectFolder()
			t2.value9:Scan()
		end

		if not t2.value10.Enabled then
			return
		end

		t2.value10:ClearAll()
		t2.value10:ConnectFolder()
		t2.value10:Scan()
	end

	CurrentRoom.ChildAdded:Connect(t1.value1)

	function t1.value1()
		t2.value8:ClearAll()
		t2.value8.CurrentFolder = nil
		t2.value9:ClearAll()
		t2.value9.CurrentFolder = nil
		t2.value10:ClearAll()
		t2.value10.CurrentFolder = nil
	end

	CurrentRoom.ChildRemoved:Connect(t1.value1)
end

task.spawn(function()
	while task.wait(2) do
		if t2.value8.Enabled then
			t2.value8:ConnectFolder()
			t2.value8:Scan()
		end

		if t2.value9.Enabled then
			t2.value9:ConnectFolder()
			t2.value9:Scan()
		end

		if t2.value10.Enabled then
			t2.value10:ConnectFolder()
			t2.value10:Scan()
		end
	end
end)
v107:AddSection("Credits")
v107:AddParagraph({
	Title = "Credits",
	Content = "Telegram of Developer - t.me/VearyTry | Scriptblox - scriptblox.com/u/VearyTry"
})
v6:SetLibrary(t2.value6)
v78:SetLibrary(t2.value6)
v6:IgnoreThemeSettings()
v6:SetFolder("DeluxedHubDandyWorld")
v78:SetFolder("DeluxedHubDandyWorld")
v78:BuildInterfaceSection(v107)
v6:BuildConfigSection(v107)
v6:LoadAutoloadConfig()
t2.value6:Notify({
	Title = "Deluxed Hub",
	Content = "Loaded successfully!",
	Duration = 4
})
