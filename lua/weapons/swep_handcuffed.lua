AddCSLuaFile()


SWEP.Author				= "chara"
SWEP.Contact			= ""
SWEP.Purpose			= ""
SWEP.Instructions		= ""
SWEP.Category 			= "Bondage"
SWEP.PrintName 			= "Handcuffed" 
SWEP.Spawnable			= false
SWEP.AdminSpawnable		= false
SWEP.AdminOnly			= false
SWEP.AnimPrefix	 = "passive"
SWEP.HoldType = "passive";

SWEP.UseHands = false
 
SWEP.ViewModel		= "models/weapons/c_arms_refugee.mdl"
SWEP.WorldModel		= ""


SWEP.Primary.Automatic 		= false
SWEP.Primary.Ammo 			= "none"
SWEP.Primary.ClipSize 		= 0
SWEP.Primary.DefaultClip 	= 0

SWEP.Secondary.Automatic 	= false
SWEP.Secondary.Ammo 		= "none"
SWEP.Secondary.ClipSize 	= 0
SWEP.Secondary.DefaultClip 	= 0

SWEP.Cuffs = true
SWEP.LockPickFails = 0

local window
local indicator
local direction = 1
local speed
local targetAreaStart
local targetAreaEnd
local strikes = 0
local successes = 0
local mouseDown = false
local lockoutTime
local convBlock = true

function SWEP:PrimaryAttack()
	
    self:SetNextPrimaryFire(CurTime() + 1)
	
    local ply = self:GetOwner()
	local conLock = GetConVar("HS_LockpickYourself"):GetBool()
	local conFails = GetConVar("HS_LockpickMaxFails"):GetInt()
	conFails = math.floor(conFails)
	
	if CLIENT and conLock then
		
		convBlock = GetConVar("HS_HandCuffsBlockLockpicking"):GetBool()
		
		if ply:HasWeapon("swep_lockpick") then
		
			if convBlock and self.LockPickFails < conFails or !convBlock then
				
				StartLockPicking(ply, self)
				
			end
			
		end
		
	end
end

function SWEP:SecondaryAttack()
	
    self:SetNextSecondaryFire(CurTime() + 1)
	
    local ply = self:GetOwner()
	
	if SERVER then
		
		if ply:HasWeapon("swep_key") then
			
			if ply:HandCuffed() then
				
				ply:UnHandCuff()
				
			end
			
		end
		
	end
	
end

function SWEP:OnRemove()
	
	if window then
		
		window:Close()
		
	end
	
end

local delay = CurTime()

function StartLockPicking(ply, weapon)
    if IsValid(window) or (convBlock and ply:GetNWBool("IsLockout") ) then return end -- Prevent creating multiple windows and starting during lockout
	local cycles = GetConVar("HS_LockpickCycles"):GetInt()
	cycles = math.floor(cycles)
	delay = CurTime() + 0.5
	
	lockoutTime = GetConVar("HS_HandcuffsLockOutTime"):GetInt()
	
    window = vgui.Create("DFrame")
    window:SetSize(ScrW() * 0.3, ScrH() * 0.2) -- Increase frame height
    window:Center()
    window:SetTitle("Lock Picking")
    window:SetMouseInputEnabled(true)
    window:ShowCloseButton(true)
	window.btnMaxim:SetVisible(false)
	window.btnMinim:SetVisible(false)
	window.Paint = function(self, w, h)
		draw.RoundedBox(0, 0, 0, w, h, Color(0, 0, 0, 100))
	end
	window.PaintOver = function(self, w, h)
		surface.SetDrawColor(Color(0,0,0))
		surface.DrawOutlinedRect(0,0,w,h,2)
	end
	
    local indicatorArea = vgui.Create("DPanel", window)
    indicatorArea:SetSize(window:GetWide(), window:GetTall() / 2)
    indicatorArea:SetPos(0, window:GetTall() / 4)
    indicatorArea:SetBackgroundColor(Color(0, 0, 0,150))

    -- Add success and failure counters
    local successLabel = vgui.Create("DLabel", window)
    successLabel:SetPos(10, 20)
    successLabel:SetText("Success: 0")
    successLabel:SetTextColor(Color(0, 255, 0)) -- Set text color to green

    local failureLabel = vgui.Create("DLabel", window)
    failureLabel:SetPos(window:GetWide() - 100, 20)
    failureLabel:SetText("Fail: 0")
    failureLabel:SetTextColor(Color(255, 0, 0)) -- Set text color to red

    -- Randomly generate target area
    local windowWidth = window:GetWide()
    local targetAreaWidth = math.random(10, 50) -- Random width between 2 and 10
    targetAreaStart = math.random(0, windowWidth - targetAreaWidth)
    targetAreaEnd = targetAreaStart + targetAreaWidth

    local targetArea = vgui.Create("DPanel", indicatorArea)
    targetArea:SetSize(targetAreaWidth, window:GetTall() / 2)
    targetArea:SetPos(targetAreaStart, 0)
    targetArea:SetBackgroundColor(Color(255, 255, 0, 100))

    indicator = vgui.Create("DPanel", indicatorArea)
    indicator:SetSize(10, window:GetTall() / 2)
    indicator:SetPos(0, 0)
    indicator:SetBackgroundColor(Color(150, 150, 150))
	indicator.PaintOver = function(self, w, h)
		surface.SetDrawColor(Color(255,255,0,100))
		surface.DrawOutlinedRect(0,0,w,h,1)
	end

    function indicator:Think()
        local x, y = self:GetPos()
        local distance = math.abs(x - targetAreaStart) -- Distance from the start of the target area
        speed = 1 + (math.random(0.1, 1.5) - distance / window:GetWide()) -- Speed increases as the indicator gets closer to the target area
        x = x + FrameTime() * 500 * direction * speed -- Adjust speed as needed
        if x > indicatorArea:GetWide() then
            direction = -1
        elseif x < 0 then
            direction = 1
        end
        self:SetPos(x, y)
		
		if delay <= CurTime() then
			
			if input.IsMouseDown(MOUSE_RIGHT) then
				window:Close()
				return
			end
			
			if input.IsMouseDown(MOUSE_LEFT) then
				if not mouseDown then
					window:OnMousePressed(MOUSE_LEFT)
					mouseDown = true
					delay = CurTime() + 0.5
				end
			else
				mouseDown = false
			end
			
		end
		
    end

    function window:OnMousePressed(mouseCode)
		if mouseCode == MOUSE_LEFT then
			local x, y = indicator:GetPos()
			local indicatorWidth = indicator:GetWide() -- Get the width of the indicator
			net.Start("HS_LockpickClick")
				net.WritePlayer(ply)
			net.SendToServer()
			if x <= targetAreaEnd and x + indicatorWidth >= targetAreaStart then
				successes = successes + 1
				successLabel:SetText("Success: " .. successes) -- Update success counter
				if successes >= cycles then
					net.Start("HS_LockPicked")
						net.WritePlayer(ply)
					net.SendToServer()
					timer.Simple(0.1, function()
						if IsValid(ply) and IsValid(window) then
							window:Close()
						end
					end)
					return
				end
			else
				strikes = strikes + 1
				
				local maxStrikes = GetConVar("HS_LockpickMaxStrikes"):GetInt()
				maxStrikes = math.floor(maxStrikes)
				
				failureLabel:SetText("Fail: " .. strikes) -- Update failure counter
				if strikes >= maxStrikes then
					if convBlock then
						weapon.LockPickFails = weapon.LockPickFails + 1
						ply:SetNWBool("IsLockout", true)
						timer.Simple(lockoutTime, function()
							if IsValid(ply) then
								ply:SetNWBool("IsLockout", false)
							end
						end)
					end
					window:Close()
					self.delay = CurTime() + 2
					net.Start("HS_LockpickBreak")
					net.SendToServer()
					return
				end
			end

			indicator:SetPos(0, 0)
			targetAreaWidth = math.random(10, 50)
			targetAreaStart = math.random(0, windowWidth - targetAreaWidth)
			targetAreaEnd = targetAreaStart + targetAreaWidth
			targetArea:SetSize(targetAreaWidth, window:GetTall() / 2)
			targetArea:SetPos(targetAreaStart, 0)
		end
	end

    window.OnClose = function()
        window = nil
        strikes = 0
        successes = 0
    end -- Reset when closed
end

function SWEP:CanSecondaryAttack()
	
	return false
	
end

function SWEP:Reload()

end

function SWEP:Holster()
	
	return false
	
end

function SWEP:Think()
	
	self:SetHoldType("passive")
	
end

function SWEP:DrawHUD()
    draw.SimpleTextOutlined("You're Handcuffed!","Trebuchet24",ScrW()/2,ScrH()/12,Color(255,255,255,255), TEXT_ALIGN_CENTER, TEXT_ALIGN_BOTTOM,2,Color(0,0,0,255))
end