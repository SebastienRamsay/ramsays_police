AddCSLuaFile()


SWEP.Author				= "chara"
SWEP.Contact			= ""
SWEP.Purpose			= ""
SWEP.Instructions		= ""
SWEP.Category 			= "Bondage"
SWEP.PrintName 			= "Lockpick" 
SWEP.Spawnable			= true
SWEP.AdminSpawnable		= true
SWEP.AdminOnly			= true

SWEP.UseHands = true
 
SWEP.ViewModel		= "models/weapons/c_crowbar.mdl"
SWEP.WorldModel		= "models/chara/paperclip/paperclip.mdl"


SWEP.Primary.Automatic 		= false
SWEP.Primary.Ammo 			= "none"
SWEP.Primary.ClipSize 		= 0
SWEP.Primary.DefaultClip 	= 0

SWEP.Secondary.Automatic 	= false
SWEP.Secondary.Ammo 		= "none"
SWEP.Secondary.ClipSize 	= 0
SWEP.Secondary.DefaultClip 	= 0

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
	
	if !self.delay then
		self.delay = CurTime()
	end
	local ply = self.Owner
	local user = ply:GetEyeTrace().Entity
	
	if user:IsPlayer() and user:HandCuffed() and CLIENT then
		
		local weapon = user:GetActiveWeapon()
		local conLock = GetConVar("HS_LockPickPlayers"):GetBool()
		local conFails = GetConVar("HS_LockpickMaxFails"):GetInt()
		conFails = math.floor(conFails)
		convBlock = GetConVar("HS_HandCuffsBlockLockpicking"):GetBool()
		
		if conLock and IsValid(weapon) then
			
			if weapon.Cuffs then
				
				if convBlock and weapon.LockPickFails <= conFails or !convBlock then
				
					if self.delay <= CurTime() then
						
						local dist = ply:GetPos():Distance(user:GetPos())
						
						if dist <= 60 then
							
							self.delay = CurTime() + 2
							
							StartLockPickingUser(ply, user, weapon)
							
						end
						
					end
					
				end
				
			end
			
		end
		
	end
	
end

function SWEP:SecondaryAttack()
	
	
	
end

function SWEP:Reload()

	
	
end

local delay = CurTime()

function StartLockPickingUser(ply, user, weapon)
    if IsValid(window) or (convBlock and user:GetNWBool("IsLockout") ) then return end -- Prevent creating multiple windows and starting during lockout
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
				net.WritePlayer(user)
			net.SendToServer()
			if x <= targetAreaEnd and x + indicatorWidth >= targetAreaStart then
				successes = successes + 1
				successLabel:SetText("Success: " .. successes) -- Update success counter
				if successes >= cycles then
					net.Start("HS_LockPicked")
						net.WritePlayer(user)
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
						user:SetNWBool("IsLockout", true)
						timer.Simple(lockoutTime, function()
							if IsValid(ply) then
								user:SetNWBool("IsLockout", false)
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

if CLIENT then

	local VM_Hook = ClientsideModel( "models/chara/paperclip/paperclip.mdl")
	VM_Hook:SetNoDraw( true )
	
	function SWEP:GetViewModelPosition(EyePos, EyeAng)

		local Mul = 1.0

		local Offset = Vector( 0, -8.5, 9 )

			EyeAng = EyeAng * 1

			EyeAng:RotateAroundAxis(EyeAng:Right(), 0)
			EyeAng:RotateAroundAxis(EyeAng:Up(), 0)
			EyeAng:RotateAroundAxis(EyeAng:Forward(), 0)


		local Right     = EyeAng:Right()
		local Up         = EyeAng:Up()
		local Forward     = EyeAng:Forward()

		EyePos = EyePos + Offset.x * Right * Mul
		EyePos = EyePos + Offset.y * Forward * Mul
		EyePos = EyePos + Offset.z * Up * Mul

		return EyePos, EyeAng
	end
	
	function SWEP:ViewModelDrawn(vm)

		if !IsValid(vm) then return end

		vm:SetMaterial( "vgui/hsv" )

		local att = self.Owner:GetViewModel():GetAttachment( 1 )
		local hook_matrix = vm:GetBoneMatrix(24)
		local ang = vm:GetAngles()
		ang:RotateAroundAxis( vm:GetAngles():Right(), 90 )
		ang:RotateAroundAxis( vm:GetAngles():Up(), 90 )
		ang:RotateAroundAxis( vm:GetAngles():Forward(), 10 )
		VM_Hook:SetPos( hook_matrix:GetTranslation() + hook_matrix:GetAngles():Right() * 2 + hook_matrix:GetAngles():Forward() * 2 + hook_matrix:GetAngles():Up() * -0.5 )
		VM_Hook:SetAngles( ang )
		VM_Hook:SetModelScale( 0.5 , 0 )
		VM_Hook:SetupBones()
		VM_Hook:DrawModel()
	end

	function SWEP:Holster()
	
		local vm = self.Owner:GetViewModel()

		if IsValid( vm ) then

			self.Owner:GetViewModel():SetMaterial( nil )

		end
		
	end
	
	function SWEP:OnRemove()
		
		local owner = self.Owner
		
		if IsValid(owner) then
			
			local vm = owner:GetViewModel()

			if IsValid( vm ) then

				owner:GetViewModel():SetMaterial( nil )

			end
			
		end
		
	end
	
	local paper_wm = ClientsideModel(SWEP.WorldModel)
    paper_wm:SetNoDraw(true)

    function SWEP:DrawWorldModel()

        local _Owner = self:GetOwner()

        if (IsValid(_Owner)) then

            local offsetVec = Vector(4, -2,0)
            local offsetAng = Angle(90, 0, 90)

            local boneid = _Owner:LookupBone("ValveBiped.Bip01_R_Hand") 
            if !boneid then return end

            local matrix = _Owner:GetBoneMatrix(boneid)
			
            if !matrix then return end

            local newPos, newAng = LocalToWorld(offsetVec, offsetAng, matrix:GetTranslation(), matrix:GetAngles())

            paper_wm:SetPos(newPos)
            paper_wm:SetAngles(newAng)
            paper_wm:SetModelScale( 0.5, 0 )
            paper_wm:SetupBones()
            paper_wm:DrawModel()
			return
			
		end
		
		self:DrawModel()

	end
	
end