if getgenv().QuantumHUD_Running then
	pcall(function()
		game:GetService("RunService"):UnbindFromRenderStep("Quantum_Stationary_Engine")
		local legacyStorage = game:GetService("Workspace"):FindFirstChild("QUANTUM_STATIONARY_STORAGE")
		if legacyStorage then legacyStorage:Destroy() end
		local legacyUI = game:GetService("CoreGui"):FindFirstChild("QuantumPersonalHub") or game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui"):FindFirstChild("QuantumPersonalHub")
		if legacyUI then legacyUI:Destroy() end
		if game:GetService("Workspace"):FindFirstChild("Quantum_PESnowLayer") then game:GetService("Workspace").Quantum_PESnowLayer:Destroy() end
	end)
end
getgenv().QuantumHUD_Running = true
getgenv().PESnow_Enabled = false 

getgenv().LaunchQuantumGraphicsPipeline = function(customConfig)
	customConfig = customConfig or {}
	
	local QuantumHUD = {}
	QuantumHUD.__index = QuantumHUD
	local Players = game:GetService("Players")
	local Workspace = game:GetService("Workspace")
	local RunService = game:GetService("RunService")
	local Lighting = game:GetService("Lighting") 
	local TweenService = game:GetService("TweenService")
	local UserInputService = game:GetService("UserInputService")
	local CoreGui = game:GetService("CoreGui")
	local Debris = game:GetService("Debris")

	function QuantumHUD.new()
		local self = setmetatable({}, QuantumHUD)
		self.Locale = {
			PanelTitle = "BaroliMonth1.2",             
			IslandTitle = "⚡ Baroli Month",               
			TabOverview = "主页",                 
			TabSettings = "视觉",                
			TabWeather = "环境",                  
			
			CardCoreTitle = "CORE RESOLVER",              
			CardTargetTitle = "IDENTITY CLEARENCE",        
			CardNetworkTitle = "TELEMETRY CONSOLE",       
			CardSwitchTitle = "FEATURE INTERFACE PREFERENCE", 
			CardWeatherTitle = "ENVIRONMENTAL WEATHER CONSOLE", 
			
			LocalStatusPrefix = "💖 状态: ",               
			CoordPrefix = "坐标: X:%.1f / Y:%.1f / Z:%.1f", 
			ToolUnarmed = "[ UNARMED ]",                  
			LoveMessage = "🌸如果没人爱着你，还有开发者爱着你(=^▽^=)", 
			
			Switch3D = "3D HUD",
			SwitchHighlight = "身体高亮轮毂线",
			SwitchBlur = "允许面板背景模糊",
			SwitchGhost = "残影",
			
			SwitchPESnow = "环境粒子特效",
			
			LogSuccess = ">> [OK] Matrix clean setup complete.\n>> [FIXED] 15m proximity filter implemented seamlessly.\n>> [VISUAL] Click counter pipeline fully operational."
		}
		self.Config = {
			StorageName = "QUANTUM_STATIONARY_STORAGE",
			
			BodyReflectance = customConfig.BodyReflectance or 0.15,   
			HeadReflectance = customConfig.HeadReflectance or 0.01,   
			LightBrightness = customConfig.LightBrightness or 0.45,   
			LightRange = customConfig.LightRange or 11.0,             
			OutlineTransparency = customConfig.OutlineTransparency or 0.05, 
			
			PinkGlassBg = Color3.fromRGB(255, 230, 238),      
			PinkGlassStroke = Color3.fromRGB(255, 230, 238), 
			MyCardBg = Color3.fromRGB(45, 15, 22),             
			MyCardStroke = Color3.fromRGB(45, 15, 22),       
			
			HealthBarProgressColor = Color3.fromRGB(255, 120, 160), 
			HealthBarContainerColor = Color3.fromRGB(255, 255, 255), 
			
			TextHDMain = Color3.fromRGB(255, 255, 255),        
			TextHDSub = Color3.fromRGB(255, 190, 210),         
			ShadowColor = Color3.fromRGB(20, 5, 10),           
			
			CardSize = Vector3.new(4.6, 1.75, 0.05),            
			ShoulderHeight = 1.6,                             
			EyeSeparation = 4.3,                               
			ViewAngleThreshold = 0.12,
			
			BaseStiffness = 18.5,     
			FluidDragCoeff = 0.25,    
			ParallaxIntensity = 0.35, 
			MicroVibeFreq = 8.5,
			
			GhostDuration = 0.45,       
			GhostColor = Color3.fromRGB(255, 255, 255), 
			BodyTransparency = 0.35,    
			MinMoveDistance = 1.4,     
			GhostScale = 0.9,            
			GhostBackwardOffset = 0.35,  
			TpWalkSpeed = 5, 
			
			WindowSize = UDim2.new(0, 480, 0, 280),      
			IslandSize = UDim2.new(0, 150, 0, 30),
			BgColor = Color3.fromRGB(255, 255, 255),    
			BgTransparency = 0.15,          
			CardColor = Color3.fromRGB(255, 255, 255),   
			CardTransparency = 0.7,                     
			StrokeColor = Color3.fromRGB(255, 255, 255), 
			ActiveColor = Color3.fromRGB(25, 25, 30),    
			TextMain = Color3.fromRGB(30, 30, 35),       
			TextSub = Color3.fromRGB(115, 120, 130),     
			AccentColor = Color3.fromRGB(0, 122, 255),   
			DevUsername = "NayuemiA",
			LinearSmooth = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
			ButtonBounce = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		}

		self.LocalPlayer = Players.LocalPlayer
		self.IsRunning = false
		self.StorageFolder = nil
		
		self.MyFluidState = { Position = Vector3.new(), Velocity = Vector3.new(), Rotation = Vector3.new() }
		self.TargetFluidState = { Position = Vector3.new(), Velocity = Vector3.new(), Rotation = Vector3.new() }
		self.GlobalCurrentAlpha = 1.0       
		
		self.CurrentTarget = nil         
		self.IsPressing = false          
		self.ActiveFeedbackHigh
	end
end
