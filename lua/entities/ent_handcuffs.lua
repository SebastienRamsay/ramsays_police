AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"

ENT.Editable	= true
ENT.PrintName	= "handcuffs"
ENT.Category 	= "Bondage"
ENT.Spawnable 	= false
ENT.AdminOnly 	= false

net.Receive("sendcuffsplayer", function()
	
	local ent = net.ReadEntity()
	local ply = net.ReadEntity()
	
	ent.CuffedPlayer = ply
	
end)

function ENT:Initialize()
	if SERVER then
		self.Entity:SetModel("models/chara/simplehandcuffs/handcuffs.mdl")	
		self.Entity:PhysicsInit( SOLID_NONE )
		self.Entity:SetMoveType( MOVETYPE_VPHYSICS )
		self.Entity:SetSolid( SOLID_NONE )
		self.Entity:SetUseType( SIMPLE_USE )
	end
end

function ENT:Draw()

	local owner = self.CuffedPlayer
	
	if !IsValid(owner) or !owner or !owner:IsPlayer() or !owner:Alive() then return end
	
	local boneindex = owner:LookupBone("ValveBiped.Bip01_R_Hand")
	if boneindex then
		local pos, ang = owner:GetBonePosition(boneindex)
		if pos and pos ~= owner:GetPos() then	

			ang:RotateAroundAxis(ang:Right(),115)
			ang:RotateAroundAxis(ang:Up(),15)
			ang:RotateAroundAxis(ang:Forward(),1)
			self.Entity:SetPos(pos + ang:Right() + ang:Up()*0.5 + ang:Forward()*-5.8)	
					
			self.Entity:SetAngles(ang)
		end
    end
	
	if owner == LocalPlayer() then
		if owner:EyeAngles().p > 55 then
			return
		end
	end	
	
	self.Entity:DrawModel()
end