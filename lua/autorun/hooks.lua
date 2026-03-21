AddCSLuaFile()

if SERVER then
	
	hook.Add("Think", "Cuffs", function()
		
		local manPickup = GetConVar("sv_vmanip_pickups")
		local noclip = GetConVar("HS_NoclipAllowed")
		
		if not noclip:GetBool() then
		
			for i, v in pairs(cuffedPlayers) do
				
				if IsValid(v) then
					
					if v:GetMoveType() == MOVETYPE_NOCLIP then
						
						v:SetMoveType(MOVETYPE_WALK)
						
					end
					
				end
				
			end
			
		end
		
		hook.Add("CanPlayerSuicide", "SimpleHandCuffsCuffed", function(ply)			
			
			local conv = GetConVar("HS_EscapeAllowed")
			
			if not conv:GetBool() then
				
				if ply.PlyCuffed == true then return false end
				
				if ply:HandCuffed() then return false end
				
			end
			
		end)
		
		hook.Add("PlayerSpawn", "SimpleHandCuffsCuffed", function(ply)
			
			local conv = GetConVar("HS_EscapeAllowed")
			
			if conv:GetBool() then
				
				if ply.PlyCuffed then
					
					ply.PlyCuffed = false
					ply.HandCuffsOwner = nil
					table.Empty(ply.SavedWeapons)
					ply:ResetBones()
					
					net.Start("simplehandcuffs_removemodel")
					net.Send(ply)
					
					if(IsValid(ply.TheRope))then
						ply.TheRope:Remove()
					end
					ply.TheRope = nil
					ply.TheAnchor = nil
					ply.TheAnchor2 = nil
					ply.Attached = nil
					
					if table.HasValue(cuffedPlayers, ply) then
						
						table.RemoveByValue(cuffedPlayers, ply)
						
					end
					
					if !table.HasValue(notCuffedPlayers, ply) then
						
						table.insert(notCuffedPlayers, ply)
						
					end
					
				end
				
			end
			
		end)
		
		hook.Add("PlayerUse", "SimpleHandCuffsCuffed", function(ply, ent)			
			
			local conv = GetConVar("HS_UseButtonAllowed")
			
			if not conv:GetBool() then
			
				if ply.PlyCuffed == true then return false end
				
				if ply:HandCuffed() then return false end
				
			end
			
		end)
		
		hook.Add("PlayerEnteredVehicle", "SimpleHandCuffsCuffed", function(ply, veh)
			
			ply:SetNWBool("SH_InVehicle", true)
			
		end)
		
		hook.Add("PlayerLeaveVehicle", "SimpleHandCuffsCuffed", function(ply, veh)
			
			local str = ply:SteamID() .. "ExitingVehicle_SH"
			
			timer.Create(str, 0.1, 1, function()
			
				if !IsValid(ply) or ply:InVehicle() then
					
					timer.Remove(str)
					
					return
					
				end
				
				if timer.RepsLeft(str) < 1 then
					
					ply:SetNWBool("SH_InVehicle", false)
					
				end
				
			end)
			
		end)
		
		hook.Add("CanPlayerEnterVehicle", "SimpleHandCuffsCuffed", function(ply, veh)			
			
			local conv = GetConVar("HS_VehicleEnteringAllowed")
			
			if not conv:GetBool() then
			
				if ply:HandCuffed() then
					
					local owner = ply.HandCuffsOwner
					local wep = nil
					
					if IsValid(owner) then
						
						wep = owner:GetActiveWeapon()
						
					end					
					
					if ply:GetNWBool("SH_InVehicle", false) then return true end

					if owner == ply then return false end
					
					if IsValid(wep) then
						
						if wep.HeldPlayer then
							
							if wep.HeldPlayer == ply then
								
								return true
								
							end
							
						end
						
					end
					
					return false
					
				end
				
			end
			
		end)
		
		hook.Add("CanExitVehicle", "SimpleHandCuffsCuffed", function(veh, ply)			
			
			local conv = GetConVar("HS_VehicleExitingAllowed")
			
			if not conv:GetBool() then
			
				if ply:HandCuffed() then return false end
				
			end
			
		end)

		hook.Add("CanEditVariable", "SimpleHandCuffsCuffed", function(ent, ply)
			
			if ply.PlyCuffed == true then return false end
			
			if ply:HandCuffed() then return false end
			
		end)

		hook.Add("PlayerCanJoinTeam", "SimpleHandCuffsCuffed", function(ply)
			
			if ply.PlyCuffed == true then return false end
			
			if ply:HandCuffed() then return false end
			
		end)

		hook.Add("PlayerCanPickupItem", "SimpleHandCuffsCuffed", function(ply, item)
			
			if IsValid(manPickup) then
				
				if manPickup:GetBool() then
					
					if ply.PlyCuffed == true then return false end
					
					if item != ply.EntityToPickup and item:GetClass() != "item_suit" then
						return false
					end
					
					ply.EntityToPickup = nil
					
					if ply:HandCuffed() then return false end
					
				else
					
					if ply.PlyCuffed == true then return false end
					
					if ply:HandCuffed() then return false end
					
				end
				
			else
				
				if ply.PlyCuffed == true then return false end
					
				if ply:HandCuffed() then return false end
				
			end
			
		end)

		hook.Add("PlayerCanPickupWeapon", "SimpleHandCuffsCuffed", function(ply, wep)
			
			if wep:GetClass() == "swep_lockpick" then
				
				return !ply:HasWeapon("swep_lockpick")
				
			end
			
			if wep:GetClass() == "swep_key" then
				
				return !ply:HasWeapon("swep_key")
				
			end
			
			if IsValid(manPickup) then
				
				if manPickup:GetBool() then
					
					if IsValid(wep) and IsValid(ply) then
					
						if wep != ply.EntityToPickup and CurTime() > ply.SpawnTimerVManip and wep:GetPos() != ply:GetPos() then
							return false
						end
						
						if ply:HandCuffed() then return false end
						
					end
					
				else
					
					if ply:HandCuffed() then return false end
					
				end
			
			else
				
				if ply:HandCuffed() then return false end
				
			end
			
		end)

		hook.Add("PlayerNoClip", "SimpleHandCuffsCuffed", function(ply)
			
			if GetConVar("sbox_noclip"):GetInt() >= 1 then
			
				if not noclip:GetBool() then
					
					if ply.PlyCuffed == true then return false end
					
					if ply:HandCuffed() then return false end
					
				end
				
			end
			
		end)

		hook.Add("CanDrive", "SimpleHandCuffsCuffed", function(ply)
			
			if ply.PlyCuffed == true then return false end
			
			if ply:HandCuffed() then return false end
			
		end)

		hook.Add("CanProperty", "SimpleHandCuffsCuffed", function(ply)
			
			if ply.PlyCuffed == true then return false end
			
			if ply:HandCuffed() then return false end
			
		end)

		hook.Add("CanTool", "SimpleHandCuffsCuffed", function(ply)
			
			if ply.PlyCuffed == true then return false end
			
			if ply:HandCuffed() then return false end
			
		end)
		
		hook.Add("PlayerSpawnSENT", "SimpleHandCuffsCuffed", function(ply)
			
			if ply.PlyCuffed == true then return false end
			
			if ply:HandCuffed() then return false end
			
		end)
		
		hook.Add("PlayerSpawnSWEP", "SimpleHandCuffsCuffed", function(ply)
			
			if ply.PlyCuffed == true then return false end
			
			if ply:HandCuffed() then return false end
			
		end)
		
		hook.Add("PlayerSpawnEffect", "SimpleHandCuffsCuffed", function(ply)
			
			if ply.PlyCuffed == true then return false end
			
			if ply:HandCuffed() then return false end
			
		end)
		
		hook.Add("PlayerSpawnRagdoll", "SimpleHandCuffsCuffed", function(ply)
			
			if ply.PlyCuffed == true then return false end
			
			if ply:HandCuffed() then return false end
			
		end)
		
		hook.Add("PlayerSpawnObject", "SimpleHandCuffsCuffed", function(ply)
			
			if ply.PlyCuffed == true then return false end
			
			if ply:HandCuffed() then return false end
			
		end)
		
		hook.Add("PlayerSpawnProp", "SimpleHandCuffsCuffed", function(ply)
			
			if ply.PlyCuffed == true then return false end
			
			if ply:HandCuffed() then return false end
			
		end)
		
		hook.Add("PlayerSpawnVehicle", "SimpleHandCuffsCuffed", function(ply)
			
			if ply.PlyCuffed == true then return false end
			
			if ply:HandCuffed() then return false end
			
		end)
		
		hook.Add("PlayerSpawnNPC", "SimpleHandCuffsCuffed", function(ply)
			
			if ply.PlyCuffed == true then return false end
			
			if ply:HandCuffed() then return false end
			
		end)
		
	end)
	
end

if CLIENT then
	
	hook.Add("Think", "Cuffs", function()
		
		hook.Add("SpawnMenuOpen", "SimpleHandCuffsCuffed", function()
			
			local conv = GetConVar("HS_SpawnMenuAllowed")
			
			if not conv:GetBool() then
				
				if LocalPlayer():HandCuffed() then
					
					return false
					
				end
				
			end
			
		end)

		hook.Add("ContextMenuOpen", "SimpleHandCuffsCuffed", function()
			
			local conv = GetConVar("HS_ContextMenuAllowed")
			
			if not conv:GetBool() then
				
				if LocalPlayer():HandCuffed() then
					
					return false
					
				end
				
			end
			
		end)
		
	end)
	
end