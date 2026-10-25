-- TEAM_POLICE = DarkRP.createJob("Police", {
--     color = Color(25, 25, 170, 255),
--     model = {"models/player/ClannyPolice/Male_09.mdl", "models/player/ClannyPolice/Male_08.mdl", "models/player/ClannyPolice/Male_07.mdl", "models/player/ClannyPolice/Male_06.mdl", "models/player/ClannyPolice/Male_05.mdl", "models/player/ClannyPolice/Male_04.mdl", "models/player/ClannyPolice/Male_02.mdl"},
--     description = [[The protector of every citizen that lives in the city.
--         You have the power to arrest criminals and protect innocents.
--         Hit a player with your arrest baton to put them in jail.
--         Bash a player with a stunstick and they may learn to obey the law.
--         The Battering Ram can break down the door of a criminal, with a warrant for their arrest.
--         The Battering Ram can also unfreeze frozen props (if enabled).
--         Type /wanted <name> to alert the public to the presence of a criminal.]],
--     weapons = {"arrest_stick", "unarrest_stick", "arccw_go_glock", "stunstick", "weaponchecker", "ramsays_riotshield4"},
--     command = "police",
--     max = 8,
--     salary = GAMEMODE.Config.normalsalary * 1.45,
--     admin = 0,
--     vote = false,
--     hasLicense = true,
--     ammo = {
--         ["pistol"] = 60,
--     },
--     category = "Civil Protection",
-- })
-- TEAM_POLICESHERIFF = DarkRP.createJob("Police Sheriff", {
--     color = Color(20, 20, 255, 255),
--     model = {"models/player/ClannyPolice/Male_09.mdl",
--     "models/player/ClannyPolice/Male_08.mdl",
--     "models/player/ClannyPolice/Male_07.mdl",
--     "models/player/ClannyPolice/Male_06.mdl",
--     "models/player/ClannyPolice/Male_05.mdl",
--     "models/player/ClannyPolice/Male_04.mdl",
--     "models/player/ClannyPolice/Male_02.mdl",
--     "models/css_seb_swat/css_seb.mdl",
--     },
--     description = [[The Chief is the leader of the Civil Protection unit.
-- Coordinate the police force to enforce law in the city.
-- Hit a player with arrest baton to put them in jail.
-- Bash a player with a stunstick and they may learn to obey the law.
-- The Battering Ram can break down the door of a criminal, with a warrant for their arrest.
-- Type /wanted <name> to alert the public to the presence of a criminal.
-- Type /jailpos to set the Jail Position]],
--     weapons = {"arrest_stick", "unarrest_stick", "arc9_eft_deagle_l6", "stunstick", "weaponchecker", "ramsays_riotshield2"},
--     command = "policesheriff",
--     max = 1,
--     salary = GAMEMODE.Config.normalsalary * 1.67,
--     admin = 0,
--     vote = false,
--     hasLicense = true,
--     chief = true,
--     NeedToChangeFrom = TEAM_POLICE,
--     ammo = {
--         ["pistol"] = 60,
--     },
--     category = "Civil Protection",
-- })

-- TEAM_SWATMEMBER = DarkRP.createJob("SWAT Member", {
--     color = Color(10, 10, 255, 255),
--     model = {
--         "models/css_seb_swat/css_swat.mdl",
--     },
--     description = [[You are a SWAT Officer – a highly trained tactical unit deployed in high-risk situations.  
-- Your role is to protect the city from organized crime, respond to armed threats, and assist in hostage rescues.  
-- Always follow orders, coordinate with your team, and maintain discipline.  
-- You are the front line of elite law enforcement.]],
--     weapons = {"arrest_stick", "unarrest_stick", "arc9_eft_mp443", "arc9_eft_m4a1", "weaponchecker", "ramsays_riotshield3"},
--     command = "swatmember",
--     max = 6,
--     salary = GAMEMODE.Config.normalsalary,
--     admin = 0,
--     vote = false,
--     hasLicense = true,
--     category = "SWAT",
--     customCheck = function(ply) return ply:IsRRankOrHigher("vip") end,
--     CustomCheckFailMsg = "This job is restricted to VIP or higher.",
-- })

-- TEAM_SWATLEADER = DarkRP.createJob("SWAT Leader", {
--     color = Color(0, 0, 255, 255),
--     model = {
--         "models/css_seb_swat/css_swat.mdl",
--     },
--     description = [[You are the SWAT Leader – the commander of the city’s elite tactical unit.  
-- You coordinate operations, give orders, and lead your team during critical missions.  
-- Maintain discipline, enforce law during emergencies, and ensure public safety with precision and authority.  
-- Failure is not an option under your command.]],
--     weapons = {"arrest_stick", "unarrest_stick", "arc9_eft_mp443", "arc9_eft_m4a1", "weaponchecker", "ramsays_riotshield3"},
--     command = "swatleader",
--     max = 1,
--     salary = GAMEMODE.Config.normalsalary,
--     admin = 0,
--     vote = true,
--     hasLicense = true,
--     category = "SWAT",
--     customCheck = function(ply) return ply:IsRRankOrHigher("vip+") end,
--     CustomCheckFailMsg = "This job is restricted to VIP+ or higher.",
-- })
-- =========================================================
-- POLICE DEPARTMENT
-- =========================================================
TEAM_POLICECADET = DarkRP.createJob("Police Cadet", {
    color = Color(45, 65, 120, 255),
    model = {"models/player/ClannyPolice/Male_09.mdl", "models/player/ClannyPolice/Male_08.mdl", "models/player/ClannyPolice/Male_07.mdl", "models/player/ClannyPolice/Male_06.mdl", "models/player/ClannyPolice/Male_05.mdl", "models/player/ClannyPolice/Male_04.mdl", "models/player/ClannyPolice/Male_02.mdl"},
    description = [[A recruit in the police department learning the fundamentals of law enforcement. Follow the orders of senior officers and complete your training.]],
    weapons = {"arrest_stick", "unarrest_stick", "stunstick", "weaponchecker"},
    command = "policecadet",
    max = 4,
    salary = GAMEMODE.Config.normalsalary * 1.1,
    admin = 0,
    vote = false,
    hasLicense = false,
    category = "Civil Protection",
})

TEAM_POLICE = DarkRP.createJob("Police Officer", {
    color = Color(25, 25, 170, 255),
    model = {"models/player/ClannyPolice/Male_09.mdl", "models/player/ClannyPolice/Male_08.mdl", "models/player/ClannyPolice/Male_07.mdl", "models/player/ClannyPolice/Male_06.mdl", "models/player/ClannyPolice/Male_05.mdl", "models/player/ClannyPolice/Male_04.mdl", "models/player/ClannyPolice/Male_02.mdl"},
    description = [[The protector of every citizen that lives in the city.
You have the power to arrest criminals and protect innocents.
Hit a player with your arrest baton to put them in jail.
Bash a player with a stunstick and they may learn to obey the law.
The Battering Ram can break down the door of a criminal with a warrant for their arrest.
Type /wanted <name> to alert the public to the presence of a criminal.]],
    weapons = {"arrest_stick", "unarrest_stick", "arccw_go_glock", "stunstick", "weaponchecker", "ramsays_riotshield4"},
    command = "police",
    max = 8,
    salary = GAMEMODE.Config.normalsalary * 1.45,
    admin = 0,
    vote = false,
    hasLicense = true,
    ammo = {
        ["pistol"] = 60,
    },
    category = "Civil Protection",
    customCheck = function(ply, isMayorPromotion)
        if isMayorPromotion then return true end
        return false
    end,
    CustomCheckFailMsg = "You must be promoted by the mayor.",
})

TEAM_SENIORPOLICE = DarkRP.createJob("Senior Officer", {
    color = Color(25, 45, 155, 255),
    model = {"models/player/ClannyPolice/Male_09.mdl", "models/player/ClannyPolice/Male_08.mdl", "models/player/ClannyPolice/Male_07.mdl", "models/player/ClannyPolice/Male_06.mdl", "models/player/ClannyPolice/Male_05.mdl", "models/player/ClannyPolice/Male_04.mdl", "models/player/ClannyPolice/Male_02.mdl"},
    description = [[An experienced police officer trusted to handle difficult situations and assist junior officers.]],
    weapons = {"arrest_stick", "unarrest_stick", "arccw_go_glock", "stunstick", "weaponchecker", "ramsays_riotshield4"},
    command = "seniorpolice",
    max = 6,
    salary = GAMEMODE.Config.normalsalary * 1.6,
    admin = 0,
    vote = false,
    hasLicense = true,
    ammo = {
        ["pistol"] = 60,
    },
    category = "Civil Protection",
    customCheck = function(ply, isMayorPromotion)
        if isMayorPromotion then return true end
        return false
    end,
    CustomCheckFailMsg = "You must be promoted by the mayor.",
})

TEAM_CORPORAL = DarkRP.createJob("Police Corporal", {
    color = Color(20, 40, 140, 255),
    model = {"models/player/ClannyPolice/Male_09.mdl", "models/player/ClannyPolice/Male_08.mdl", "models/player/ClannyPolice/Male_07.mdl", "models/player/ClannyPolice/Male_06.mdl", "models/player/ClannyPolice/Male_05.mdl", "models/player/ClannyPolice/Male_04.mdl", "models/player/ClannyPolice/Male_02.mdl"},
    description = [[An experienced officer who assists with patrol supervision, mentoring recruits, and maintaining department standards.]],
    weapons = {"arrest_stick", "unarrest_stick", "arccw_go_glock", "stunstick", "weaponchecker", "ramsays_riotshield4"},
    command = "policecorporal",
    max = 4,
    salary = GAMEMODE.Config.normalsalary * 1.75,
    admin = 0,
    vote = false,
    hasLicense = true,
    ammo = {
        ["pistol"] = 60,
    },
    category = "Civil Protection",
    customCheck = function(ply, isMayorPromotion)
        if isMayorPromotion then return true end
        return false
    end,
    CustomCheckFailMsg = "You must be promoted by the mayor.",
})

TEAM_SERGEANT = DarkRP.createJob("Police Sergeant", {
    color = Color(15, 35, 125, 255),
    model = {"models/player/ClannyPolice/Male_09.mdl", "models/player/ClannyPolice/Male_08.mdl", "models/player/ClannyPolice/Male_07.mdl", "models/player/ClannyPolice/Male_06.mdl", "models/player/ClannyPolice/Male_05.mdl", "models/player/ClannyPolice/Male_04.mdl", "models/player/ClannyPolice/Male_02.mdl"},
    description = [[A patrol supervisor responsible for leading officers, coordinating patrols, and ensuring that department procedures are followed.]],
    weapons = {"arrest_stick", "unarrest_stick", "arccw_go_glock", "stunstick", "weaponchecker", "ramsays_riotshield4"},
    command = "policesergeant",
    max = 3,
    salary = GAMEMODE.Config.normalsalary * 1.9,
    admin = 0,
    vote = false,
    hasLicense = true,
    ammo = {
        ["pistol"] = 60,
    },
    category = "Civil Protection",
    customCheck = function(ply, isMayorPromotion)
        if isMayorPromotion then return true end
        return false
    end,
    CustomCheckFailMsg = "You must be promoted by the mayor.",
})

TEAM_LIEUTENANT = DarkRP.createJob("Police Lieutenant", {
    color = Color(10, 30, 115, 255),
    model = {"models/player/ClannyPolice/Male_09.mdl", "models/player/ClannyPolice/Male_08.mdl", "models/player/ClannyPolice/Male_07.mdl", "models/player/ClannyPolice/Male_06.mdl", "models/player/ClannyPolice/Male_05.mdl", "models/player/ClannyPolice/Male_04.mdl", "models/player/ClannyPolice/Male_02.mdl"},
    description = [[A senior supervisor who oversees patrol shifts, manages incidents, and assists command staff in running the department.]],
    weapons = {"arrest_stick", "unarrest_stick", "arccw_go_glock", "stunstick", "weaponchecker", "ramsays_riotshield4"},
    command = "policelieutenant",
    max = 2,
    salary = GAMEMODE.Config.normalsalary * 2.1,
    admin = 0,
    vote = false,
    hasLicense = true,
    ammo = {
        ["pistol"] = 60,
    },
    category = "Civil Protection",
    customCheck = function(ply, isMayorPromotion)
        if isMayorPromotion then return true end
        return false
    end,
    CustomCheckFailMsg = "You must be promoted by the mayor.",
})

TEAM_POLICECAPTAIN = DarkRP.createJob("Police Captain", {
    color = Color(5, 25, 105, 255),
    model = {"models/player/ClannyPolice/Male_09.mdl", "models/player/ClannyPolice/Male_08.mdl", "models/player/ClannyPolice/Male_07.mdl", "models/player/ClannyPolice/Male_06.mdl", "models/player/ClannyPolice/Male_05.mdl", "models/player/ClannyPolice/Male_04.mdl", "models/player/ClannyPolice/Male_02.mdl"},
    description = [[A command officer responsible for overseeing patrol operations, supervising department leadership, and coordinating major incidents.]],
    weapons = {"arrest_stick", "unarrest_stick", "arccw_go_glock", "stunstick", "weaponchecker", "ramsays_riotshield4"},
    command = "policecaptain",
    max = 1,
    salary = GAMEMODE.Config.normalsalary * 2.3,
    admin = 0,
    vote = false,
    hasLicense = true,
    ammo = {
        ["pistol"] = 60,
    },
    category = "Civil Protection",
    customCheck = function(ply, isMayorPromotion)
        if isMayorPromotion then return true end
        return false
    end,
    CustomCheckFailMsg = "You must be promoted by the mayor.",
})

TEAM_DEPUTYCHIEF = DarkRP.createJob("Deputy Chief", {
    color = Color(5, 20, 95, 255),
    model = {"models/player/ClannyPolice/Male_09.mdl", "models/player/ClannyPolice/Male_08.mdl", "models/player/ClannyPolice/Male_07.mdl", "models/player/ClannyPolice/Male_06.mdl", "models/player/ClannyPolice/Male_05.mdl", "models/player/ClannyPolice/Male_04.mdl", "models/player/ClannyPolice/Male_02.mdl"},
    description = [[The second-highest authority in the police department. Assists the Chief of Police and oversees department-wide operations.]],
    weapons = {"arrest_stick", "unarrest_stick", "arccw_go_glock", "stunstick", "weaponchecker", "ramsays_riotshield4"},
    command = "deputychief",
    max = 1,
    salary = GAMEMODE.Config.normalsalary * 2.5,
    admin = 0,
    vote = false,
    hasLicense = true,
    ammo = {
        ["pistol"] = 60,
    },
    category = "Civil Protection",
    customCheck = function(ply, isMayorPromotion)
        if isMayorPromotion then return true end
        return false
    end,
    CustomCheckFailMsg = "You must be promoted by the mayor.",
})

TEAM_CHIEFPOLICE = DarkRP.createJob("Chief of Police", {
    color = Color(0, 15, 80, 255),
    model = {"models/player/ClannyPolice/Male_09.mdl", "models/player/ClannyPolice/Male_08.mdl", "models/player/ClannyPolice/Male_07.mdl", "models/player/ClannyPolice/Male_06.mdl", "models/player/ClannyPolice/Male_05.mdl", "models/player/ClannyPolice/Male_04.mdl", "models/player/ClannyPolice/Male_02.mdl"},
    description = [[The highest authority in the police department. Oversees all law enforcement operations, appoints command staff, and coordinates with SWAT leadership.]],
    weapons = {"arrest_stick", "unarrest_stick", "arccw_go_glock", "stunstick", "weaponchecker", "ramsays_riotshield4"},
    command = "chiefpolice",
    max = 1,
    salary = GAMEMODE.Config.normalsalary * 2.75,
    admin = 0,
    vote = false,
    hasLicense = true,
    ammo = {
        ["pistol"] = 60,
    },
    category = "Civil Protection",
    customCheck = function(ply, isMayorPromotion)
        if isMayorPromotion then return true end
        return false
    end,
    CustomCheckFailMsg = "You must be promoted by the mayor.",
})

-- =========================================================
-- SWAT DIVISION
-- =========================================================
TEAM_SWATTRAINEE = DarkRP.createJob("SWAT Trainee", {
    color = Color(45, 50, 60, 255),
    model = {"models/player/ClannyPolice/Male_09.mdl", "models/player/ClannyPolice/Male_08.mdl", "models/player/ClannyPolice/Male_07.mdl", "models/player/ClannyPolice/Male_06.mdl"},
    description = [[A police officer selected for tactical training. Must follow SWAT command and complete training before becoming an operator.]],
    weapons = {"arrest_stick", "unarrest_stick", "arccw_go_glock", "stunstick", "weaponchecker"},
    command = "swattraining",
    max = 4,
    salary = GAMEMODE.Config.normalsalary * 1.65,
    admin = 0,
    vote = false,
    hasLicense = true,
    ammo = {
        ["pistol"] = 60,
    },
    category = "SWAT",
})

TEAM_SWAT = DarkRP.createJob("SWAT Operator", {
    color = Color(35, 40, 50, 255),
    model = {"models/player/ClannyPolice/Male_09.mdl", "models/player/ClannyPolice/Male_08.mdl", "models/player/ClannyPolice/Male_07.mdl", "models/player/ClannyPolice/Male_06.mdl"},
    description = [[An elite tactical officer trained for high-risk arrests, hostage rescue, armed threats, and coordinated tactical operations.]],
    weapons = {"arrest_stick", "unarrest_stick", "arccw_go_glock", "stunstick", "weaponchecker", "ramsays_riotshield4"},
    command = "swat",
    max = 6,
    salary = GAMEMODE.Config.normalsalary * 2,
    admin = 0,
    vote = false,
    hasLicense = true,
    ammo = {
        ["pistol"] = 60,
    },
    category = "SWAT",
    customCheck = function(ply, isMayorPromotion)
        if isMayorPromotion then return true end
        return false
    end,
    CustomCheckFailMsg = "You must be promoted by the mayor.",
})

TEAM_SWATSENIOR = DarkRP.createJob("Senior SWAT Operator", {
    color = Color(30, 35, 45, 255),
    model = {"models/player/ClannyPolice/Male_09.mdl", "models/player/ClannyPolice/Male_08.mdl", "models/player/ClannyPolice/Male_07.mdl", "models/player/ClannyPolice/Male_06.mdl"},
    description = [[An experienced tactical operator who mentors team members and assists SWAT leadership during deployments.]],
    weapons = {"arrest_stick", "unarrest_stick", "arccw_go_glock", "stunstick", "weaponchecker", "ramsays_riotshield4"},
    command = "swatsenior",
    max = 3,
    salary = GAMEMODE.Config.normalsalary * 2.15,
    admin = 0,
    vote = false,
    hasLicense = true,
    ammo = {
        ["pistol"] = 60,
    },
    category = "SWAT",
    customCheck = function(ply, isMayorPromotion)
        if isMayorPromotion then return true end
        return false
    end,
    CustomCheckFailMsg = "You must be promoted by the mayor.",
})

TEAM_SWATSERGEANT = DarkRP.createJob("SWAT Sergeant", {
    color = Color(25, 30, 40, 255),
    model = {"models/player/ClannyPolice/Male_09.mdl", "models/player/ClannyPolice/Male_08.mdl", "models/player/ClannyPolice/Male_07.mdl", "models/player/ClannyPolice/Male_06.mdl"},
    description = [[A tactical squad leader responsible for coordinating operators, maintaining discipline, and leading high-risk deployments.]],
    weapons = {"arrest_stick", "unarrest_stick", "arccw_go_glock", "stunstick", "weaponchecker", "ramsays_riotshield4"},
    command = "swatsergeant",
    max = 2,
    salary = GAMEMODE.Config.normalsalary * 2.3,
    admin = 0,
    vote = false,
    hasLicense = true,
    ammo = {
        ["pistol"] = 60,
    },
    category = "SWAT",
    customCheck = function(ply, isMayorPromotion)
        if isMayorPromotion then return true end
        return false
    end,
    CustomCheckFailMsg = "You must be promoted by the mayor.",
})

TEAM_SWATLIEUTENANT = DarkRP.createJob("SWAT Lieutenant", {
    color = Color(20, 25, 35, 255),
    model = {"models/player/ClannyPolice/Male_09.mdl", "models/player/ClannyPolice/Male_08.mdl", "models/player/ClannyPolice/Male_07.mdl", "models/player/ClannyPolice/Male_06.mdl"},
    description = [[A senior tactical officer who coordinates deployments, supervises squad leaders, and ensures tactical operations follow department policy.]],
    weapons = {"arrest_stick", "unarrest_stick", "arccw_go_glock", "stunstick", "weaponchecker", "ramsays_riotshield4"},
    command = "swatlieutenant",
    max = 1,
    salary = GAMEMODE.Config.normalsalary * 2.45,
    admin = 0,
    vote = false,
    hasLicense = true,
    ammo = {
        ["pistol"] = 60,
    },
    category = "SWAT",
    customCheck = function(ply, isMayorPromotion)
        if isMayorPromotion then return true end
        return false
    end,
    CustomCheckFailMsg = "You must be promoted by the mayor.",
})

TEAM_SWATCAPTAIN = DarkRP.createJob("SWAT Captain", {
    color = Color(15, 20, 30, 255),
    model = {"models/player/ClannyPolice/Male_09.mdl", "models/player/ClannyPolice/Male_08.mdl", "models/player/ClannyPolice/Male_07.mdl", "models/player/ClannyPolice/Male_06.mdl"},
    description = [[Oversees SWAT training, readiness, personnel, and tactical operations under the direction of the SWAT Commander.]],
    weapons = {"arrest_stick", "unarrest_stick", "arccw_go_glock", "stunstick", "weaponchecker", "ramsays_riotshield4"},
    command = "swatcaptain",
    max = 1,
    salary = GAMEMODE.Config.normalsalary * 2.6,
    admin = 0,
    vote = false,
    hasLicense = true,
    ammo = {
        ["pistol"] = 60,
    },
    category = "SWAT",
    customCheck = function(ply, isMayorPromotion)
        if isMayorPromotion then return true end
        return false
    end,
    CustomCheckFailMsg = "You must be promoted by the mayor.",
})

TEAM_SWATCOMMANDER = DarkRP.createJob("SWAT Commander", {
    color = Color(10, 15, 25, 255),
    model = {"models/player/ClannyPolice/Male_09.mdl", "models/player/ClannyPolice/Male_08.mdl", "models/player/ClannyPolice/Male_07.mdl", "models/player/ClannyPolice/Male_06.mdl"},
    description = [[The head of the SWAT division. Responsible for tactical leadership, team readiness, and coordinating major operations with the Chief of Police.]],
    weapons = {"arrest_stick", "unarrest_stick", "arccw_go_glock", "stunstick", "weaponchecker", "ramsays_riotshield4"},
    command = "swatcommander",
    max = 1,
    salary = GAMEMODE.Config.normalsalary * 2.8,
    admin = 0,
    vote = false,
    hasLicense = true,
    ammo = {
        ["pistol"] = 60,
    },
    category = "SWAT",
    customCheck = function(ply, isMayorPromotion)
        if isMayorPromotion then return true end
        return false
    end,
    CustomCheckFailMsg = "You must be promoted by the mayor.",
})


CH_Mayor.Config.PromotableTeams = CH_Mayor.Config.PromotableTeams or {}

CH_Mayor.Config.PromotableTeams["Police"] = {}
CH_Mayor.Config.PromotableTeams["SWAT"] = {}

local promotableJobs = {
    {
        TEAM_POLICECADET,
        TEAM_POLICE,
        TEAM_SENIORPOLICE,
        TEAM_CORPORAL,
        TEAM_SERGEANT,
        TEAM_LIEUTENANT,
        TEAM_POLICECAPTAIN,
        TEAM_DEPUTYCHIEF,
        TEAM_CHIEFPOLICE,
    },
    {
        TEAM_SWATTRAINEE,
        TEAM_SWAT,
        TEAM_SWATSENIOR,
        TEAM_SWATSERGEANT,
        TEAM_SWATLIEUTENANT,
        TEAM_SWATCAPTAIN,
        TEAM_SWATCOMMANDER,
    },
}

CH_Mayor.Config.PromotableTeams = CH_Mayor.Config.PromotableTeams or {}

for _, teams in ipairs(promotableJobs) do
    for i = 1, #teams - 1 do
        local currentJob = RPExtraTeams[teams[i]]
        local nextJob = RPExtraTeams[teams[i + 1]]

        if currentJob and nextJob then
            CH_Mayor.Config.PromotableTeams[currentJob.name] = {
                nextJob.name,
            }
        end
    end
end

local newCivilProtection = {
    [TEAM_POLICECADET] = true,
    [TEAM_POLICE] = true,
    [TEAM_SENIORPOLICE] = true,
    [TEAM_CORPORAL] = true,
    [TEAM_SERGEANT] = true,
    [TEAM_LIEUTENANT] = true,
    [TEAM_POLICECAPTAIN] = true,
    [TEAM_DEPUTYCHIEF] = true,
    [TEAM_CHIEFPOLICE] = true,

    [TEAM_SWATTRAINEE] = true,
    [TEAM_SWAT] = true,
    [TEAM_SWATSENIOR] = true,
    [TEAM_SWATSERGEANT] = true,
    [TEAM_SWATLIEUTENANT] = true,
    [TEAM_SWATCAPTAIN] = true,
    [TEAM_SWATCOMMANDER] = true,
}

for teamID in pairs(newCivilProtection) do
    local job = RPExtraTeams[teamID]

    if job then
        CH_Mayor.Config.GovernmentTeams[job.name] = true
    end
end

for teamID in pairs(newCivilProtection) do
    local job = RPExtraTeams[teamID]

    if job then
        CH_Mayor.Config.PoliceTeams[job.name] = true
    end
end

GAMEMODE.CivilProtection = GAMEMODE.CivilProtection or {}

table.Merge(GAMEMODE.CivilProtection, newCivilProtection)


local newPoliceDoorAccess = {
    TEAM_POLICECADET,
    TEAM_POLICE,
    TEAM_SENIORPOLICE,
    TEAM_CORPORAL,
    TEAM_SERGEANT,
    TEAM_LIEUTENANT,
    TEAM_POLICECAPTAIN,
    TEAM_DEPUTYCHIEF,
    TEAM_CHIEFPOLICE,

    TEAM_SWATTRAINEE,
    TEAM_SWAT,
    TEAM_SWATSENIOR,
    TEAM_SWATSERGEANT,
    TEAM_SWATLIEUTENANT,
    TEAM_SWATCAPTAIN,
    TEAM_SWATCOMMANDER,
}

local function addPoliceToDoorGroup(doorGroup)
    for _, teamID in ipairs(newPoliceDoorAccess) do
        if teamID then
            table.insert(doorGroup, teamID)
        end
    end
end
local doorGroupString = "Cops and Mayor only"
RPExtraTeamDoors[doorGroupString] = RPExtraTeamDoors[doorGroupString] or {}
addPoliceToDoorGroup(RPExtraTeamDoors[doorGroupString])
RPExtraTeamDoors["Bank Front"] = RPExtraTeamDoors["Bank Front"] or {}
addPoliceToDoorGroup(RPExtraTeamDoors["Bank Front"])

RAdmin.JobModifiers = RAdmin.JobModifiers or {}

local jobModifiers = {
    [TEAM_POLICECADET] = { hp = 100, armor = 0 },
    [TEAM_POLICE] = { hp = 125, armor = 25 },
    [TEAM_SENIORPOLICE] = { hp = 125, armor = 25 },
    [TEAM_CORPORAL] = { hp = 135, armor = 25 },
    [TEAM_SERGEANT] = { hp = 140, armor = 35 },
    [TEAM_LIEUTENANT] = { hp = 150, armor = 40 },
    [TEAM_POLICECAPTAIN] = { hp = 150, armor = 50 },
    [TEAM_DEPUTYCHIEF] = { hp = 160, armor = 50 },
    [TEAM_CHIEFPOLICE] = { hp = 175, armor = 50 },

    [TEAM_SWATTRAINEE] = { hp = 125, armor = 50 },
    [TEAM_SWAT] = { hp = 150, armor = 75 },
    [TEAM_SWATSENIOR] = { hp = 160, armor = 75 },
    [TEAM_SWATSERGEANT] = { hp = 170, armor = 80 },
    [TEAM_SWATLIEUTENANT] = { hp = 175, armor = 85 },
    [TEAM_SWATCAPTAIN] = { hp = 185, armor = 90 },
    [TEAM_SWATCOMMANDER] = { hp = 200, armor = 100 },
}

timer.Simple(2, function()
    for teamID, modifiers in pairs(jobModifiers) do
        if teamID then
            RAdmin.JobModifiers[teamID] = {
                hp = math.min(modifiers.hp, MAXHP), -- 590
                armor = math.min(modifiers.armor, MAXARMOR),
            }
        end
    end
end)

timer.Simple(5, function()
    for teamID, _ in pairs(newCivilProtection) do
        RATM.BankPaychecks[teamID] = true
    end
end)
