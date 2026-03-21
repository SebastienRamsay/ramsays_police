AddCSLuaFile()


SWEP.Author				= "chara"
SWEP.Contact			= ""
SWEP.Purpose			= ""
SWEP.Instructions		= ""
SWEP.Category 			= "Bondage"
SWEP.PrintName 			= "Handcuffs" 
SWEP.Spawnable			= true
SWEP.AdminSpawnable		= true
SWEP.AdminOnly			= true

SWEP.UseHands = true
 
SWEP.ViewModel		= "models/chara/simplehandcuffs/v_handcuffs.mdl"
SWEP.WorldModel		= "models/chara/simplehandcuffs/w_handcuffs.mdl"


SWEP.Primary.Automatic 		= false
SWEP.Primary.Ammo 			= "none"
SWEP.Primary.ClipSize 		= 0
SWEP.Primary.DefaultClip 	= 0

SWEP.Secondary.Automatic 	= false
SWEP.Secondary.Ammo 		= "none"
SWEP.Secondary.ClipSize 	= 0
SWEP.Secondary.DefaultClip 	= 0

SWEP.HeldPlayer = nil

net.Receive("network_seats", function()
	
	local seats = net.ReadTable()
	local owner = net.ReadEntity()
	local self = net.ReadEntity()
	local held = net.ReadEntity()
	
	if !istable(seats) then return end
	if !IsValid(owner) then return end
	if !IsValid(self) then return end
	if !IsValid(held) then return end
	
	if #seats > 0 then
		
		local prevDist = math.huge
		local seat = nil
		
		for i, v in pairs(seats) do
			
			if !IsValid(v) then continue end
			if !v.GetPos then continue end
			
			local dist = owner:GetPos():Distance(v:GetPos())
			
			if !IsValid(v:GetDriver()) then
				
				if dist < prevDist then
					
					prevDist = dist
					seat = v
					
				end
				
			end
			
		end
		
		if IsValid(seat) then
			
			net.Start("network_entervehicle")
				net.WriteEntity(seat)
				net.WriteEntity(held)
				net.WriteEntity(owner)
				net.WriteEntity(self)
			net.SendToServer()
			
			self.HeldPlayer = nil
			
		end
		
	end
	
end)

function SWEP:Initialize()
	
	self.Delay = CurTime()
	
	if IsValid(self.Owner) then
	
		timer.Simple(1, function()
			if IsValid(self.Owner) then
				self.Owner.BeforeCuffedRun = self.Owner:GetRunSpeed()
				self.Owner.BeforeCuffedWalk = self.Owner:GetWalkSpeed()
				self.Owner.BeforeCuffedSlowWalk = self.Owner:GetSlowWalkSpeed()
			end
		end)
	
	end
	
end

function SWEP:Equip()
	
	if IsValid(self.Owner) then
	
		timer.Simple(1, function()
			if IsValid(self.Owner) then
				self.Owner.BeforeCuffedRun = self.Owner:GetRunSpeed()
				self.Owner.BeforeCuffedWalk = self.Owner:GetWalkSpeed()
				self.Owner.BeforeCuffedSlowWalk = self.Owner:GetSlowWalkSpeed()
			end
		end)
	
	end
	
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
			
				if SERVER then
					
					if !ent:HandCuffed() then
					
						self.Delay = CurTime() + 2
						
						ent:EmitSound("chara/simplehandcuffs/handcuffs_close")
						
						self:SendWeaponAnim(ACT_VM_PRIMARYATTACK)
							
						timer.Create("reDraw" .. tostring(self), 1,1,function()
							self:SendWeaponAnim(ACT_VM_DRAW)
						end)
						
						timer.Simple(1, function()
							
							if IsValid(ent) then
								
								ent.BeforeCuffedRun = ent:GetRunSpeed()
								ent.BeforeCuffedWalk = ent:GetWalkSpeed()
								ent.BeforeCuffedSlowWalk = ent:GetSlowWalkSpeed()
								ent:HandCuff(self.Owner, false)
								
							end
							
						end)
						
					end
					
				end
				
			end
			
		end
		
	end
	
end

function SWEP:SecondaryAttack()
	
	if not(self.Delay)then
	
		self.Delay = CurTime() + 2
		
	end
	
	if self.Delay <= CurTime() then
		
		self.Delay = CurTime() + 2
		
		if SERVER then
			self.Owner:EmitSound("chara/simplehandcuffs/handcuffs_close")
			self:SendWeaponAnim(ACT_VM_HOLSTER)
			timer.Create("cuffing yourself" .. tostring(self), 1,1,function()
				self.Owner:HandCuff(self.Owner, false)
			end)
			
		end
	
	end
	
end

function SWEP:Reload()

	--menu for handcuffed player with name, options
		
	local ent = self.Owner:GetEyeTrace().Entity
	
	if IsValid(ent) and ent:IsPlayer() then
		
		local distance = ( self.Owner:GetPos()-ent:GetPos() ):Length()
	
		if distance <= 100 then

			if(ent:HandCuffed())then
				
				if SERVER then	--this is server
					self:SendWeaponAnim(ACT_VM_HOLSTER)
					self.Owner:Freeze(true)
				end
				
				OpenMenu(ent, self)
				self.Owner.InMenus = true
				
			end
			
		end
		
	end
	
end

function OpenMenu(victim, wepon)
	
	if CLIENT then
	
		local officer = LocalPlayer()
		
		if !officer.Frame then
			
			local frame = vgui.Create("DFrame")
			frame:SetSize(ScrW() * 0.4, ScrH() * 0.4)
			frame:Center()
			frame:MakePopup()
			frame:SetSizable(false)
			frame:SetDraggable(false)
			frame.Paint = function(self, w, h)
				draw.RoundedBox( 0, 0, 0, w, h, Color( 0, 0, 0, 200 ) )
			end
			
			function frame:OnRemove()
				officer.Frame = nil
				officer.InMenus = false
				
				net.Start("officer_network_menu")
					net.WriteEntity(officer)
					net.WriteEntity(wepon)
				net.SendToServer()
				
			end
			
			officer.Frame = frame
			
			local W, H = frame:GetSize()
			
			frame:SetTitle("")
			
			local daNam = victim:Nick() .. " | " .. victim:SteamID()
			
			local name = vgui.Create("DTextEntry", frame)
			name:SetFont("DermaLarge")
			name:SetTextColor(Color(255,255,255,255))
			name:SetText( daNam)
			name:SetSize(W * 0.5, H * 0.07)
			local x, y = name:GetSize()
			name:SetPos(W * 0.5 - x/2, H * 0.05 - y/2)
			name.Think = function()
				if(name:GetValue() != daNam)then
					name:SetText(daNam)
				end
			end
			name:SetPaintBackground(false)
			
			local scroll = vgui.Create( "DScrollPanel", frame )
			scroll:SetPos(11, H * 0.2)
			scroll:SetSize(W-11, H * 0.6)
			
			local list = vgui.Create( "DIconLayout", scroll )
			list:Dock(FILL)
			list:SetSpaceY( 5 )
			list:SetSpaceX( 5 )
			
			local function Populate()
			
				list:Clear()
			
				for i = 1, #victim.SavedWeapons do
					local icon = list:Add( "DImageButton" )
					icon:SetSize(100, 100)
					icon:SetMaterial( "entities/".. victim.SavedWeapons[i][1] ..".png" )
					icon.DoClick = function()
						
						if !table.IsEmpty(victim.SavedWeapons) then
							if(victim.SavedWeapons[i])then
								net.Start("Officer_Receive")
									net.WriteString(victim.SavedWeapons[i][1])
									net.WriteInt(victim.SavedWeapons[i][2],32)
									net.WriteEntity(officer)
									net.WriteEntity(victim)
								net.SendToServer()
								
								icon.Fading = 255
								
								
								timer.Create(tostring(icon) .. "fade", 0.01, 255, function()
									if(IsValid(icon))then
									
										icon:SetColor(Color(icon.Fading,icon.Fading,icon.Fading, icon.Fading))
										icon.TheTex:SetColor(Color(icon.Fading,icon.Fading,icon.Fading, icon.Fading))
										
										icon.Fading = icon.Fading - 15
									end
								end)
								
								timer.Simple(0.5, function() --magic
								
									Populate()
									
								end)
							end
						else
						
							list:Clear()
							
						end
						
					end
					
					local iconOverlay  = vgui.Create("DImage", icon)
					iconOverlay:SetSize(icon:GetSize())
					iconOverlay:Center()
					iconOverlay.Paint = function(self, w, h)
						draw.RoundedBox( 5, 0, h * 0.8, w, h * 0.2, Color( 0, 0, 0, 225 ) )
					end
					
					
					local nam = victim.SavedWeapons[i][3]
					
					local weaponName = vgui.Create("DLabel", icon)
					weaponName:SetText(nam)
					weaponName:SetFont("CreditsText")
					weaponName:SetColor(Color(0,255,255))
					weaponName:SizeToContents()
					local x, y = weaponName:GetSize()
					weaponName:SetPos(50 - x/2, 100 - y)
					
					icon.TheTex = weaponName
					
				end
			end
			
			Populate()
			
		end
		
	end
	
end


function SWEP:Deploy()
	
	self.Delay = CurTime() + 1
		
	self:SendWeaponAnim(ACT_VM_DRAW)
	
end



function SWEP:Think()
	
	if self.HeldPlayer then
		
		if !self.HeldPlayer:HandCuffed() then
			
			if SERVER then
				
				self.Owner:SetRunSpeed(self.Owner.BeforeCuffedRun)
				self.Owner:SetWalkSpeed(self.Owner.BeforeCuffedWalk)
				self.Owner:SetSlowWalkSpeed(self.Owner.BeforeCuffedSlowWalk)
				
			end
			
			self.HeldPlayer = nil
			
		end
		
	end
	
	
	if not(self.Delay2)then
	
		self.Delay2 = CurTime() + 2
		
	end
	
	
	if not(self.Owner.InMenus)then
		if self.Delay <= CurTime() then
			if not(self.Idling)then
				self:SendWeaponAnim(ACT_VM_IDLE)
				self.Idling = true
			end
		else
			self.Idling = false
		end
	end
	
	if self.Delay2 <= CurTime() then
		
		if CLIENT then
		
			if input.IsMouseDown(MOUSE_MIDDLE) then
				
				local tr = self.Owner:GetEyeTrace()
				local ent = tr.Entity -- gets entity
				
				if IsValid(ent) then
				
					local distance = ( self.Owner:GetPos()-ent:GetPos() ):Length()	-- gets distance
				
					if distance <= 250 then
					
						if LVS and LVS.VehiclesStored and istable(LVS.VehiclesStored) then
							
							if table.HasValue(LVS.VehiclesStored, ent) then
									
								net.Start("simplehandcuffs_calculateseats")
									net.WriteBool(!self.HeldPlayer)
									net.WriteEntity(ent)
									net.WriteEntity(self.Owner)
									net.WriteEntity(self)
									net.WriteEntity(self.HeldPlayer)
								net.SendToServer()
								
								self.Delay2 = CurTime() + 2
								
								return
								
							end
						
						end
						
						if ent:GetClass() == "gmod_sent_vehicle_fphysics_base" then
							
							net.Start("simplehandcuffs_calculateseats")
								net.WriteBool(!self.HeldPlayer)
								net.WriteEntity(ent)
								net.WriteEntity(self.Owner)
								net.WriteEntity(self)
								net.WriteEntity(self.HeldPlayer)
							net.SendToServer()
							
							self.Delay2 = CurTime() + 2
							
							return
							
						end
						
						if ent:IsVehicle() then
							
							print(ent.SV_HandcuffedPlayerEnterVehicle)
							
							if self.HeldPlayer then
								
								net.Start("network_entervehicle")
									net.WriteEntity(ent)
									net.WriteEntity(self.HeldPlayer)
									net.WriteEntity(self.Owner)
									net.WriteEntity(self)
								net.SendToServer()
								
								timer.Simple(1, function()
									
									self.HeldPlayer = nil
									
								end)
								
							else
								
								local dr = ent:GetDriver()
								local passengers = {}
								
								if ent.GetPassenger then
									
									for i=1, 50 do
										
										local pg = ent:GetPassenger(i)
										
										if IsValid(pg) then
										
											table.insert(passengers, pg)
											
										end
										
									end
									
								end
								
								if IsValid(dr) then
									
									if dr:HandCuffed() then
										
										net.Start("network_exitvehicle")
											net.WriteEntity(dr)
										net.SendToServer()
										
									end
									
								else
									
									if !table.IsEmpty(passengers) then
										
										for i, v in pairs(passengers) do
											
											if v:HandCuffed() then
												
												net.Start("network_exitvehicle")
													net.WriteEntity(v)
												net.SendToServer()
												
												break
												
											end
											
										end
										
									else
										
										if self.HeldPlayer then
											
											self.HeldPlayer:EnterVehicle(ent)
											
										end
										
									end
									
								end
								
							end
							
							self.Delay2 = CurTime() + 2
							
						end
						
					end
				
				end
				
			end
			
		end
		
		if self.Owner:KeyDown(IN_USE) then
		
			local tr = self.Owner:GetEyeTrace()
			local ent = tr.Entity -- gets entity
			
			if IsValid(ent) then
			
				local distance = ( self.Owner:GetPos()-ent:GetPos() ):Length()	-- gets distance
			
				if distance <= 100 then
				
					if ent:IsPlayer() and ent:HandCuffed() then	-- checks if it exist and if it's a player 
					
						self.Delay2 = CurTime() + 2
						
						if !self.HeldPlayer then	--if we don't have a dragging player then make the player the dragging player
								
							self.HeldPlayer = ent
							
							self.HeldPlayer.Attached = false
							
							if SERVER then
								
								local debuff = GetConVar("HS_HandcuffsSpeedDebuff"):GetFloat() / 2
								
								self.Owner:SetRunSpeed(self.Owner.BeforeCuffedRun * debuff or 400)
								self.Owner:SetWalkSpeed(self.Owner.BeforeCuffedWalk * debuff or 200)
								self.Owner:SetSlowWalkSpeed(self.Owner.BeforeCuffedSlowWalk * debuff or 100)
								
								ent:SetRunSpeed(ent.BeforeCuffedRun * debuff or 400)
								ent:SetWalkSpeed(ent.BeforeCuffedWalk * debuff or 200)
								ent:SetSlowWalkSpeed(ent.BeforeCuffedSlowWalk * debuff or 100)
								
							end
							
						else
							
							self.HeldPlayer = nil	--remove dragging player
							
							if SERVER then
								
								local debuff = GetConVar("HS_HandcuffsSpeedDebuff"):GetFloat()
								
								self.Owner:SetRunSpeed(self.Owner.BeforeCuffedRun or 400)
								self.Owner:SetWalkSpeed(self.Owner.BeforeCuffedWalk or 200)
								self.Owner:SetSlowWalkSpeed(self.Owner.BeforeCuffedSlowWalk or 100)
								
								ent:SetRunSpeed(ent.BeforeCuffedRun * debuff or 400)
								ent:SetWalkSpeed(ent.BeforeCuffedWalk * debuff or 200)
								ent:SetSlowWalkSpeed(ent.BeforeCuffedSlowWalk * debuff or 100)
								
							end
							
						end
						
					end
					
				end
				
			end
			
			if ent:IsWorld() then
					
				if self.HeldPlayer then
				
					local wPos = tr.HitPos
					
					local dist = (wPos-self.Owner:GetPos()):Length()
					if(dist < 100)then
						
						self.HeldPlayer.Attached = wPos
						
						if SERVER then
							
							self.Owner:SetRunSpeed(self.Owner.BeforeCuffedRun or 400)
							self.Owner:SetWalkSpeed(self.Owner.BeforeCuffedWalk or 200)
							self.Owner:SetSlowWalkSpeed(self.Owner.BeforeCuffedSlowWalk or 100)
							
						end
						
						self.HeldPlayer = nil
						
					end
					
				end
			
			end
			
		end
	
	end
	
	if self.HeldPlayer then
		if not self.HeldPlayer.Attached then
			local vic = self.HeldPlayer
			local pos = self.Owner:GetPos() + self.Owner:GetAngles():Forward() * 35
			local dir = (pos - vic:GetPos())
			
			
			vic:SetVelocity(dir * 1.2)
		end
	end
	
end