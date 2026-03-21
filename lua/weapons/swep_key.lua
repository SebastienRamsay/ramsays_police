AddCSLuaFile()


SWEP.Author				= "chara"
SWEP.Contact			= ""
SWEP.Purpose			= ""
SWEP.Instructions		= ""
SWEP.Category 			= "Bondage"
SWEP.PrintName 			= "Handcuffs Key" 
SWEP.Spawnable			= true
SWEP.AdminSpawnable		= true
SWEP.AdminOnly			= true

SWEP.UseHands = true
 
SWEP.ViewModel		= "models/weapons/c_crowbar.mdl"
SWEP.WorldModel		= "models/chara/simplehandcuffs/key.mdl"


SWEP.Primary.Automatic 		= false
SWEP.Primary.Ammo 			= "none"
SWEP.Primary.ClipSize 		= 0
SWEP.Primary.DefaultClip 	= 0

SWEP.Secondary.Automatic 	= false
SWEP.Secondary.Ammo 		= "none"
SWEP.Secondary.ClipSize 	= 0
SWEP.Secondary.DefaultClip 	= 0

function SWEP:Initialize()
	
	self.Delay = CurTime()
	self:SetModelScale(0.5, 0)
	self.AnimStart = false
	self:SetHoldType("slam")
	
end

function SWEP:PrimaryAttack()
	
	if not(self.Delay)then
	
		self.Delay = CurTime() + 2
		
	end
	
	if self.Delay <= CurTime() then
		
		local ent = self.Owner:GetEyeTrace().Entity
		
		if IsValid(ent) and ent:IsPlayer() then
			
			local distance = ( self.Owner:GetPos()-ent:GetPos() ):Length()
		
			if distance <= 100 then
			
				if ent:HandCuffed() then
					
					self.Delay = CurTime() + 2
					self.AnimStart = true
					self.Owner:SetAnimation(PLAYER_ATTACK1)
					
					if SERVER then
						ent:UnHandCuff()
					end
					
				end
				
			end
			
		end
		
	end
	
end

function SWEP:Deploy()
	
	self.Delay = CurTime() + 1
	
end

if CLIENT then

	local VM_Hook = ClientsideModel( "models/chara/simplehandcuffs/key.mdl")
	VM_Hook:SetNoDraw( true )
	
	local lerpFactor = 0
	local speed = 1.3
	local animating = false
	local startTime = 0
	local direction = 1

	function SWEP:GetViewModelPosition(EyePos, EyeAng)

		local Mul = 1.0

		local Offset = Vector( 0, -8.5, 9 )
		
		if self.AnimStart and not animating then
			animating = true
			startTime = CurTime()
			direction = 1
		end
		
		if animating then
			lerpFactor = (CurTime() - startTime) * speed
			if lerpFactor <= 1 then
				if direction == 1 then
					Offset = LerpVector(lerpFactor, Vector( 0, -8.5, 9 ), Vector( 0, -8.5, -5 ))
				else
					Offset = LerpVector(lerpFactor, Vector( 0, -8.5, -5 ), Vector( 0, -8.5, 9 ))
				end
			else
				if direction == 1 then
					direction = -1
					startTime = CurTime()
					lerpFactor = 0
				else
					Offset = Vector( 0, -8.5, 9 )
					animating = false
					self.AnimStart = false
				end
			end
		end
		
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
		ang:RotateAroundAxis( vm:GetAngles():Right(), 180 )
		ang:RotateAroundAxis( vm:GetAngles():Up(), -90 )
		ang:RotateAroundAxis( vm:GetAngles():Forward(), 100 )
		VM_Hook:SetPos( hook_matrix:GetTranslation() + hook_matrix:GetAngles():Right() * -1 + hook_matrix:GetAngles():Forward() * 2 + hook_matrix:GetAngles():Up() * -3 )
		VM_Hook:SetAngles( ang )
		VM_Hook:SetModelScale( 0.3 , 0 )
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

            local offsetVec = Vector(6, -1.5, -1.5)
            local offsetAng = Angle(90, 360, 100)

            local boneid = _Owner:LookupBone("ValveBiped.Bip01_R_Hand") 
            if !boneid then return end

            local matrix = _Owner:GetBoneMatrix(boneid)
			
            if !matrix then return end

            local newPos, newAng = LocalToWorld(offsetVec, offsetAng, matrix:GetTranslation(), matrix:GetAngles())

            paper_wm:SetPos(newPos)
            paper_wm:SetAngles(newAng)
            paper_wm:SetModelScale( 0.3, 0 )
            paper_wm:SetupBones()
            paper_wm:DrawModel()
			return
			
		end
		
		self:DrawModel()

	end
	
end