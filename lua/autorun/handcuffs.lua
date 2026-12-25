local PLAYER = FindMetaTable("Player")

function PLAYER:HandCuffed()
	
	local wep = self:GetWeapon("swep_handcuffed")
	
	
	return IsValid(wep)
	
end


function PLAYER:CuffPosition()
	
	local wep = self:GetActiveWeapon() or self:GetWeapon("swep_handcuffed")
	
	if !IsValid(wep) then
		
		wep = self:Give("swep_handcuffed")
		self:SelectWeapon("swep_handcuffed")
		
	end
	
	if IsValid(wep) then
		
		wep:SetHoldType("passive")
		
	end
	
	local bones = {
		["ValveBiped.Bip01_R_UpperArm"] = Angle(-28,18,-21),
		["ValveBiped.Bip01_L_Hand"] = Angle(0,0,119),
		["ValveBiped.Bip01_L_Forearm"] = Angle(15,20,40),
		["ValveBiped.Bip01_L_UpperArm"] = Angle(15, 26, 0),
		["ValveBiped.Bip01_R_Forearm"] = Angle(0,50,0),
		["ValveBiped.Bip01_R_Hand"] = Angle(45,34,-15),
		["ValveBiped.Bip01_L_Finger01"] = Angle(0,50,0),
		["ValveBiped.Bip01_R_Finger0"] = Angle(10,2,0),
		["ValveBiped.Bip01_R_Finger1"] = Angle(-10,0,0),
		["ValveBiped.Bip01_R_Finger11"] = Angle(0,-40,0),
		["ValveBiped.Bip01_R_Finger12"] = Angle(0,-30,0)
	}
	
	for i, v in pairs(bones) do
	
		self:ManipulateBoneAngles( self:LookupBone(i), v )
		
	end
	
	if SERVER then
		
		local ent = ents.Create("ent_handcuffs")
		ent:SetPos(self:GetPos())
		ent:SetParent(self)
		ent:Spawn()
		
		timer.Simple(0.1, function()
			
			net.Start("sendcuffsplayer")
				net.WriteEntity(ent)
				net.WriteEntity(self)
			net.Broadcast()
			
		end)
		
	end
	
end

function PLAYER:ResetBones()
	for i = 1,self:GetBoneCount() do
		self:ManipulateBoneAngles(i, Angle(0,0,0))
		self:ManipulateBonePosition(i, Vector(0,0,0))
	end
end


if SERVER then
	
	util.AddNetworkString("Officer_Receive")
	util.AddNetworkString("network_savedweapons")
	util.AddNetworkString("officer_network_menu")
	util.AddNetworkString("sendcuffsplayer")
	util.AddNetworkString("network_entervehicle")
	util.AddNetworkString("network_exitvehicle")
	util.AddNetworkString("sendconcommandcuffsreset")
	util.AddNetworkString("sendconcommandcuffsreset2")
	util.AddNetworkString("network_switchedswep")
	util.AddNetworkString("simplehandcuffs_calculateseats")
	util.AddNetworkString("network_seats")
	util.AddNetworkString("simplehandcuffs_removemodel")
	util.AddNetworkString("simplehandcuffs_removemodel2")
	util.AddNetworkString("HS_LockPicked")
	util.AddNetworkString("HS_LockpickBreak")
	util.AddNetworkString("HS_LockpickClick")
	
	cuffedPlayers = {}
	notCuffedPlayers = {}
	
	concommand.Add("Cuffs_reset_models", function()
		
		for i, v in pairs( ents.FindByClass("ent_handcuffs") ) do
				
			v:Remove()
			
		end
		
	end)
	
	hook.Add("PlayerInitialSpawn", "handcuffs_table", function(ply)
		
		table.insert(notCuffedPlayers, ply)
		
	end)
	
	hook.Add("PlayerDisconnected", "handcuffs_table", function(ply)
		
		if table.HasValue(notCuffedPlayers, ply) then
		
			table.RemoveByValue(notCuffedPlayers, ply)
			
		end
		
		if table.HasValue(cuffedPlayers, ply) then
		
			table.RemoveByValue(cuffedPlayers, ply)
			
		end
		
		if(ply.Attached)then
			if(IsValid(ply.TheRope))then
				ply.TheRope:Remove()
			end
			ply.TheRope = nil
			ply.TheAnchor = nil
			ply.TheAnchor2 = nil
		end
		
	end)
	
	net.Receive("HS_LockPicked", function(len, ply)
		
		local user = net.ReadPlayer()
		
		if IsValid(user) and user:HandCuffed() then
			
			user:UnHandCuff()
			
		end
		
	end)
	
	net.Receive("HS_LockpickClick", function(len, ply)
		
		local user = net.ReadPlayer()
		
		if IsValid(user) and user:HandCuffed() then
			
			user:EmitSound("chara/simplehandcuffs/lockpickclick.mp3")
			
		end
		
	end)

	net.Receive("HS_LockpickBreak", function(len, ply)
		
		if IsValid(ply) then
			
			ply:StripWeapon("swep_lockpick")
			ply:EmitSound("chara/simplehandcuffs/lockpickbreak.mp3")
			
		end
		
	end)
	
	net.Receive("simplehandcuffs_removemodel2", function(len, ply)
		
		for i, v in pairs( ents.FindByClass("ent_handcuffs") ) do
			
			if v:GetParent() == ply then
			
				v:Remove()
				
			end
			
		end
		
	end)
	
	net.Receive("simplehandcuffs_calculateseats", function()
		
		local bool = net.ReadBool()
		local ent = net.ReadEntity()
		local seats = ent.pSeat
		local owner = net.ReadEntity()
		local self = net.ReadEntity()
		local held = net.ReadEntity()
		
		if !seats and ent.GetPassengerSeats then
			seats = ent:GetPassengerSeats()
			print(seats)
		end
		
		if bool == true then
			
			local previousDist = math.huge
			local seat = 0
			local ply = nil
			
			for i, v in pairs(seats) do
				
				for i = 1, table.Count(seats) do
				
					if IsValid(seats[i]) then
						
						local dr = seats[i]:GetDriver()
						
						if IsValid(dr) then
							
							if dr:HandCuffed() then
								
								local dist = owner:GetPos():Distance(dr:GetPos())
								
								if dist < previousDist then
									
									previousDist = dist
									ply = dr
									
								end
								
							end
							
						end
						
					end
					
				end
				
			end
			
			if IsValid(ply) then
				
				ply:ExitVehicle()
				
			end
			
			return
		end
		
		net.Start("network_seats")
			net.WriteTable(seats)
			net.WriteEntity(owner)
			net.WriteEntity(self)
			net.WriteEntity(held)
		net.Broadcast()
		
	end)
	
	net.Receive("network_entervehicle", function()
		
		local veh = net.ReadEntity()
		local ply = net.ReadEntity()
		local owner = net.ReadEntity()
		local wep = net.ReadEntity()
		
		owner:SetRunSpeed(owner.BeforeCuffedRun)
		owner:SetWalkSpeed(owner.BeforeCuffedWalk)
		owner:SetSlowWalkSpeed(owner.BeforeCuffedSlowWalk)
		
		ply:SetRunSpeed(ply.BeforeCuffedRun or 400)
		ply:SetWalkSpeed(ply.BeforeCuffedWalk or 200)
		ply:SetSlowWalkSpeed(ply.BeforeCuffedSlowWalk or 100)
		
		ply:EnterVehicle(veh)
		Glide.SwitchSeat( ply, 2 )
		
		wep.HeldPlayer = nil
		
	end)
	
	net.Receive("network_exitvehicle", function()
		
		local ply = net.ReadEntity()
		
		ply:ExitVehicle()
		
	end)
	
	net.Receive("officer_network_menu", function()
		local officer = net.ReadEntity()
		local self = net.ReadEntity()
		
		if IsValid(self) then
		
			self.Delay = CurTime()
			self:SendWeaponAnim(ACT_VM_DRAW)
			timer.Simple(1, function()
				
				self.Idling = false
				
			end)
			
		end
		
		officer.InMenus = false
		officer:Freeze(false)
	end)
	
	net.Receive("sendconcommandcuffsreset", function(len, ply)
		
		for i, v in pairs( ents.FindByClass("ent_handcuffs") ) do
			
			if v:GetParent() == ply then
				
				v:Remove()
				
			end
			
		end
		
	end)
	
	net.Receive("Officer_Receive", function(len, ply)
		
		local wep = net.ReadString()
		local ammo = net.ReadInt(32)
		local itemID = net.ReadInt(64)
		local rarity = net.ReadString()
		local officer = net.ReadEntity()
		local victim = net.ReadEntity()
		
		if IsValid(officer) then
			
			local weapon = officer:Give(wep)
			
			if IsValid(weapon) then
			
				weapon:SetClip1( ammo or 0)
				if itemID > 0 and RInventory and RInventory.Util then
					-- The confiscated gun came out of the victim's inventory, so the
					-- officer's copy gets the same item id and rarity.
					RInventory.Util.TagWeaponWithItem(officer, weapon, itemID, rarity)
				end
				
			end
			
			for i, tabl in ipairs(victim.SavedWeapons)do
				
				if(tabl[1] == wep)then
				
					if victim:HasWeapon(wep) then
					
						victim:StripWeapon(wep)
						
					end
					
					table.remove(victim.SavedWeapons, i)
					
				end
				
			end
			
			net.Start("network_savedweapons")
				net.WriteTable(victim.SavedWeapons)
				net.WriteEntity(victim)
			net.Broadcast()
			
		end
		
	end)
	
	function PLAYER:HandCuff(owner, escaped)
		
		if !escaped then
			
			escaped = false
			
		end
		
		if !isbool(escaped) then
			
			escaped = false
			
		end
		
		self.PlyCuffed = true
		self.HandCuffsOwner = owner
		
		if !self.SavedWeapons then
			
			self.SavedWeapons = {}
			
		end
		
		if table.IsEmpty(self.SavedWeapons) then	
		
			for i, a in pairs(self:GetWeapons())do
				
				table.insert(self.SavedWeapons, {a:GetClass(), a:Clip1(), a:GetPrintName(), tonumber(a.RItemID or 0), a:GetNWString("Rarity", "")})
				
			end
			
		end
		
		net.Start("network_savedweapons")
			net.WriteTable(self.SavedWeapons)
			net.WriteEntity(self)
		net.Broadcast()
		
		local allowedSweps = {}
		
		if self:HasWeapon("swep_lockpick") then
			table.insert(allowedSweps, "swep_lockpick")
		end
		if self:HasWeapon("swep_key") then
			table.insert(allowedSweps, "swep_key")
		end
		
		if !table.IsEmpty(allowedSweps) then
			self:StripWeapons()
			for i, v in pairs(allowedSweps) do
				self:Give(v)
			end
		else
			self:StripWeapons()
		end
		
		local debuff = GetConVar("HS_HandcuffsSpeedDebuff"):GetFloat()
		
		self:Give("swep_handcuffed")
		self:SelectWeapon("swep_handcuffed")
		self:SetRunSpeed(self.BeforeCuffedRun * debuff)
		self:SetWalkSpeed(self.BeforeCuffedWalk * debuff)
		self:SetSlowWalkSpeed(self.BeforeCuffedSlowWalk * debuff)
		
		self:CuffPosition()
		
		if !table.HasValue(cuffedPlayers, self) then
			
			table.insert(cuffedPlayers, self)
			
		end
		
		if table.HasValue(notCuffedPlayers, self) then
			
			table.RemoveByValue(notCuffedPlayers, self)
			
		end
		
		self:EmitSound("chara/simplehandcuffs/handcuffs_close.mp3")
		
	end
	
	function PLAYER:UnHandCuff(key)
		
		self:ResetBones()
		
		for i, v in pairs( ents.FindByClass("ent_handcuffs") ) do
			
			if v:GetParent() == self then
				
				v:Remove()
				
			end
			
		end
		
		if !key then
			
			key = false
			
		end
		
		if !isbool(key) then
			
			key = false
			
		end
		
		if IsValid(self.HandCuffsOwner) then
		
			self.HandCuffsOwner:SetRunSpeed(self.HandCuffsOwner.BeforeCuffedRun or 400)
			self.HandCuffsOwner:SetWalkSpeed(self.HandCuffsOwner.BeforeCuffedWalk or 200)
			self.HandCuffsOwner:SetSlowWalkSpeed(self.HandCuffsOwner.BeforeCuffedSlowWalk or 100)
			
		end
		
		self:SetRunSpeed(self.BeforeCuffedRun or 400)
		self:SetWalkSpeed(self.BeforeCuffedWalk or 200)
		self:SetSlowWalkSpeed(self.BeforeCuffedSlowWalk or 100)
		
		self.PlyCuffed = false
		self.HandCuffsOwner = nil
		self:StripWeapon("swep_handcuffed")
		
		if table.HasValue(cuffedPlayers, self) then
			
			table.RemoveByValue(cuffedPlayers, self)
			
		end
		
		if !table.HasValue(notCuffedPlayers, self) then
			
			table.insert(notCuffedPlayers, self)
			
		end
		
		for i, tabl in ipairs(self.SavedWeapons)do
		
			local class = tabl[1]
			local clip = tabl[2]
			
			if !self:HasWeapon(class) then
				
				local wep = self:Give(class) or self:GetWeapon(class)
				if IsValid(wep) then
					wep:SetClip1(clip or 0)
					-- Put the inventory item back on the weapon so the stat modifiers,
					-- the rarity and the attachments survive the cuffing.
					local itemID = tonumber(tabl[4])
					if itemID and itemID > 0 and RInventory and RInventory.Util then
						RInventory.Util.TagWeaponWithItem(self, wep, itemID, tabl[5])
					end
				end
				
			end
			
		end
		
		table.Empty(self.SavedWeapons)
		
		self:EmitSound("chara/simplehandcuffs/handcuffs_open.mp3")
		
	end
	
	hook.Add("PlayerSwitchWeapon", "SimpleHandCuffs", function(ply, old, new)
		
		if IsValid(old) then
			
			if old:GetClass() == "swep_handcuffs" then
				
				if old.HeldPlayer then
					
					local held = old.HeldPlayer
					
					ply:SetRunSpeed(ply.BeforeCuffedRun or 400)
					ply:SetWalkSpeed(ply.BeforeCuffedWalk or 200)
					ply:SetSlowWalkSpeed(ply.BeforeCuffedSlowWalk or 100)
					
					local debuff = GetConVar("HS_HandcuffsSpeedDebuff"):GetFloat()
					
					held:SetRunSpeed(held.BeforeCuffedRun * debuff)
					held:SetWalkSpeed(held.BeforeCuffedWalk * debuff)
					held:SetSlowWalkSpeed(held.BeforeCuffedSlowWalk * debuff)
					
					old.HeldPlayer = nil
					
					net.Start("network_switchedswep")
						net.WriteEntity(old)
					net.Send(ply)
					
				end
				
			end
			
			if old:GetClass() == "swep_handcuffed" then return true end
			
		end
		
	end)
	
	hook.Add("Think", "CuffThink", function()
		
		for i, a in ipairs(cuffedPlayers)do
			
			if IsValid(a) and a:InVehicle() then
				
				local veh = a:GetVehicle()
				
				if istable(simfphys) then
					
					local simf = a:GetSimfphys()
					
					if IsValid(simf) then
						
						if a:IsDrivingSimfphys() then
							
							if simf:GetActive() then
								
								simf:StopEngine()
								
							end
							
						end
						
					end
					
				end
				
				if veh:GetDriver() == a then
					
					if veh:IsEngineStarted() then
						
						veh:StartEngine(false)
						
					end
					
				end
				
			end
			
			if IsValid(a) and (a.Attached)then
				if not(a.TheRope)then
					local ent = ents.Create("prop_physics")
					ent:SetPos(a.Attached)
					ent:Spawn()
					ent:DropToFloor()
					a.Attached = ent:GetPos()
					ent:Remove()
					if not(a.TheAnchor)then
						a.TheAnchor = constraint.CreateStaticAnchorPoint(a.Attached + Vector(0,0,5))
					end	
					if not(a.TheAnchor2)then
						a.TheAnchor2 = constraint.CreateStaticAnchorPoint(a:GetPos() + Vector(0,0,30))
					end	
					
					if(IsValid(a.TheAnchor) && IsValid(a.TheAnchor2))then
						a.TheRope = constraint.CreateKeyframeRope(a:GetPos(), 4,"cable/rope", nil, a.TheAnchor2, Vector(0,2,0), 0, a.TheAnchor, Vector(0,0,0), 0, {Collide = 1})
					end
				end

				if(IsValid(a.TheRope))then
					a.TheRope:SetMaterial("cable/rope")
					a.TheRope:SetKeyValue("Rope Material", "cable/rope")
					a.TheRope:SetKeyValue("Length", 100)
					a.TheRope:SetKeyValue("Slack", 15)
					a.TheRope:SetKeyValue("Width", 1)
					a.TheRope:SetKeyValue("Subdivision", 5)
				end
				if(IsValid(a.TheAnchor))then
					a.TheAnchor:SetPos(a.Attached + Vector(0,0,5))
				end
				if(IsValid(a.TheAnchor2))then
					
					local hip = a:LookupBone("ValveBiped.Bip01_R_Hand")
					local pos = a:GetBonePosition(hip)
					if pos == a:GetPos() then
						pos = a:GetBoneMatrix(hip):GetTranslation()
					end
					
					a.TheAnchor2:SetPos(pos)
					
				end
			else
				if IsValid(a) then
					if(IsValid(a.TheRope))then
						a.TheRope:Remove()
					end
					a.TheRope = nil
					a.TheAnchor = nil
					a.TheAnchor2 = nil
				end
			end
			
			if IsValid(a) and (a.Attached)then

				local dir = (a.Attached - a:GetPos())
				
				if(dir:Length() > 60)then
				
					dir = dir:GetNormalized()
					
					a:SetVelocity(dir * 300 * FrameTime() * 60)
				
				end			
				
			end
			
			local conv = GetConVar("HS_EscapeAllowed")
			
			if not conv:GetBool() then
				
				if !a:HandCuffed() then

					if a.PlyCuffed == true and a:Alive() then
						
						a:HandCuff(a.HandCuffsOwner, true)
						
					end
					
				end
				
			end
			
		end
		
		for i, v in pairs(notCuffedPlayers) do
			
			if IsValid(v) and v.InMenus == true then
				
				if v:IsFrozen() then
				
					v:Freeze(true)
					
				end
				
			else
				
				if IsValid(v) and v:IsFrozen() then
				
					v:Freeze(false)
					
				end
				
			end
			
			if IsValid(v) and (!v.Attached)then
				if(IsValid(v.TheRope))then
					v.TheRope:Remove()
				end
				v.TheRope = nil
				v.TheAnchor = nil
				v.TheAnchor2 = nil
			end
			
		end
		
	end)
	
end

if CLIENT then
	
	concommand.Add("Cuffs_reset_model", function()
		
		net.Start("sendconcommandcuffsreset")
		net.SendToServer()
		
	end)
	
	net.Receive("network_switchedswep", function()
		
		local wep = net.ReadEntity()
		
		wep.HeldPlayer = nil
		
	end)
	
	net.Receive("network_savedweapons", function()
		
		local tabl = net.ReadTable()
		local ply = net.ReadEntity()
		
		ply.SavedWeapons = tabl
		
	end)
	
	net.Receive("simplehandcuffs_removemodel", function()
		
		net.Start("simplehandcuffs_removemodel2")
		net.SendToServer()
		
	end)
	
end