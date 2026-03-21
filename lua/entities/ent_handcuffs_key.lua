AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"

ENT.Editable		= true
ENT.PrintName		= "Key"
ENT.Category 		= "Bondage"
ENT.Spawnable 		= true
ENT.AdminOnly 	= true


function ENT:Initialize()

	if SERVER then
		self:SetModel("models/chara/simplehandcuffs/key.mdl")
		self:SetModelScale(0.5)
		self:PhysicsInit( SOLID_VPHYSICS )      -- Make us work with physics,
		self:SetMoveType( MOVETYPE_VPHYSICS )   -- after all, gmod is a physics
		self:SetSolid( SOLID_VPHYSICS )         -- Toolbox
		
		local phys = self:GetPhysicsObject()
		if (phys:IsValid()) then
			phys:Wake()
		end
	end
end

function ENT:Think()
	
	for i, v in pairs(ents.FindInSphere(self:GetPos(), 25)) do
		
		if IsValid(v) then
			
			if v:IsPlayer() then
				
				if v:HandCuffed() then
					
					if SERVER then
						
						if !v.KeyOpening then
							
							v.KeyOpening = true
							
							timer.Simple(1, function()
								
								if !IsValid(v) then return end
								
								if !v:Alive() then 
									
									v.Attached = false
									v.Cuffed = false
									v.PlyCuffed = false
									v.HandCuffsOwner = nil
									
									return
									
								end
								
								v:UnHandCuff(true)
								
								v.KeyOpening = false
								
								v.Attached = false
								
								v:SetRunSpeed(v.BeforeCuffedRun or 400)
								v:SetWalkSpeed(v.BeforeCuffedWalk or 200)
								v:SetSlowWalkSpeed(v.BeforeCuffedSlowWalk or 100)
								
							end)
							
							self:Remove()
							
							break
							
						end
						
					end
					
				end
				
			end
			
		end
		
	end
	
end