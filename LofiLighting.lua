-- LofiLighting.lua
-- Coloca este script dentro de "Lighting" en Roblox Studio (o ejecútalo desde un Script normal)
-- Configura una iluminación estilo lofi: cálida, suave, con poco contraste y ambiente relajado.

local Lighting = game:GetService("Lighting")

-- Propiedades base de Lighting
Lighting.Brightness = 1.5
Lighting.ClockTime = 19 -- atardecer, luz cálida
Lighting.GeographicLatitude = 0
Lighting.Ambient = Color3.fromRGB(90, 70, 100)          -- sombra violeta suave
Lighting.OutdoorAmbient = Color3.fromRGB(120, 100, 110)
Lighting.ColorShift_Top = Color3.fromRGB(255, 200, 150)  -- cielo cálido
Lighting.ColorShift_Bottom = Color3.fromRGB(120, 90, 140)
Lighting.FogColor = Color3.fromRGB(140, 110, 130)
Lighting.FogStart = 50
Lighting.FogEnd = 500
Lighting.EnvironmentDiffuseScale = 0.6
Lighting.EnvironmentSpecularScale = 0.3
Lighting.GlobalShadows = true
Lighting.ShadowSoftness = 0.4
Lighting.Technology = Enum.Technology.Future -- necesario para Bloom/ColorCorrection/DepthOfField

-- Limpia efectos previos que puedan chocar
for _, fx in ipairs(Lighting:GetChildren()) do
	if fx:IsA("PostEffect") or fx:IsA("Sky") then
		fx:Destroy()
	end
end

-- Bloom suave (glow tipo lofi)
local bloom = Instance.new("BloomEffect")
bloom.Name = "LofiBloom"
bloom.Intensity = 0.6
bloom.Size = 24
bloom.Threshold = 1.3
bloom.Parent = Lighting

-- Corrección de color: tonos cálidos, saturación reducida, contraste bajo
local colorCorrection = Instance.new("ColorCorrectionEffect")
colorCorrection.Name = "LofiColorCorrection"
colorCorrection.Brightness = 0.02
colorCorrection.Contrast = -0.1
colorCorrection.Saturation = -0.2
colorCorrection.TintColor = Color3.fromRGB(255, 225, 205)
colorCorrection.Parent = Lighting

-- Profundidad de campo para look cinematográfico suave
local dof = Instance.new("DepthOfFieldEffect")
dof.Name = "LofiDepthOfField"
dof.FarIntensity = 0.2
dof.FocusDistance = 30
dof.InFocusRadius = 20
dof.NearIntensity = 0
dof.Parent = Lighting

-- Grano sutil de película
local blur = Instance.new("BlurEffect")
blur.Name = "LofiBlur"
blur.Size = 1
blur.Parent = Lighting

-- Cielo cálido (opcional, requiere texturas propias o usa uno de Studio)
local sky = Instance.new("Sky")
sky.Name = "LofiSky"
sky.SkyboxBk = "rbxasset://sky/sky512_bk.tex"
sky.SkyboxDn = "rbxasset://sky/sky512_dn.tex"
sky.SkyboxFt = "rbxasset://sky/sky512_ft.tex"
sky.SkyboxLf = "rbxasset://sky/sky512_lf.tex"
sky.SkyboxRt = "rbxasset://sky/sky512_rt.tex"
sky.SkyboxUp = "rbxasset://sky/sky512_up.tex"
sky.Parent = Lighting

print("Lofi lighting aplicada correctamente.")
