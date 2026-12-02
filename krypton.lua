--[[
    ZENO SCRIPTS - Loader UI (LocalScript unique)  |  v1.9.12
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local MarketplaceService = game:GetService("MarketplaceService")

-- Correction spécifique pour Delta et les autres executors mobiles
local globalRequest = (syn and syn.request) or (http and http.request) or http_request or request or (fluxus and fluxus.request) or (Krnl and Krnl.request)

---------------------------------------------------------------------
-- CONFIG & THÈME
---------------------------------------------------------------------
local Config = {
	Name = "Zeno Scripts",
	Subtitle = "LAUNCHER",
	DefaultLanguage = "FR",
	DiscordLink = "https://discord.gg/QrwXuueSA5",
	DiscordCode = "QrwXuueSA5",
	LogoFile = "",
	LogoImage = "", -- logo intégré au script (EMBED_LOGO) : visible chez tous les utilisateurs
	DiscordFile = "",
	DiscordImage = "rbxassetid://97917682300499",
	ApiBaseUrl = "https://krypton-dm2t.onrender.com",
	
	LoginPath = "/api/login",
	RegisterPath = "/api/register",
	KeyFile = "krypton_license.json",
	LockFile = "krypton_lock.json",
	LangFile = "krypton_lang.txt",
	ProfilesFile = "krypton_profiles.json",
	SupportedPlaceIds = { 136801880565837, 84448037861644 },
}

-- REGISTRE DES JEUX : chaque jeu a ses propres options (features).
-- placeIds = ids de place Roblox (seule méthode de détection utilisée, pas le nom).
-- Pour ajouter un jeu : copie une ligne, mets son placeId et active seulement les options voulues.
Config.Games = {
	{ id = "urban",    name = "Urban Reload", placeIds = { 84448037861644 }, features = { silentAim = true } },
	{ id = "onestate", name = "One State",    placeIds = {}, features = { silentAim = false } },
	{ id = "flick",    name = "Flick",        placeIds = { 136801880565837 }, features = { silentAim = false, speedHack = true, autoJump = true } },
}
Config.UniversalGame = { id = "universal", name = "Universal", features = { silentAim = false } }

Config.IconIds = {
	k        = "", -- logo intégré au script (EMBED_LOGO)
	download = "rbxassetid://123099252219238",
	floppy   = "rbxassetid://83815450178573",
	pencil   = "rbxassetid://84062608610467",
	trash    = "rbxassetid://128674912761074",
	plus     = "rbxassetid://138132673185001",
	eraser   = "rbxassetid://117780735922990",
	gear     = "rbxassetid://81417214435640",
	check    = "rbxassetid://90741230356770",
	eye      = "rbxassetid://81879587238152",
	aim      = "rbxassetid://110057900023466",
	user     = "rbxassetid://91105472901584",
	farm     = "rbxassetid://84884411096383",
	palette  = "rbxassetid://70560299120006",
	bucket   = "rbxassetid://116304022161859", -- pot de peinture (icône couleur du Filter)

}

local C = {
	bg = Color3.fromRGB(20, 12, 42),
	panel = Color3.fromRGB(27, 18, 56),
	field = Color3.fromRGB(34, 24, 68),
	stroke = Color3.fromRGB(52, 38, 103),
	text = Color3.fromRGB(255, 255, 255),
	muted = Color3.fromRGB(133, 128, 173),
	err = Color3.fromRGB(255, 95, 95),
	good = Color3.fromRGB(110, 231, 140),
	discord = Color3.fromRGB(88, 101, 242),
}

local Lang = {
	EN = {
		welcome = "Welcome back", sub = "Enter your details to continue.",
		subSignup = "Create your account.",
		userPh = "Username", passPh = "Password",
		remember = "Remember me",
		signin = "Sign in", signup = "Sign up", verifying = "Verifying...", granted = "Access granted",
		emptyUser = "Please enter your username.", emptyPass = "Please enter your password.",
		shortPass = "Password must be at least 4 characters.",
		badCreds = "Invalid username or password.", userTaken = "This username is already taken.",
		noAccount = "No account found with this username.",
		expired = "Account expired.",
		hwid = "This account is linked to another device.",
		device_limit = "An account already exists on this device or network.",
		no_hwid = "Device ID not detected.",
		rate = "Too many requests. Please slow down.",
		locked = "Too many attempts. Try again in",
		copied = "Link copied to clipboard.",
		dashLoading = "Loading...", dashReady = "Ready", dashWelcome = "Welcome, %s",
		gameSupported = "Game supported", gameUnsupported = "Game not supported",
		unsupportedNotif = "Game not supported. Launching the universal version.",
		universal = "Universal",
		license = "STATUS", expires = "EXPIRES", lifetime = "Lifetime",
		expiresAt = "Expires at: ", expiresOn = "Expires on: ",
		language = "Language", chooseLang = "Choose the menu language",
		stepLicense = "Checking account", stepGame = "Loading game", stepMenu = "Preparing menu",
		previewTitle = "ESP Preview", playersLbl = "Players",
		lblUser = "USER",  lblDEVICE = "DEVICE",
		optDistance = "Draw Distance", snapTop = "Top", snapBottom = "Bottom",
		resetHwid = "Reset HWID", resetDesc = "Unlink this account from your current device.",
		resetBtn = "Reset", resetConfirm = "Confirm?", resetting = "Resetting...", resetOk = "Done ✓", resetFail = "Failed",
		optEnable = "Enable ESP", optBoxes = "Draw Boxes", optSnaplines = "Draw Snaplines",
		optSkeleton = "Draw Skeleton", optNames = "Draw Names", optHealth = "Draw Health",
		optArmor = "Draw Armor", optWeapon = "Draw Enemy Weapon", optCount = "Show Player Count",
		comingSoonTitle = "Coming soon",
		adminAlertTitle = "Security System - Anti-Admin",
		adminAlertDesc = "Administrator presence detected — Automated safety protocol initiating in %ds...",
		adminAlertDescDone = "Security protocol engaged: All modules deactivated to protect session integrity.",
		adminAlertOptDesc = "Emergency Override: Force-disable active cheats for enhanced security",
		espMaxDist = "ESP Max Distance",
		secSystemCat = "SECURITY SYSTEM",
		advancedEspCat = "ADVANCED ESP",
		catVisuals = "Visuals", catAssist = "Assistance", catPlayer = "Player", catFarm = "Farm", catMisc = "Misc", catCustom = "Customize",
		subGeneral = "General", subAdvanced = "Advanced", subFilter = "Filter",
		subMenu = "Menu", subLogo = "Logo",
		subSettings = "Settings", subProfils = "Profiles", subTranslation = "Translation",
		settingsTitle = "Settings",
		subSkin = "Skin Changer", skSkinChanger = "Skin Changer", skType = "Type", skSearch = "Search a skin...",
		skDefault = "Default", skRemoved = "Removed", skBlocked = "Disabled (security)",
		skLoading = "Loading...", skEmpty = "No skin found", skNew = "NEW",
		profilesCount = "Saved Profiles (%d/10)",
		newProfileName = "New Profile",
		toastCreated = "CREATED", toastSaved = "SAVED", toastLoaded = "LOADED", toastRenamed = "RENAMED", toastDeleted = "DELETED", toastReset = "RESET",
		noRequest = "Executor HTTP request not supported.",
		errServer = "Server communication error.",
		getKeyBtn = "Join the Discord",
		miscStreamer = "Streamer Mode", miscStreamerDesc = "Hides everything. Show it again: tap 3 times in the top-left corner.",
		miscDisable = "Disable Cheat", miscDisableDesc = "Turns off every option of the script.",
		disableNotif = "Disable notifications", disableNotifDesc = "Hides all pop-up notifications.",
		-- Filter
		filterDraw = "Draw", filterHide = "Hide", filterOk = "OK",
		fcMates = "Mates", fcCrew = "Crew", fcFriends = "Friends", fcAdmin = "Admin",
		-- Personnalisation & Thèmes
		customPaletteTitle = "Custom Color Palette",
		customPaletteDesc = "Pick an exact RGB color for your hub",

		-- Palette / Rainbow / Logo
		applyChanges = "Apply Changes",
		toastApplied = "APPLIED",
		rainbowEsp = "Rainbow ESP",
		rainbowMenu = "Rainbow Menu",
		changeLogo = "Change Logo",
		changeLogoDesc = "Choose a premium logo style",
		logoOriginal = "Original",
		logoGold = "Pure Gold",
		logoSilver = "Pure Silver",
		logoRuby = "Ruby Red",
		logoSapphire = "Sapphire Blue",
		logoEmerald = "Emerald Green",
		logoAmethyst = "Amethyst Purple",
		logoNeon = "Neon Pink",
		logoIce = "Ice Cyan",
		aimEnable = "Enable Aimbot", aimMode = "Aim mode", aimTarget = "Target part", aimSmooth = "Smoothness",
		aimSubMain = "Aimbot", aimSubFilter = "Filter", aimSubTrigger = "TriggerBot",
		aimTeamCheck = "Team check", aimFriendCheck = "Ignore friends", aimAliveCheck = "Alive check", aimMaxDist = "Max distance",
		aimSecTrigger = "TRIGGERBOT", trigEnable = "Enable", trigEnableDesc = "Shoots automatically when a target is under the crosshair",
		trigFov = "Trigger radius", trigDelay = "Reaction delay", trigCooldown = "Fire cooldown",
		aimModeLock = "Aimlock", aimModeSilent = "Silent Aim",
		aimHead = "Head", aimBody = "Body", aimRoot = "Root",
		aimFovShow = "FOV circle", aimIndicator = "Indicator", aimFov = "FOV size", aimVisCheck = "Visibility check",
		aimEnableDesc = "Locks onto the closest target to your crosshair", aimSecAim = "AIM", aimSecFov = "FOV & DISPLAY", aimSecFilter = "TARGET FILTERS",
		plSecCamera = "CAMERA", plSecLight = "LIGHTING", plFovToggle = "Custom FOV", plFovToggleDesc = "Overrides your camera field of view",
		plFovSlider = "FOV", plFullBright = "Full Bright", plFullBrightDesc = "Removes darkness and fog, lighter on performance",
		plSecMove = "MOVEMENT", plWalk = "WalkSpeed", plWalkDesc = "Overrides your walking speed", plWalkSlider = "Walk speed",
		plFly = "Fly", plFlyDesc = "Joystick/WASD to move, Space = up, Ctrl = down", plFlySlider = "Fly speed",
		plSpeedHack = "Speed Hack",
		plAutoJump = "Auto-Jump",
		plSecCrosshair = "CROSSHAIR", plCrosshair = "Center Crosshair", plCrosshairRemove = "Remove the crosshair",
		chLength = "Length", chThick = "Thickness",
		
		
	},
	FR = {
		welcome = "Bon retour", sub = "Entre tes informations pour continuer.",
		subSignup = "Crée ton compte.",
		userPh = "Nom d'utilisateur", passPh = "Mot de passe",
		remember = "Se souvenir de moi",
		signin = "Connexion", signup = "Inscription", verifying = "Vérification...", granted = "Accès autorisé",
		emptyUser = "Entre ton nom d'utilisateur.", emptyPass = "Entre ton mot de passe.",
		shortPass = "Le mot de passe doit faire au moins 4 caractères.",
		badCreds = "Nom d'utilisateur ou mot de passe incorrect.", userTaken = "Ce nom d'utilisateur est déjà pris.",
		noAccount = "Aucun compte avec ce nom d'utilisateur.",
		expired = "Compte expiré.",
		hwid = "Ce compte est lié à un autre appareil.",
		device_limit = "Un compte existe déjà sur cet appareil ou ce réseau.",
		no_hwid = "Identifiant d'appareil non détecté.",
		rate = "Trop de requêtes. Veuillez patienter.",
		locked = "Trop de tentatives. Réessaie dans",
		copied = "Lien copié dans le presse-papiers.",
		dashLoading = "Chargement...", dashReady = "Prêt", dashWelcome = "Bienvenue, %s",
		gameSupported = "Jeu supporté", gameUnsupported = "Jeu non supporté",
		unsupportedNotif = "Jeu non supporté. Lancement de la version universelle.",
		universal = "Universal",
		license = "STATUT", expires = "EXPIRE", lifetime = "À vie",
		expiresAt = "Expire dans : ", expiresOn = "Expire le : ",
		language = "Langue", chooseLang = "Choisis la langue du menu",
		stepLicense = "Vérification du compte", stepGame = "Chargement du jeu", stepMenu = "Préparation du menu",
		previewTitle = "Aperçu ESP", playersLbl = "Joueurs",
		lblUser = "UTILISATEUR",  lblDEVICE = "APPAREIL",
		optDistance = "Afficher la distance", snapTop = "Haut", snapBottom = "Bas",
		resetHwid = "Réinitialiser le HWID", resetDesc = "Délie ce compte de ton appareil actuel.",
		resetBtn = "Réinitialiser", resetConfirm = "Confirmer ?", resetting = "En cours...", resetOk = "Fait ✓", resetFail = "Échec",
		optEnable = "Activer l'ESP", optBoxes = "Afficher les boîtes", optSnaplines = "Afficher les lignes",
		optSkeleton = "Afficher le squelette", optNames = "Afficher les noms", optHealth = "Afficher la vie",
		optArmor = "Afficher l'armure", optWeapon = "Afficher l'arme ennemie", optCount = "Afficher le nombre de joueurs",
		comingSoonTitle = "Bientôt disponible",
		adminAlertTitle = "Système de sécurité - Anti-Admin",
		adminAlertDesc = "Présence d'un administrateur — Protocole de sécurité automatique dans %ds...",
		adminAlertDescDone = "Sécurité activée : Tous les modules ont été désactivés pour protéger la session.",
		adminAlertOptDesc = "Désactivation d'urgence : Neutraliser les scripts actifs pour une sécurité accrue",
		espMaxDist = "Distance maximale ESP",
		secSystemCat = "SYSTÈME DE SÉCURITÉ",
		advancedEspCat = "ADVANCED ESP",
		catVisuals = "Visuels", catAssist = "Assistance", catPlayer = "Joueur", catFarm = "Farm", catMisc = "Misc", catCustom = "Personnaliser",
		subGeneral = "Général", subAdvanced = "Avancé", subFilter = "Filter",
		subMenu = "Menu", subLogo = "Logo",
		subSettings = "Paramètres", subProfils = "Profils", subTranslation = "Traduction",
		settingsTitle = "Paramètres",
		subSkin = "Skin Changer", skSkinChanger = "Skin Changer", skType = "Type", skSearch = "Rechercher un skin...",
		skDefault = "Défaut", skRemoved = "Retiré", skBlocked = "Désactivé (sécurité)",
		skLoading = "Chargement...", skEmpty = "Aucun skin trouvé", skNew = "NOUVEAU",
		profilesCount = "Profils sauvegardés (%d/10)",
		newProfileName = "Nouveau Profil",
		toastCreated = "CRÉÉ", toastSaved = "SAUVEGARDÉ", toastLoaded = "CHARGÉ", toastRenamed = "RENOMMÉ", toastDeleted = "SUPPRIMÉ", toastReset = "RÉINITIALISÉ",
		noRequest = "Requête HTTP non supportée par l'executor.",
		errServer = "Erreur de communication avec le serveur.",
		getKeyBtn = "Rejoindre le Discord",
		miscStreamer = "Mode Streamer", miscStreamerDesc = "Cache tout. Réafficher : 3 appuis dans le coin haut-gauche.",
		miscDisable = "Désactiver le cheat", miscDisableDesc = "Désactive toutes les options du script.",
		disableNotif = "Désactiver les notifications", disableNotifDesc = "Masque toutes les notifications.",
		-- Filter
		filterDraw = "Draw", filterHide = "Hide", filterOk = "OK",
		fcMates = "Mates", fcCrew = "Crew", fcFriends = "Friends", fcAdmin = "Admin",
		-- Personnalisation & Thèmes
		customPaletteTitle = "Palette de couleurs personnalisée",
		customPaletteDesc = "Choisis une couleur RGB précise pour ton hub",

		-- Palette / Rainbow / Logo
		applyChanges = "Appliquer le changement",
		toastApplied = "APPLIQUÉ",
		rainbowEsp = "Rainbow ESP",
		rainbowMenu = "Rainbow Menu",
		changeLogo = "Modifier le logo",
		changeLogoDesc = "Choisis un style de logo premium",
		logoOriginal = "Original",
		logoGold = "Or Pur",
		logoSilver = "Argent Pur",
		logoRuby = "Rouge Rubis",
		logoSapphire = "Bleu Saphir",
		logoEmerald = "Vert Émeraude",
		logoAmethyst = "Violet Améthyste",
		logoNeon = "Rose Néon",
		logoIce = "Cyan Glacé",
		aimEnable = "Activer l'Aimbot", aimMode = "Mode de visée", aimTarget = "Cible visée", aimSmooth = "Fluidité",
		aimSubMain = "Aimbot", aimSubFilter = "Filtre", aimSubTrigger = "TriggerBot",
		aimTeamCheck = "Vérification d'équipe", aimFriendCheck = "Ignorer les amis", aimAliveCheck = "Joueur en vie", aimMaxDist = "Distance maximale",
		aimSecTrigger = "TRIGGERBOT", trigEnable = "Activer", trigEnableDesc = "Tire automatiquement quand une cible passe sous le viseur",
		trigFov = "Rayon de déclenchement", trigDelay = "Délai de réaction", trigCooldown = "Cadence de tir",
		aimModeLock = "Aimlock", aimModeSilent = "Silent Aim",
		aimHead = "Tête", aimBody = "Corps", aimRoot = "Centre",
		aimFovShow = "Cercle FOV", aimIndicator = "Indicateur", aimFov = "Taille du FOV", aimVisCheck = "Vérification de visibilité",
		aimEnableDesc = "Verrouille la cible la plus proche de ton viseur", aimSecAim = "VISÉE", aimSecFov = "FOV & AFFICHAGE", aimSecFilter = "FILTRES DE CIBLE",
		plSecCamera = "CAMÉRA", plSecLight = "LUMIÈRE", plFovToggle = "FOV personnalisé", plFovToggleDesc = "Remplace le champ de vision de ta caméra",
		plFovSlider = "FOV", plFullBright = "Full Bright", plFullBrightDesc = "Supprime l'obscurité et le brouillard, plus léger pour le jeu",
		plSecMove = "DÉPLACEMENT", plWalk = "WalkSpeed", plWalkDesc = "Remplace ta vitesse de marche", plWalkSlider = "Vitesse de marche",
		plFly = "Fly", plFlyDesc = "Joystick/ZQSD pour bouger, Espace = monter, Ctrl = descendre", plFlySlider = "Vitesse de vol",
		plSpeedHack = "Speed Hack",
		plAutoJump = "Auto-Jump",
		plSecCrosshair = "VISEUR", plCrosshair = "Viseur central", plCrosshairRemove = "Retirer le crosshair",
		chLength = "Longueur", chThick = "Épaisseur",
		
		
	},
}
local currentLang = Config.DefaultLanguage
local function saveLang()
	if writefile then pcall(writefile, Config.LangFile, currentLang) end
end
do
	local ok, v = pcall(function()
		if isfile and isfile(Config.LangFile) and readfile then return readfile(Config.LangFile) end
	end)
	if ok and (v == "FR" or v == "EN") then currentLang = v end
end
local function S(key) return Lang[currentLang][key] or Lang.EN[key] or key end

local Settings = {
	Visuals = {
		enable = false, boxes = false, snaplines = false, skeleton = false,
		names = false, distance = false, health = false, armor = false, weapon = false, count = false,
		snapPos = "Bottom",
		adminAlert = false,
		maxDistance = 1000,
	},
	-- Filter : catégories de joueurs (Dessiner = couleur personnalisée, Cacher = masquer de l'ESP)
	Filter = { draw = {}, hide = {}, colors = {} },
	Misc = { streamer = false, disableCheat = false, disableNotif = false },
	Aim = {
		enable = false, mode = 1, target = 2, smooth = 0.30,
		fovShow = false, indicator = false, fovRadius = 120, visCheck = false,
		teamCheck = false, friendCheck = false, aliveCheck = false, maxDist = 500,
		-- TriggerBot : tire automatiquement quand une cible valide passe sous le viseur
		trigEnable = false, trigFov = 30, trigDelay = 0, trigCooldown = 150,
	},
}

local FILTER_KEYS = { "mates", "crew", "friends", "admin" }
local FILTER_LANG = {
	mates = "fcMates", crew = "fcCrew", friends = "fcFriends", admin = "fcAdmin",
}
local FILTER_DEFAULT_COLORS = {
	mates = Color3.fromRGB(60, 110, 255), crew = Color3.fromRGB(255, 200, 40),
	friends = Color3.fromRGB(110, 231, 140), admin = Color3.fromRGB(170, 80, 255),
}
for _, k in ipairs(FILTER_KEYS) do
	Settings.Filter.draw[k] = false
	Settings.Filter.hide[k] = false
	Settings.Filter.colors[k] = FILTER_DEFAULT_COLORS[k]
end

local FILTER_ADMINS = { "Cmoirobloxien1jk" }
local GroupService = game:GetService("GroupService")
local friendCache, crewCache, relPending = {}, {}, {}
local myGroups = nil

local function groupSet(userId)
	local set = {}
	local ok, groups = pcall(function() return GroupService:GetGroupsAsync(userId) end)
	if ok and type(groups) == "table" then
		for _, g in ipairs(groups) do set[g.Id] = true end
	end
	return set
end

-- Amis (IsFriendsWith) et Crew (groupe Roblox en commun) : résolus en arrière-plan puis mis en cache
local function fetchRelations(plr)
	local uid = plr.UserId
	if relPending[uid] then return end
	relPending[uid] = true
	task.spawn(function()
		local lp = Players.LocalPlayer
		local okF, isF = pcall(function() return lp:IsFriendsWith(uid) end)
		friendCache[uid] = (okF and isF == true)
		if not myGroups then myGroups = groupSet(lp.UserId) end
		local theirs = groupSet(uid)
		local shared = false
		for id in pairs(theirs) do
			if myGroups[id] then shared = true break end
		end
		crewCache[uid] = shared
	end)
end

-- Ordre de priorité : Admin > Friends > Mates (même équipe) > Crew
local function classifyPlayer(plr)
	for _, n in ipairs(FILTER_ADMINS) do
		if plr.Name == n or plr.DisplayName == n then return "admin" end
	end
	local lp = Players.LocalPlayer
	if friendCache[plr.UserId] == nil then fetchRelations(plr) end
	if friendCache[plr.UserId] then return "friends" end
	if plr.Team and lp and lp.Team and plr.Team == lp.Team then return "mates" end
	if crewCache[plr.UserId] then return "crew" end
	return nil
end

pcall(function() if getgenv then getgenv().KryptonSettings = Settings end end)

local Authed = false
local Session = { password = "" }

---------------------------------------------------------------------
-- DÉCODEUR BASE64 & CHARGEMENT DES ASSETS
---------------------------------------------------------------------
local function b64decode(data)
	local chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
	local lookup = {}
	for i = 1, #chars do lookup[string.byte(chars, i)] = i - 1 end
	local out, n, buf, bits = {}, 0, 0, 0
	for i = 1, #data do
		local v = lookup[string.byte(data, i)]
		if v then
			buf = buf * 64 + v
			bits = bits + (6)
			if bits >= 8 then
				bits = bits - (8)
				local p = 2 ^ bits
				local byte = math.floor(buf / p)
				buf = buf % p
				n = n + (1)
				out[n] = string.char(byte)
			end
		end
	end
	return table.concat(out)
end

-- Les images base64 intégrées ont été retirées : toutes les icônes passent maintenant par des asset IDs Roblox
-- (voir Config.IconIds, LogoImage et DiscordImage).
local EMBED_LOGO = "iVBORw0KGgoAAAANSUhEUgAAAQAAAAEACAYAAABccqhmAAC+7ElEQVR42uydd7hdZZX/P+t9996n3J6bXuih96ooJlFABUFBEkFUHCzYEEdxdHQ0xDJWBhkUO4qKJbFRFAElCSAivfceSM+tp+6933f9/nj3DYzjzIT5MTOA5/s897k3J/fue+45e613le/6Luiggw466KCDDjrooIMOOuiggw466KCDDjrooIMOOuiggw466KCDDjrooIMOOuiggw466KCDDjrooIMOOuiggw466KCDDjrooIMOOuiggw466KCDDjrooIMOOuiggw466KCDDjrooIMOOuiggw466KCDDjrooIMOOuiggw466KCDDjrooIMOOuiggw466KCDDjrooIMOOuiggw466KCDDjrooIMOOuiggw466KCDDjrooIMOOuiggw466KCDDjrooIMOOuiggw466KCDDjrooIMOOuiggw466KCDDjrooIMOOuiggw466KCDDjrooIMOOuiggw466KCDDjrooIMOOuiggw466KCDDjrooIMOOuiggw466KCDDjrooIP/A0jnJXg+QAXOEBafAXcvE1gI61f8z793K5/vr9sKAA9L/P/fdZZamPIfvt7znuHV5j/92T3tua7kDAei/5GtzmOx/bc/PX/zv5662vwtfV24m9204wCeU3auwqJlhvXFzTZ1g7J0oceITtwW8h947v/OG6l/8bO6JRd8po8/K6/LM/8R55+1X24Q8daG5/GXFqOb37r/j1/htuQAEMU8S6+zf+qJRx2r+z881RcjrFhhALhqQY6IGnDytPfZC3i+V9ZJcwbpKvVrUu2lKv30yCQkKpOTENODlRLGlDA+Jicnw+NVUa84BGJBjAUT4xHaeNq54sSTO0/uBMSSO49ahxdP6j2Zc+BB1YIJN4/34ExxJ4kD9ZBK+DxhebGBTIMpRrb4QQe2uN29K27DKJiPV8Id7sNnL4XJafgZcZBL8f9avEQKkQcXgymDcyApqDfVVmZK66OI2m2t4Xf9abMRPaOoa5kxVlzJffPoZj7npVDOwSM0nSElwpkE8WWcSUAjtGnBRCBVIo3x1iB5gkoXPlGydoT1VapWEW1QI6Mp/VE1G9GhHmfGfnZl9vHbYbGZiFoWs9gsQfw3v/nO+Ien7PL2Pnp6KxiT0c5yfBaDjYgEMhTvEypZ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t7B+WWemHbIctatA/8FdfflHjQOlsuTGl3XK9Z/2PWNXHruzkjrrLdmd12ylUFwedF8y9aVA7m8WLXxjx2UOzRR1Fs3BODBO/dcWfgdFC4e4Elf/fvS+ZPTWF2VrF9+ph62MuHLxjoOf03Wv8o9PndvZ46yj9tmNBYsSTCNGLDhX4MRnuS6QXdSpT0oKxRjBqaObFThxiDE4gVwcJmS4ThUnXsfCqMFazydz6tCgeWnFIDiywnDFdfevW8ONL71XTrx+xzZd2xd7arOuOrZZXvT9x5y8iOc9ASba3tIw8CIpggp6kXol9GLmLgq2CLk+xB5Bt1/2FL66koc+MkGm36gfCKh6TxV1/pedObxDRuAlP8C6MB8Ia/uiM5p64ecMmZ4Vr9YXo0SiWOclBa3658YqJKJYcVinmEJm1P3834d1n7hwROoNnWMVrAqJ8dkFOdupvirYXJEciq6jSB3dTk670aE7nnbSCTfWbKSbGqQPNMnvnqZ9+zjtW85n5Wrsssa2m0p90Pus8lGp7/83B4A+et/4pdc/OapU6nnaFbJqRM3Y8Mw6b4mqjtT607GL0kodGguuMHQjJTIxqTqmXUYSWzIR8tzvbDQz512eVclzpVSK5+59/6ottx25ecfz8f/yesj+0c+eUosqdn2nEEvdDhHHVcS0aDshcQAFVq03EKCLc374qJoiRYdMC/IiDzvtbdpEuNAWBKWIIiIiSlpGJEcVUuMzbc0VNRIE7HaZtXb1jaPv3LDkf2DdvHSpmrPOu+bVObXhPE29ilXdQpJEmAjvJ+aEVHIyJxQSkxpH5iB3gUxhIl9jsV0Iz/+9Qjd09oww466x7WwpXJDVNqHoD93BJPz9zAMYJgTediuoKkvhvyYJ10LLeq02DfRCcV7KidBQUON/nkKhsMZftUUpkHRiXFgkVolAYh+Vroy4Ujh6YkRjvyuqEbnEnhKk3qHPdrx3WdFpk00nyNQU+cg1rB4Zk3dPzWjJPDTgFTWnc4WBw92yHXBL/v+G/3LymEfhG7qHcN7/1z+x/INfNTeTmfzvRB7kEb7WyvbdHn0kyeIjTSr/Tvno//Zj/1f8ON3+X0H4MT+2q5gT/gm9gN/xe71UDbevEFjyCL9kBY/8c/8PX7fif9tkWWqWcID899ag//8+uljBKv3fBf9yC3OEw/773x8e/nvF//nvrtzR5/5z47C/wf/j8P/25wM4XFeE935/VunpnK7SC/Qeeuihhx566KGHHnrooYceeuihhx566KGHHnrooYceeuihhx566KGHHnrooYceeuihhx566KGHHnrooYceeuihhx566KGHHnrooYceeuihhx566KGHHnrooYceeuihhx566KGHHnrooYceeuihhx566KGHHnrooYceeuihhx566KGHHnrooYceeuihhx566KGHHnrooYceeuihhx566KGHHnrooYceeuihhx566KGHHnrooYceeuihhx566KGHHnrooYceeuihhx566KGHHnrooYceeuihhx566KGHHnrooYceeuihhx566KGHHnrooYceeuihhx566KGHHnrooYceeuihhx566KGHHnrooYceeuihhx566KGHHnr418D/B+qDPiFPaJ5HAAAAAElFTkSuQmCC"
local EMBED_DISCORD = ""
local EMBED_ICONS = {
	k = EMBED_LOGO, download = "", save = "", pencil = "", trash = "", plus = "", eraser = "", gear = "", check = "",
}

local customAsset = getcustomasset or getsynasset
local function resolveImage(file, id, embedded, embeddedName)
	if file and file ~= "" and customAsset and isfile then
		local ok, res = pcall(function()
			if isfile(file) then return customAsset(file) end
		end)
		if ok and res then return res end
	end
	if id and id ~= "" and id ~= "rbxassetid://0" then return id end
	if customAsset and isfile then
		local ok, res = pcall(function()
			if isfile(embeddedName) then return customAsset(embeddedName) end
		end)
		if ok and res then return res end
	end
	if embedded and embedded ~= "" and writefile and customAsset then
		local ok, res = pcall(function()
			writefile(embeddedName, b64decode(embedded))
			return customAsset(embeddedName)
		end)
		if ok and res then return res end
	end
	return nil
end

local LogoAsset = resolveImage(Config.LogoFile, Config.LogoImage, EMBED_LOGO, "zeno_logo_v2.png")
local DiscordAsset = resolveImage(Config.DiscordFile, Config.DiscordImage, EMBED_DISCORD, "krypton_discord.jpg")

local function pickIcon(name, embedded, embeddedName)
	local id = Config.IconIds[name]
	if id and id ~= "" and id ~= "rbxassetid://0" then return id end
	return resolveImage("", "", embedded or "", embeddedName)
end

local IconAssets = {}
for _, name in ipairs({ "eye", "aim", "user", "farm", "palette", "bucket" }) do
	IconAssets[name] = pickIcon(name, "", "krypton_ico_" .. name .. "_v1.png")
end
IconAssets.k        = pickIcon("k",        EMBED_ICONS.k,        "zeno_logo_v2.png")
IconAssets.download = pickIcon("download", EMBED_ICONS.download, "krypton_ico_download_v4.png")
IconAssets.floppy   = pickIcon("floppy",   EMBED_ICONS.save,     "krypton_ico_save_v4.png")
IconAssets.pencil   = pickIcon("pencil",   EMBED_ICONS.pencil,   "krypton_ico_pencil_v4.png")
IconAssets.trash    = pickIcon("trash",    EMBED_ICONS.trash,    "krypton_ico_trash_v4.png")
IconAssets.plus     = pickIcon("plus",     EMBED_ICONS.plus,     "krypton_ico_plus_v4.png")
IconAssets.eraser   = pickIcon("eraser",   EMBED_ICONS.eraser,   "krypton_ico_eraser_v4.png")
IconAssets.gear     = pickIcon("gear",     EMBED_ICONS.gear,     "krypton_ico_gear_v4.png")
IconAssets.check    = pickIcon("check",    EMBED_ICONS.check,    "krypton_ico_check_v4.png")


local function applyAutoLocalize(o)
	pcall(function()
		if o:IsA("GuiObject") or o:IsA("LayerCollector") or o:IsA("CoreGui") then
			o.AutoLocalize = false
		end
	end)
end

-- Protection du style : certains jeux suppriment ou modifient les UICorner / UIStroke du menu
-- (coins carrés, contours disparus). On remet la valeur d'origine ou on recrée l'objet supprimé.
local function guardDeco(inst)
	local class = inst.ClassName
	local parent = inst.Parent
	if not parent then return end
	local fixes = 0
	local function watch(o)
		if class == "UICorner" then
			local radius = o.CornerRadius
			o:GetPropertyChangedSignal("CornerRadius"):Connect(function()
				if o.CornerRadius ~= radius then o.CornerRadius = radius end
			end)
		else
			o:GetPropertyChangedSignal("Enabled"):Connect(function()
				if not o.Enabled then o.Enabled = true end
			end)
		end
		o.AncestryChanged:Connect(function(child, newParent)
			if child ~= o or newParent ~= nil or fixes >= 12 then return end
			if parent.Parent == nil and not parent:IsA("LayerCollector") then return end
			fixes = fixes + 1
			local saved
			if class == "UICorner" then
				saved = { CornerRadius = o.CornerRadius }
			else
				saved = { Color = o.Color, Thickness = o.Thickness, Transparency = o.Transparency, ApplyStrokeMode = o.ApplyStrokeMode }
			end
			task.defer(function()
				pcall(function()
					local n = Instance.new(class)
					for k, v in pairs(saved) do n[k] = v end
					n.Parent = parent
					watch(n)
				end)
			end)
		end)
	end
	watch(inst)
end

local function new(class, props, parent)
	local o = Instance.new(class)
	applyAutoLocalize(o)
	for k, v in pairs(props) do o[k] = v end
	if parent then o.Parent = parent end
	if class == "UICorner" or class == "UIStroke" then guardDeco(o) end
	return o
end

local function setupGuiProtection(guiInst)
	applyAutoLocalize(guiInst)
	for _, d in ipairs(guiInst:GetDescendants()) do applyAutoLocalize(d) end
	guiInst.DescendantAdded:Connect(applyAutoLocalize)
end

local function corner(o, r) return new("UICorner", { CornerRadius = UDim.new(0, r) }, o) end
local function stroke(o, col, th, tr)
	return new("UIStroke", { Color = col, Thickness = th or 1, Transparency = tr or 0, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, o)
end
local function tween(o, t, p, style, dir)
	TweenService:Create(o, TweenInfo.new(t, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), p):Play()
end

-- Anti-spam générique : empêche qu'une fonction soit redéclenchée plus vite que `cooldown` secondes.
-- Protège le menu contre le spam-clic (toggles, sliders, boutons) qui pourrait désynchroniser l'UI.
local function debounced(fn, cooldown)
	cooldown = cooldown or 0.12
	local last = 0
	return function(...)
		local now = os.clock()
		if now - last < cooldown then return end
		last = now
		return fn(...)
	end
end
local function label(parent, text, size, pos, sz, color, font, alignX)
	return new("TextLabel", {
		BackgroundTransparency = 1, Text = text, TextSize = size,
		Position = pos, Size = sz, TextColor3 = color or C.text,
		Font = font or Enum.Font.GothamMedium, TextXAlignment = alignX or Enum.TextXAlignment.Left,
	}, parent)
end
local function holder(parent, x, y, w, h, clip)
	return new("Frame", {
		Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h),
		BackgroundTransparency = 1, ClipsDescendants = clip or false,
	}, parent)
end
local function ring(parent, x, y, w, h, r, color, th)
	local f = new("Frame", {
		Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h), BackgroundTransparency = 1,
	}, parent)
	corner(f, r)
	stroke(f, color, th or 1.5)
	return f
end

local function typeText(lbl, text)
	local id = (lbl:GetAttribute("tid") or 0) + 1
	lbl:SetAttribute("tid", id)
	task.spawn(function()
		local n = utf8.len(text) or #text
		for i = 1, n do
			if lbl:GetAttribute("tid") ~= id then return end
			local e = (utf8.offset(text, i + 1) or (#text + 1)) - 1
			lbl.Text = string.sub(text, 1, e)
			task.wait(0.022)
		end
		if lbl:GetAttribute("tid") == id then lbl.Text = text end
	end)
end

local function makeParticles(parent, w, h, count)
	local ps = {}
	for i = 1, count do
		local s = math.random(2, 4)
		local f = new("Frame", {
			Size = UDim2.fromOffset(s, s), BackgroundColor3 = Color3.fromRGB(200, 200, 210),
			BorderSizePixel = 0, BackgroundTransparency = 1,
		}, parent)
		corner(f, 2)
		ps[i] = { f = f, x = math.random(0, w), y = math.random(0, h), v = math.random(10, 32), sw = math.random() * 6, a = math.random(4, 12), max = math.random(55, 85) / 100 }
	end
	local t = 0
	local conn
	conn = RunService.RenderStepped:Connect(function(dt)
		if not parent or not parent.Parent then conn:Disconnect() return end
		t = t + (dt)
		for _, p in ipairs(ps) do
			p.y = p.y - (p.v * dt)
			if p.y < -6 then p.y = h + 6; p.x = math.random(0, w) end
			p.f.Position = UDim2.fromOffset(p.x + math.sin(t + p.sw) * p.a, p.y)
			local edge = math.min(p.y / h, (h - p.y) / h) * 4
			p.f.BackgroundTransparency = 1 - math.clamp(edge, 0, 1) * (1 - p.max)
		end
	end)
	return ps
end

local function makeDraggable(target, handle)
	local dragging, startPos, startMouse
	handle.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragging, startMouse, startPos = true, i.Position, target.Position
		end
	end)
	UserInputService.InputChanged:Connect(function(i)
		if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
			local d = i.Position - startMouse
			target.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
		end
	end)
	UserInputService.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end)
end

---------------------------------------------------------------------
-- SQUELETTE PARTAGÉ (ESP & Aperçu)
---------------------------------------------------------------------
local SKELETON_BONES = {
	{ "Head", "Neck" }, { "Neck", "Chest" }, { "Chest", "Pelvis" },
	{ "Neck", "L_Shoulder" }, { "Neck", "R_Shoulder" },
	{ "L_Shoulder", "L_Elbow" }, { "L_Elbow", "L_Hand" }, { "L_Hand", "L_Tip" },
	{ "R_Shoulder", "R_Elbow" }, { "R_Elbow", "R_Hand" }, { "R_Hand", "R_Tip" },
	{ "Pelvis", "L_Hip" }, { "L_Hip", "L_Knee" }, { "L_Knee", "L_Foot" }, { "L_Foot", "L_Toe" },
	{ "Pelvis", "R_Hip" }, { "R_Hip", "R_Knee" }, { "R_Knee", "R_Foot" }, { "R_Foot", "R_Toe" },
}

local function mkBone(parent, col)
	local shadow = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.45, BorderSizePixel = 0, Visible = false, ZIndex = 1 }, parent)
	corner(shadow, 0.5)
	local f = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = col, BorderSizePixel = 0, Visible = false, ZIndex = 2 }, parent)
	corner(f, 0.5)
	return f, shadow
end

local function setBoneLine(f, shadow, x1, y1, x2, y2, th)
	local dx, dy = x2 - x1, y2 - y1
	local len = math.sqrt(dx * dx + dy * dy)
	local pos = UDim2.fromOffset((x1 + x2) / 2, (y1 + y2) / 2)
	local rot = math.deg(math.atan2(dy, dx))
	f.Position = pos
	f.Size = UDim2.fromOffset(len, th)
	f.Rotation = rot
	f.Visible = true
	if shadow then
		shadow.Position = pos
		shadow.Size = UDim2.fromOffset(len, th + 2)
		shadow.Rotation = rot
		shadow.Visible = true
	end
end

local function motorPos(model, name)
	local m = model:FindFirstChild(name, true)
	if m and m:IsA("Motor6D") and m.Part0 then return (m.Part0.CFrame * m.C0).Position end
	return nil
end

local function partPos(model, name)
	local p = model:FindFirstChild(name, true)
	if p and p:IsA("BasePart") then return p.Position end
	return nil
end

local function partBottom(model, name)
	local p = model:FindFirstChild(name, true)
	if p and p:IsA("BasePart") then return (p.CFrame * CFrame.new(0, -p.Size.Y / 2, 0)).Position end
	return nil
end

local function getSkeletonPoints(model)
	local points = {}
	local head = model:FindFirstChild("Head")
	if head then points["Head"] = head.Position end
	local upperTorso = model:FindFirstChild("UpperTorso")
	local lowerTorso = model:FindFirstChild("LowerTorso")
	local torso = model:FindFirstChild("Torso")

	if upperTorso then
		points["Chest"] = upperTorso.Position
		points["Pelvis"] = lowerTorso and lowerTorso.Position or (upperTorso.Position - Vector3.new(0, 1, 0))
		points["Neck"] = motorPos(model, "Neck") or (upperTorso.Position + Vector3.new(0, upperTorso.Size.Y / 2, 0))
		for _, side in ipairs({ { "Left", "L" }, { "Right", "R" } }) do
			local sd, k = side[1], side[2]
			points[k .. "_Shoulder"] = motorPos(model, sd .. "Shoulder") or partPos(model, sd .. "UpperArm")
			points[k .. "_Elbow"] = motorPos(model, sd .. "Elbow") or partPos(model, sd .. "LowerArm")
			points[k .. "_Hand"] = motorPos(model, sd .. "Wrist") or partPos(model, sd .. "Hand")
			points[k .. "_Tip"] = partBottom(model, sd .. "Hand")
			points[k .. "_Hip"] = motorPos(model, sd .. "Hip") or partPos(model, sd .. "UpperLeg")
			points[k .. "_Knee"] = motorPos(model, sd .. "Knee") or partPos(model, sd .. "LowerLeg")
			points[k .. "_Foot"] = motorPos(model, sd .. "Ankle") or partPos(model, sd .. "Foot")
			points[k .. "_Toe"] = partBottom(model, sd .. "Foot")
		end
	elseif torso then
		local tcf, tsz = torso.CFrame, torso.Size
		points["Neck"] = (tcf * CFrame.new(0, tsz.Y / 2, 0)).Position
		points["Chest"] = tcf.Position
		points["Pelvis"] = (tcf * CFrame.new(0, -tsz.Y / 2, 0)).Position
		points["L_Shoulder"] = (tcf * CFrame.new(-tsz.X / 2, tsz.Y / 2 - 0.5, 0)).Position
		points["R_Shoulder"] = (tcf * CFrame.new(tsz.X / 2, tsz.Y / 2 - 0.5, 0)).Position
		points["L_Hip"] = (tcf * CFrame.new(-tsz.X / 4, -tsz.Y / 2, 0)).Position
		points["R_Hip"] = (tcf * CFrame.new(tsz.X / 4, -tsz.Y / 2, 0)).Position
		for _, side in ipairs({ { "Left", "L" }, { "Right", "R" } }) do
			local k = side[2]
			local arm = model:FindFirstChild(side[1] .. " Arm")
			local leg = model:FindFirstChild(side[1] .. " Leg")
			if arm and points[k .. "_Shoulder"] then
				local hand = (arm.CFrame * CFrame.new(0, -arm.Size.Y / 2, 0)).Position
				points[k .. "_Hand"] = hand
				points[k .. "_Tip"] = hand - Vector3.new(0, 0.4, 0)
				points[k .. "_Elbow"] = (points[k .. "_Shoulder"] + hand) / 2
			end
			if leg and points[k .. "_Hip"] then
				local foot = (leg.CFrame * CFrame.new(0, -leg.Size.Y / 2, 0)).Position
				points[k .. "_Foot"] = foot
				points[k .. "_Knee"] = (points[k .. "_Hip"] + foot) / 2
			end
		end
	end
	return points
end

---------------------------------------------------------------------
-- ICONES & PICTOGRAMMES
---------------------------------------------------------------------
local Icons = {}
-- Séparateur doux : trait qui s'estompe vers la droite + petit repère plus clair au début
function Icons.fadeLine(parent, x, y, w)
	local l = new("Frame", {
		Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, 1),
		BackgroundColor3 = Color3.fromRGB(70, 54, 139), BorderSizePixel = 0,
	}, parent)
	l:SetAttribute("NoTheme", true)
	new("UIGradient", { Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.05), NumberSequenceKeypoint.new(0.55, 0.6), NumberSequenceKeypoint.new(1, 1),
	}) }, l)
	local tick = new("Frame", { Size = UDim2.fromOffset(22, 1), BackgroundColor3 = Color3.fromRGB(125, 125, 155), BorderSizePixel = 0 }, l)
	tick:SetAttribute("NoTheme", true)
	return l
end

function Icons.lock(parent, x, y, color)
	local h = holder(parent, x, y, 18, 18)
	ring(h, 4.5, 0.5, 9, 10, 4.5, color, 1.6)
	corner(new("Frame", { Position = UDim2.fromOffset(2, 8), Size = UDim2.fromOffset(14, 9), BackgroundColor3 = color, BorderSizePixel = 0 }, h), 2)
	return h
end

function Icons.key(parent, x, y, color)
	local h = holder(parent, x, y, 18, 18)
	local k = new("Frame", { Size = UDim2.fromOffset(18, 18), BackgroundTransparency = 1, Rotation = -45 }, h)
	ring(k, 0, 5.5, 7, 7, 3.5, color, 1.6)
	new("Frame", { Position = UDim2.fromOffset(6.5, 8.2), Size = UDim2.fromOffset(11, 1.7), BackgroundColor3 = color, BorderSizePixel = 0 }, k)
	new("Frame", { Position = UDim2.fromOffset(12.8, 9.9), Size = UDim2.fromOffset(1.7, 3.4), BackgroundColor3 = color, BorderSizePixel = 0 }, k)
	new("Frame", { Position = UDim2.fromOffset(15.8, 9.9), Size = UDim2.fromOffset(1.7, 2.6), BackgroundColor3 = color, BorderSizePixel = 0 }, k)
	return h
end

function Icons.user(parent, x, y, color)
	local h = holder(parent, x, y, 18, 18, true)
	ring(h, 5, 1, 8, 8, 4, color, 1.7)
	ring(h, 1.5, 11, 15, 14, 7, color, 1.7)
	return h
end

function Icons.globe(parent, x, y, color)
	local h = holder(parent, x, y, 18, 18)
	ring(h, 1, 1, 16, 16, 8, color, 1.4)
	ring(h, 5.5, 1, 7, 16, 3.5, color, 1.2)
	new("Frame", { Position = UDim2.fromOffset(1, 8.5), Size = UDim2.fromOffset(16, 1), BackgroundColor3 = color, BorderSizePixel = 0 }, h)
	for _, yy in ipairs({ 4.5, 12.5 }) do
		new("Frame", { Position = UDim2.fromOffset(3, yy), Size = UDim2.fromOffset(12, 1), BackgroundColor3 = color, BackgroundTransparency = 0.4, BorderSizePixel = 0 }, h)
	end
	return h
end

function Icons.cross(parent, cx, cy, size, color)
	local h = new("Frame", {
		Position = UDim2.fromOffset(cx, cy), Size = UDim2.fromOffset(size, size), AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundTransparency = 1,
	}, parent)
	for _, rot in ipairs({ 45, -45 }) do
		corner(new("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(size * 1.35, 2), Rotation = rot, BackgroundColor3 = color, BorderSizePixel = 0,
		}, h), 1)
	end
	return h
end

function Icons.check(parent, color)
	local h = holder(parent, 0, 0, 18, 18)
	h.Size = UDim2.fromScale(1, 1)
	corner(new("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(6.5, 10), Size = UDim2.fromOffset(6, 2),
		Rotation = 45, BackgroundColor3 = color, BorderSizePixel = 0,
	}, h), 1)
	corner(new("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(10.5, 8), Size = UDim2.fromOffset(10, 2),
		Rotation = -50, BackgroundColor3 = color, BorderSizePixel = 0,
	}, h), 1)
	return h
end

local function tintIcon(h, col)
	for _, d in ipairs(h:GetDescendants()) do
		if d:IsA("UIStroke") then tween(d, 0.15, { Color = col })
		elseif d:IsA("ImageLabel") then tween(d, 0.15, { ImageColor3 = col })
		elseif d:IsA("Frame") and d.BackgroundTransparency < 1 and not d:GetAttribute("Hole") then
			tween(d, 0.15, { BackgroundColor3 = col })
		end
	end
end

function Icons.eye(parent, x, y, color, slashed)
	local h = holder(parent, x, y, 18, 18)
	ring(h, 0, 4, 18, 10, 5, color, 1.6)
	ring(h, 6, 6, 6, 6, 3, color, 1.5)
	corner(new("Frame", { Position = UDim2.fromOffset(8, 8), Size = UDim2.fromOffset(2, 2), BackgroundColor3 = color, BorderSizePixel = 0 }, h), 1)
	if slashed then
		corner(new("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(9, 9), Size = UDim2.fromOffset(22, 2),
			Rotation = -45, BackgroundColor3 = color, BorderSizePixel = 0,
		}, h), 1)
	end
	return h
end

local function makeAssetIcon(assetKey)
	return function(parent, color)
		local h = holder(parent, 0, 0, 20, 20)
		h.AnchorPoint = Vector2.new(0.5, 0.5)
		h.Position = UDim2.fromScale(0.5, 0.5)
		local asset = IconAssets[assetKey]
		if asset then
			new("ImageLabel", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Image = asset, ImageColor3 = color, ScaleType = Enum.ScaleType.Fit }, h)
		end
		return h
	end
end

Icons.download = makeAssetIcon("download")
Icons.floppy = makeAssetIcon("floppy")
Icons.pencil = makeAssetIcon("pencil")
Icons.trash = makeAssetIcon("trash")
Icons.plus = makeAssetIcon("plus")
Icons.eraser = makeAssetIcon("eraser")
do
	local fallbackCheck = Icons.check
	local checkAsset = makeAssetIcon("check")
	Icons.checkImg = function(parent, color)
		if not IconAssets.check then return fallbackCheck(parent, color) end
		return checkAsset(parent, color)
	end
end

---------------------------------------------------------------------
-- ICONES DU MENU
---------------------------------------------------------------------
local ACCENT = Color3.fromRGB(255, 255, 255)
local CAT_FONT = Enum.Font.Jura

local function fillDot(parent, x, y, s, color, isHole)
	local f = new("Frame", {
		Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(s, s),
		BackgroundColor3 = color, BorderSizePixel = 0,
	}, parent)
	corner(f, s)
	if isHole then f:SetAttribute("Hole", true) end
	return f
end

function Icons.hubEye(parent, x, y, color, holeCol)
	holeCol = holeCol or C.bg
	local h = holder(parent, x, y, 18, 18)
	ring(h, 0.5, 3.5, 17, 11, 5.5, color, 2.2)
	fillDot(h, 5.2, 5.2, 7.6, color)
	fillDot(h, 7.4, 7.4, 3.2, holeCol, true)
	return h
end

function Icons.hubAim(parent, x, y, color, holeCol)
	local h = holder(parent, x, y, 18, 18)
	ring(h, 3.5, 3.5, 11, 11, 5.5, color, 1.8)
	local function barI(bx, by, bw, bh)
		corner(new("Frame", { Position = UDim2.fromOffset(bx, by), Size = UDim2.fromOffset(bw, bh), BackgroundColor3 = color, BorderSizePixel = 0 }, h), 1)
	end
	barI(8, 0, 2, 5.5)
	barI(8, 12.5, 2, 5.5)
	barI(0, 8, 5.5, 2)
	barI(12.5, 8, 5.5, 2)
	fillDot(h, 7.3, 7.3, 3.4, color)
	return h
end

function Icons.hubUser(parent, x, y, color, holeCol)
	local h = holder(parent, x, y, 18, 18, true)
	fillDot(h, 5.3, 0.8, 7.4, color)
	corner(new("Frame", { Position = UDim2.fromOffset(1.5, 10), Size = UDim2.fromOffset(15, 15), BackgroundColor3 = color, BorderSizePixel = 0 }, h), 7.5)
	return h
end

function Icons.hubFarm(parent, x, y, color, holeCol)
	local h = holder(parent, x, y, 18, 18)
	ring(h, 2, 2, 14, 14, 4, color, 1.5)
	corner(new("Frame", { Position = UDim2.fromOffset(7, 5), Size = UDim2.fromOffset(4, 8), BackgroundColor3 = color, BorderSizePixel = 0 }, h), 2)
	corner(new("Frame", { Position = UDim2.fromOffset(4, 11), Size = UDim2.fromOffset(10, 3), BackgroundColor3 = color, BorderSizePixel = 0 }, h), 1)
	return h
end

function Icons.hubGear(parent, x, y, color, holeCol)
	holeCol = holeCol or C.bg
	local h = holder(parent, x, y, 18, 18)
	fillDot(h, 3.3, 3.3, 11.4, color)
	for k = 0, 7 do
		local a = k * math.pi / 4
		corner(new("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromOffset(9 + math.cos(a) * 7, 9 + math.sin(a) * 7),
			Size = UDim2.fromOffset(3.6, 4.2), Rotation = k * 45 + 90,
			BackgroundColor3 = color, BorderSizePixel = 0,
		}, h), 1)
	end
	fillDot(h, 6.6, 6.6, 4.8, holeCol, true)
	return h
end

function Icons.hubPalette(parent, x, y, color, holeCol)
	holeCol = holeCol or C.bg
	local h = holder(parent, x, y, 18, 18)
	corner(new("Frame", { Position = UDim2.fromOffset(0.3, 1.3), Size = UDim2.fromOffset(17.4, 15.4), BackgroundColor3 = color, BorderSizePixel = 0 }, h), 7.5)
	fillDot(h, 3.4, 6.4, 2.8, holeCol, true)
	fillDot(h, 6.8, 3.4, 2.8, holeCol, true)
	fillDot(h, 11.2, 3.6, 2.8, holeCol, true)
	fillDot(h, 13.8, 7.6, 2.8, holeCol, true)
	fillDot(h, 8.8, 10, 4.8, holeCol, true)
	return h
end

function Icons.previewSymbol(parent, x, y, color)
	local h = holder(parent, x, y, 18, 18)
	local screen = new("Frame", {
		Position = UDim2.fromOffset(1, 3), Size = UDim2.fromOffset(16, 11),
		BackgroundTransparency = 1,
	}, h)
	corner(screen, 3)
	stroke(screen, color, 1.4)
	fillDot(screen, 11, 3, 2, color)
	new("Frame", {
		Position = UDim2.fromOffset(7, 14), Size = UDim2.fromOffset(4, 2),
		BackgroundColor3 = color, BorderSizePixel = 0,
	}, h)
	new("Frame", {
		Position = UDim2.fromOffset(4, 16), Size = UDim2.fromOffset(10, 1),
		BackgroundColor3 = color, BorderSizePixel = 0,
	}, h)
	return h
end

local function imageIcon(assetName, fallback)
	return function(parent, x, y, color, holeCol)
		local asset = IconAssets[assetName]
		if not asset then return fallback(parent, x, y, color, holeCol) end
		local h = holder(parent, x, y, 18, 18)
		new("ImageLabel", {
			BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1),
			Image = asset, ImageColor3 = color, ScaleType = Enum.ScaleType.Fit,
		}, h)
		return h
	end
end

Icons.hubEye = imageIcon("eye", Icons.hubEye)
Icons.hubAim = imageIcon("aim", Icons.hubAim)
Icons.hubUser = imageIcon("user", Icons.hubUser)
Icons.hubFarm = imageIcon("farm", Icons.hubFarm)
Icons.hubGear = imageIcon("gear", Icons.hubGear)
Icons.hubPalette = imageIcon("palette", Icons.hubPalette)

-- Logo de personnage (onglet Espace client) : asset si Config.IconIds.client est rempli, sinon buste dessiné dans un cercle

do
	local fallbackEye = Icons.eye
	Icons.eye = function(parent, x, y, color, slashed)
		local asset = IconAssets.eye
		if not asset then return fallbackEye(parent, x, y, color, slashed) end
		local h = holder(parent, x, y, 18, 18)
		new("ImageLabel", {
			BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1),
			Image = asset, ImageColor3 = color, ScaleType = Enum.ScaleType.Fit,
		}, h)
		if slashed then
			corner(new("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(9, 9), Size = UDim2.fromOffset(22, 2),
				Rotation = -45, BackgroundColor3 = color, BorderSizePixel = 0,
			}, h), 1)
		end
		return h
	end
end

local function makeLogo(parent, size, pos, anchor)
	local h = new("Frame", {
		Size = UDim2.fromOffset(size, size), Position = pos, AnchorPoint = anchor or Vector2.new(0, 0),
		BackgroundTransparency = 1,
	}, parent)
	if LogoAsset then
		local img = new("ImageLabel", {
			BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1),
			Image = LogoAsset, ScaleType = Enum.ScaleType.Fit,
		}, h)
		corner(img, math.max(5, math.floor(size * 0.22)))
		return h
	end
	new("TextLabel", {
		BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Position = UDim2.fromOffset(2, 3),
		Text = "Z", Font = Enum.Font.GothamBlack, TextScaled = true,
		TextColor3 = Color3.fromRGB(45, 32, 89), Rotation = -4,
	}, h)
	local main = new("TextLabel", {
		BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1),
		Text = "Z", Font = Enum.Font.GothamBlack, TextScaled = true,
		TextColor3 = Color3.new(1, 1, 1), Rotation = -4,
	}, h)
	new("UIGradient", {
		Rotation = 90,
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
			ColorSequenceKeypoint.new(0.55, Color3.fromRGB(210, 210, 220)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(132, 126, 171)),
		}),
	}, main)
	new("UIStroke", { Color = Color3.fromRGB(11, 5, 23), Thickness = 2 }, main)
	return h
end

---------------------------------------------------------------------
-- SYSTÈMES & EXPIRATION
---------------------------------------------------------------------
local function isLifetimeVal(e)
	if e == nil or e == "Lifetime" then return true end
	if type(e) == "number" and e > 4102444800 then return true end
	return false
end

local function expiresText(e)
	if isLifetimeVal(e) then return S("lifetime") end
	if type(e) == "number" then return os.date("%d/%m/%Y", e) end
	return tostring(e)
end

local ExpiryRegistry = {}
local RUBY_THEME = { c0 = Color3.fromRGB(228, 78, 105), c1 = Color3.fromRGB(255, 180, 195), spark = Color3.fromRGB(255, 255, 255) }
local PURPLE_THEME = { c0 = Color3.fromRGB(178, 130, 245), c1 = Color3.fromRGB(228, 210, 255), spark = Color3.fromRGB(255, 255, 255) }
local PINK_THEME = { c0 = Color3.fromRGB(255, 110, 185), c1 = Color3.fromRGB(255, 208, 232), spark = Color3.fromRGB(255, 255, 255) }
local BLUE_THEME = { c0 = Color3.fromRGB(90, 165, 255), c1 = Color3.fromRGB(190, 227, 255), spark = Color3.fromRGB(255, 255, 255) }

local function rankTheme(rk)
	rk = string.lower(tostring(rk or ""))
	if rk == "free" then
		return { c0 = Color3.fromRGB(135, 200, 250), c1 = Color3.fromRGB(228, 246, 255), spark = Color3.fromRGB(255, 255, 255) }
	elseif rk == "standard" then
		return { c0 = Color3.fromRGB(135, 235, 172), c1 = Color3.fromRGB(222, 252, 234), spark = Color3.fromRGB(255, 255, 255) }
	elseif rk == "ultimate" then
		return PINK_THEME
	elseif string.find(rk, "dev", 1, true) then
		return RUBY_THEME
	elseif string.find(rk, "creator", 1, true) or string.find(rk, "content", 1, true) then
		return PURPLE_THEME
	end
	return { c0 = Color3.fromRGB(245, 207, 115), c1 = Color3.fromRGB(255, 246, 208), spark = Color3.fromRGB(255, 255, 255) }
end

-- Ultimate : texte en gras ; les autres statuts : police plus légère
local function rankFontFor(rk)
	if string.lower(tostring(rk or "")) == "ultimate" then return Enum.Font.GothamBold end
	return Enum.Font.GothamMedium
end

local function applyRankShine(lbl, theme)
	lbl.TextColor3 = Color3.new(1, 1, 1)
	lbl.AutomaticSize = Enum.AutomaticSize.X
	lbl.Size = UDim2.fromOffset(0, lbl.Size.Y.Offset)
	local W = Color3.new(1, 1, 1)
	local grad = new("UIGradient", {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, theme.c0),
			ColorSequenceKeypoint.new(0.3, theme.c1),
			ColorSequenceKeypoint.new(0.45, W),
			ColorSequenceKeypoint.new(0.55, W),
			ColorSequenceKeypoint.new(0.7, theme.c1),
			ColorSequenceKeypoint.new(1, theme.c0),
		}),
		Offset = Vector2.new(-1, 0),
	}, lbl)
	local st = new("UIStroke", { Color = theme.c0:Lerp(Color3.new(0, 0, 0), 0.5), Thickness = 1, Transparency = 1 }, lbl)
	task.spawn(function()
		repeat task.wait(0.1) until not lbl or not lbl.Parent or lbl.TextTransparency < 0.9
		while lbl and lbl.Parent do
			grad.Offset = Vector2.new(-1, 0)
			tween(grad, 1.2, { Offset = Vector2.new(1, 0) }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
			tween(st, 0.6, { Transparency = 0.55 }, Enum.EasingStyle.Sine)
			task.wait(0.6)
			tween(st, 0.6, { Transparency = 0.85 }, Enum.EasingStyle.Sine)
			task.wait(1.6)
		end
	end)
end

local function makeExpiry(parent, pos, width, h, textSize, font)
	local root = new("Frame", { Position = pos, Size = UDim2.fromOffset(width, h), BackgroundTransparency = 1 }, parent)
	new("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, SortOrder = Enum.SortOrder.LayoutOrder, VerticalAlignment = Enum.VerticalAlignment.Center }, root)
	local pre = new("TextLabel", { LayoutOrder = 1, BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, h), Text = "", Font = font or Enum.Font.Gotham, TextSize = textSize, TextColor3 = C.muted }, root)
	local val = new("TextLabel", { LayoutOrder = 2, BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, h), Text = "", Font = font or Enum.Font.GothamBlack, TextSize = textSize, TextColor3 = Color3.new(1, 1, 1) }, root)
	local grad = new("UIGradient", {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(220, 220, 230)),
			ColorSequenceKeypoint.new(0.38, Color3.fromRGB(245, 245, 255)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
			ColorSequenceKeypoint.new(0.62, Color3.fromRGB(245, 245, 255)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(220, 220, 230)),
		}),
		Offset = Vector2.new(-1, 0),
	}, val)
	local st = new("UIStroke", { Color = Color3.fromRGB(255, 255, 255), Thickness = 1, Transparency = 0.4 }, val)
	local self = { root = root }
	local W = Color3.new(1, 1, 1)
	local whiteSeq = grad.Color
	local blueSeq = ColorSequence.new({
		ColorSequenceKeypoint.new(0, BLUE_THEME.c0),
		ColorSequenceKeypoint.new(0.3, BLUE_THEME.c1),
		ColorSequenceKeypoint.new(0.45, W),
		ColorSequenceKeypoint.new(0.55, W),
		ColorSequenceKeypoint.new(0.7, BLUE_THEME.c1),
		ColorSequenceKeypoint.new(1, BLUE_THEME.c0),
	})
	local isLife = false
	-- La valeur (la réponse) prend la couleur du menu ; "À vie" reste en bleu brillant léger
	function self.recolor(col)
		if isLife or not root.Parent then return end
		val.TextColor3 = col
		st.Color = col
	end
	function self.set(prefixText, e)
		pre.Text = prefixText or ""
		val.Text = expiresText(e)
		isLife = isLifetimeVal(e)
		if isLife then
			grad.Color = blueSeq
			val.TextColor3 = Color3.new(1, 1, 1)
			st.Color = BLUE_THEME.c0:Lerp(Color3.new(0, 0, 0), 0.35)
		else
			grad.Color = whiteSeq
			val.TextColor3 = ACCENT
			st.Color = ACCENT
		end
	end
	ExpiryRegistry[#ExpiryRegistry + 1] = self
	task.spawn(function()
		while root and root.Parent do
			grad.Offset = Vector2.new(-1, 0)
			tween(grad, 1.3, { Offset = Vector2.new(1, 0) }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
			tween(st, 0.65, { Transparency = 0.3 }, Enum.EasingStyle.Sine)
			task.wait(0.65)
			tween(st, 0.65, { Transparency = 0.6 }, Enum.EasingStyle.Sine)
			task.wait(2.2)
		end
	end)
	return self
end

local function deviceId()
	local ok, id = pcall(function() return game:GetService("RbxAnalyticsService"):GetClientId() end)
	if ok and type(id) == "string" and id ~= "" then return id end
	return "N/A"
end

local function getGameName()
	local ok, n = pcall(function() return MarketplaceService:GetProductInfo(game.PlaceId).Name end)
	return (ok and n) or "Unknown"
end

local function isGameSupported()
	for _, id in ipairs(Config.SupportedPlaceIds) do
		if id == game.PlaceId then return true end
	end
	return false
end

-- Jeu actuel d'après le registre (uniquement par id de place). Si rien ne correspond : version universelle.
function Config.CurrentGame()
	if Config._game then return Config._game end
	local found = nil
	for _, g in ipairs(Config.Games) do
		for _, id in ipairs(g.placeIds) do
			if id == game.PlaceId then found = g break end
		end
		if found then break end
	end
	Config._game = found or Config.UniversalGame
	return Config._game
end
function Config.Feature(name)
	return Config.CurrentGame().features[name] == true
end

-- Silent Aim réservé à certains rangs : "Advanced Premium" et au-dessus (comparaison sans espaces ni majuscules).
-- Pour changer les rangs autorisés, modifie simplement cette liste.
Config.SilentAimRanks = { "advanced", "ultimate", "admin", "dev", "creator", "content" }
function Config.RankAllowsSilent()
	local rk = string.lower(tostring(Session.rank or ""))
	rk = rk:gsub("[%s_%-]", "")
	for _, allowed in ipairs(Config.SilentAimRanks) do
		if string.find(rk, allowed, 1, true) then return true end
	end
	return false
end
-- Silent Aim disponible = jeu supporté (Urban Reload) + rang autorisé
function Config.SilentAimAllowed()
	return Config.Feature("silentAim") and Config.RankAllowsSilent()
end

-- Skins visuels (mode Urban) réservés aux rangs VIP et au-dessus (même comparaison que Silent Aim)
Config.VipRanks = { "premium", "advanced", "ultimate", "admin", "dev", "creator", "content" }
function Config.RankIsVip()
	local rk = string.lower(tostring(Session.rank or ""))
	rk = rk:gsub("[%s_%-]", "")
	for _, allowed in ipairs(Config.VipRanks) do
		if string.find(rk, allowed, 1, true) then return true end
	end
	return false
end
-- Skin Changer disponible = jeu Urban + rang VIP
function Config.SkinChangerAllowed()
	return Config.CurrentGame().id == "urban" and Config.RankIsVip()
end

local function httpPost(data)
	if not globalRequest then return end
	pcall(function() globalRequest(data) end)
end

local function openDiscord()
	if setclipboard then pcall(setclipboard, Config.DiscordLink) end
	httpPost({
		Url = "http://127.0.0.1:6463/rpc?v=1",
		Method = "POST",
		Headers = { ["Content-Type"] = "application/json", ["Origin"] = "https://discord.com" },
		Body = HttpService:JSONEncode({
			cmd = "INVITE_BROWSER",
			args = { code = Config.DiscordCode },
			nonce = HttpService:GenerateGUID(false),
		}),
	})
end

---------------------------------------------------------------------
-- REQUÊTE HTTP ROBUSTE
---------------------------------------------------------------------
local function httpJson(path, payload, tries, delaySec)
	tries = tries or 6
	delaySec = delaySec or 5
	local lastCode = 0
	for attempt = 1, tries do
		local ok, res = pcall(globalRequest, {
			Url = Config.ApiBaseUrl .. path,
			Method = "POST",
			Headers = { ["Content-Type"] = "application/json", ["Accept"] = "application/json" },
			Body = HttpService:JSONEncode(payload),
		})
		if ok and type(res) == "table" then
			local body = res.Body or res.body
			local code = tonumber(res.StatusCode or res.status_code or res.Status or res.status) or 0
			lastCode = code
			if type(body) == "string" and body ~= "" then
				local dok, dec = pcall(function() return HttpService:JSONDecode(body) end)
				if dok and type(dec) == "table" then return dec, code end
			end
			if code == 429 then return { error = "rate" }, code end
		end
		if attempt < tries then task.wait(delaySec) end
	end
	return nil, lastCode
end

local function resetHwid(username)
	if not globalRequest or not username or username == "" then return false end
	local data = httpJson("/api/hwid-reset", {
		username = username,
		password = Session.password or "",
		hwid = deviceId(),
	}, 3, 4)
	if type(data) == "table" then return data.ok == true or data.success == true end
	return false
end

---------------------------------------------------------------------
-- GUI ROOT & FENÊTRE DE CONNEXION
---------------------------------------------------------------------
local player = Players.LocalPlayer
local pg = player:WaitForChild("PlayerGui")
-- Conteneur protégé : gethui() > CoreGui > PlayerGui. Les scripts du jeu (qui restylent PlayerGui : coins, polices,
-- échelle...) ne peuvent pas modifier le menu quand il est dans gethui()/CoreGui.
function Config.PickGuiRoot()
	local okH, h = pcall(function() return (gethui and gethui()) or (get_hidden_gui and get_hidden_gui()) end)
	if okH and typeof(h) == "Instance" then return h end
	local okC, cg = pcall(function() return game:GetService("CoreGui") end)
	if okC and cg then
		local okT = pcall(function()
			local t = Instance.new("Folder")
			t.Parent = cg
			t:Destroy()
		end)
		if okT then return cg end
	end
	return pg
end
Config.GuiRoot = Config.PickGuiRoot()
function Config.ProtectGui(g)
	pcall(function()
		if syn and syn.protect_gui then syn.protect_gui(g) end
	end)
end
for _, root in ipairs({ pg, Config.GuiRoot }) do
	local o = root:FindFirstChild("KryptonLauncher")
	if o then o:Destroy() end
end

local gui = new("ScreenGui", {
	Name = "KryptonLauncher", ResetOnSpawn = false, IgnoreGuiInset = true,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 100,
}, Config.GuiRoot)
Config.ProtectGui(gui)
setupGuiProtection(gui)

local window = new("Frame", {
	Size = UDim2.fromOffset(744, 466), AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.new(0.5, 0, 0.5, 0), BackgroundColor3 = C.bg,
	BorderSizePixel = 0, ClipsDescendants = true,
}, gui)
corner(window, 14)
stroke(window, C.stroke, 1, 0.2)
-- Même style que le hub : dégradé bleu nuit/foncé + liseré lumineux animé en haut
window.BackgroundColor3 = Color3.new(1, 1, 1)
new("UIGradient", {
	Rotation = 90,
	Color = ColorSequence.new(Color3.fromRGB(33, 23, 66), Color3.fromRGB(17, 10, 36)),
}, window)
local loginTopLine = new("Frame", { Size = UDim2.new(1, 0, 0, 2), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 5 }, window)
local loginTopGrad = new("UIGradient", {
	Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.2), NumberSequenceKeypoint.new(1, 1),
	}),
	Offset = Vector2.new(-1, 0),
}, loginTopLine)
task.spawn(function()
	while window and window.Parent do
		loginTopGrad.Offset = Vector2.new(-1, 0)
		tween(loginTopGrad, 1.8, { Offset = Vector2.new(1, 0) }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
		task.wait(2.6)
	end
end)

local scale = new("UIScale", {}, window)
local function updateScale()
	local v = gui.AbsoluteSize
	scale.Scale = math.clamp(math.min(v.X / 800, v.Y / 600), 0.4, 1)
end
updateScale()
gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateScale)

---------------------------------------------------------------------
-- SYSTÈME ESP UNIVERSEL & SQUELETTE
---------------------------------------------------------------------
pcall(function()
	if getgenv then
		local g = getgenv()
		if g.KryptonESPConn then
			g.KryptonESPConn:Disconnect()
			g.KryptonESPConn = nil
		end
	end
end)
do
	for _, root in ipairs({ pg, Config.GuiRoot }) do
		local oldEsp = root:FindFirstChild("KryptonESP")
		if oldEsp then oldEsp:Destroy() end
	end
end

local espGui = new("ScreenGui", {
	Name = "KryptonESP", ResetOnSpawn = false, IgnoreGuiInset = true,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 90,
}, Config.GuiRoot)
Config.ProtectGui(espGui)
setupGuiProtection(espGui)

local espCount = new("TextLabel", {
	AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 12, 1, -12), Size = UDim2.fromOffset(180, 20),
	BackgroundTransparency = 1, Text = "", TextSize = 13, TextColor3 = Color3.new(1, 1, 1),
	Font = Enum.Font.GothamBold, TextStrokeTransparency = 0.4, Visible = false,
}, espGui)

local espObjs = {}
local ESP_WHITE = Color3.new(1, 1, 1)
local ESP_SKEL = Color3.new(1, 1, 1)

local function mkFrame(parent, col)
	return new("Frame", { BackgroundColor3 = col, BorderSizePixel = 0, Visible = false }, parent)
end
local function mkLine(parent, col)
	local f = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = col, BorderSizePixel = 0, Visible = false }, parent)
	corner(f, 1)
	stroke(f, Color3.fromRGB(11, 5, 24), 1.2, 0.3)
	return f
end
local function mkText(parent, size, col, font)
	return new("TextLabel", {
		AnchorPoint = Vector2.new(0.5, 0), Size = UDim2.fromOffset(220, 14), BackgroundTransparency = 1,
		Text = "", TextSize = size, TextColor3 = col, Font = font, TextStrokeTransparency = 0.4, Visible = false,
	}, parent)
end
local function setLine(f, x1, y1, x2, y2, th)
	local dx, dy = x2 - x1, y2 - y1
	f.Position = UDim2.fromOffset((x1 + x2) / 2, (y1 + y2) / 2)
	f.Size = UDim2.fromOffset(math.sqrt(dx * dx + dy * dy), th)
	f.Rotation = math.deg(math.atan2(dy, dx))
	f.Visible = true
end

local function removeEsp(plr)
	local d = espObjs[plr]
	if d then
		pcall(function() d.folder:Destroy() end)
		espObjs[plr] = nil
	end
end

local function hideEsp(d)
	for _, o in ipairs(d.all) do o.Visible = false end
	if d.headCircle then d.headCircle.Visible = false end
end

local function createEsp(plr)
	local folder = new("Folder", { Name = plr.Name }, espGui)
	local d = { folder = folder, all = {}, bones = {}, boneShadows = {} }
	local function add(o)
		d.all[#d.all + 1] = o
		return o
	end
	d.snap = add(mkLine(folder, ESP_WHITE))
	-- Boîte ESP : 8 segments en coins (style "Corner Box")
	d.corners = {}
	for i = 1, 8 do d.corners[i] = add(mkFrame(folder, ESP_WHITE)) end
	d.name = add(mkText(folder, 13, ESP_WHITE, Enum.Font.GothamBold))
	d.dist = add(mkText(folder, 11, Color3.fromRGB(220, 220, 230), Enum.Font.GothamMedium))
	d.dist.ZIndex = 3
	local distBg = add(new("Frame", { BackgroundColor3 = Color3.fromRGB(16, 9, 33), BackgroundTransparency = 0.35, BorderSizePixel = 0, ZIndex = 2, Visible = false }, folder))
	corner(distBg, 3)
	d.distBg = distBg
	d.weapon = add(mkText(folder, 11, Color3.fromRGB(255, 230, 180), Enum.Font.GothamMedium))
	d.weapon.ZIndex = 3
	local weapBg = add(new("Frame", { BackgroundColor3 = Color3.fromRGB(16, 9, 33), BackgroundTransparency = 0.35, BorderSizePixel = 0, ZIndex = 2, Visible = false }, folder))
	corner(weapBg, 3)
	d.weapBg = weapBg
	d.hbBg = add(mkFrame(folder, Color3.new(0, 0, 0)))
	d.hbBg.BackgroundTransparency = 0.4
	d.hb = add(mkFrame(folder, Color3.fromRGB(0, 255, 0)))
	d.hNum = add(new("TextLabel", { AnchorPoint = Vector2.new(1, 0.5), Size = UDim2.fromOffset(26, 12), BackgroundTransparency = 1, Text = "", Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = Color3.fromRGB(110, 231, 140), TextXAlignment = Enum.TextXAlignment.Right, TextStrokeTransparency = 0.5, Visible = false }, folder))
	d.abBg = add(mkFrame(folder, Color3.new(0, 0, 0)))
	d.abBg.BackgroundTransparency = 0.4
	d.ab = add(mkFrame(folder, Color3.fromRGB(90, 160, 255)))
	d.aNum = add(new("TextLabel", { AnchorPoint = Vector2.new(1, 0.5), Size = UDim2.fromOffset(26, 12), BackgroundTransparency = 1, Text = "", Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = Color3.fromRGB(130, 190, 255), TextXAlignment = Enum.TextXAlignment.Right, TextStrokeTransparency = 0.5, Visible = false }, folder))
	d.headCircle = new("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(10, 10),
		BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false,
	}, folder)
	corner(d.headCircle, 100)
	stroke(d.headCircle, ESP_SKEL, 1.5)
	for i = 1, #SKELETON_BONES do
		local b, sh = mkBone(folder, ESP_SKEL)
		d.bones[i] = add(b)
		d.boneShadows[i] = add(sh)
	end
	espObjs[plr] = d
	return d
end

-- Applique (ou retire) la couleur du filtre "Dessiner" sur l'ESP d'un joueur
local function applyFilterColor(d, col)
	if col then
		d.filtCol = col
		d.snap.BackgroundColor3 = col
		d.name.TextColor3 = col
		for i = 1, #d.corners do d.corners[i].BackgroundColor3 = col end
		local hsk = d.headCircle:FindFirstChildOfClass("UIStroke")
		if hsk then hsk.Color = col end
		for i = 1, #d.bones do d.bones[i].BackgroundColor3 = col end
	elseif d.filtCol then
		d.filtCol = nil
		d.snap.BackgroundColor3 = ESP_WHITE
		d.name.TextColor3 = ESP_WHITE
		for i = 1, #d.corners do d.corners[i].BackgroundColor3 = ESP_WHITE end
		local hsk = d.headCircle:FindFirstChildOfClass("UIStroke")
		if hsk then hsk.Color = ESP_SKEL end
		for i = 1, #d.bones do d.bones[i].BackgroundColor3 = ESP_SKEL end
	end
end

local ARMOR_KEYS = { "Armor", "Armour", "Shield", "Kevlar", "Vest" }
local function readAttr(inst)
	if not inst then return nil end
	for _, k in ipairs(ARMOR_KEYS) do
		local a = inst:GetAttribute(k)
		if type(a) == "number" then return a end
	end
	return nil
end
local function getArmor(plr, char, hum)
	local v = readAttr(char) or readAttr(hum) or readAttr(plr)
	if not v then
		for _, k in ipairs(ARMOR_KEYS) do
			local o = char:FindFirstChild(k) or hum:FindFirstChild(k)
			if o and o:IsA("ValueBase") and type(o.Value) == "number" then
				v = o.Value
				break
			end
		end
	end
	if not v then return nil end
	local mx = char:GetAttribute("MaxArmor") or hum:GetAttribute("MaxArmor") or 100
	if type(mx) ~= "number" or mx <= 0 then mx = 100 end
	return math.clamp(v, 0, mx), mx
end

local function getWeapon(char)
	local t = char:FindFirstChildOfClass("Tool")
	return t and t.Name or nil
end

local function updatePlayer(plr, V, cam, vs, dt)
	local char = plr.Character
	local root = char and (char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart)
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	local d = espObjs[plr]
	
	local dist = root and (cam.CFrame.Position - root.Position).Magnitude or 0
	if not (V.enable and root and hum and hum.Health > 0 and dist <= V.maxDistance) then
		if d then removeEsp(plr) end
		return
	end
	
	local cf, size = char:GetBoundingBox()
	local topWorld = (cf.Position + Vector3.new(0, size.Y / 2 + 0.15, 0))
	local botWorld = (cf.Position - Vector3.new(0, size.Y / 2 + 0.1, 0))
	local top = cam:WorldToViewportPoint(topWorld)
	local bot = cam:WorldToViewportPoint(botWorld)
	local h = math.clamp(bot.Y - top.Y, 8, 3000)
	local w = h * 0.6
	local rootPos, onScreen = cam:WorldToViewportPoint(root.Position)
	if not (onScreen and rootPos.Z > 0) then
		if d then hideEsp(d) end
		return
	end
	-- Filter : catégorie du joueur (Cacher = masqué, Dessiner = couleur personnalisée)
	local FS = Settings.Filter
	local fcat = classifyPlayer(plr)
	if FS.hide[fcat] then
		if d then hideEsp(d) end
		return
	end
	if not d then d = createEsp(plr) end
	applyFilterColor(d, FS.draw[fcat] and FS.colors[fcat] or nil)
	local cx = rootPos.X
	local x0 = math.floor(cx - w / 2 + 0.5)
	local y0 = math.floor(top.Y + 0.5)
	local x1, y1 = x0 + w, y0 + h
	if V.boxes then
		-- Boîte en coins
		local cl = math.clamp(math.min(w, h) * 0.28, 4, 40)
		local th = 2
		local segs = {
			{ x0, y0, cl, th }, { x0, y0, th, cl },
			{ x1 - cl, y0, cl, th }, { x1 - th, y0, th, cl },
			{ x0, y1 - th, cl, th }, { x0, y1 - cl, th, cl },
			{ x1 - cl, y1 - th, cl, th }, { x1 - th, y1 - cl, th, cl },
		}
		for i, sg in ipairs(segs) do
			local f = d.corners[i]
			f.Position = UDim2.fromOffset(sg[1], sg[2])
			f.Size = UDim2.fromOffset(sg[3], sg[4])
			f.Visible = true
		end
	else
		for i = 1, 8 do d.corners[i].Visible = false end
	end
	if V.snaplines then
		if V.snapPos == "Top" then setLine(d.snap, vs.X / 2, 0, cx, y0, 1.2)
		else setLine(d.snap, vs.X / 2, vs.Y, cx, y1, 1.2) end
	else
		d.snap.Visible = false
	end
	if V.names then
		d.name.Text = plr.DisplayName
		d.name.Position = UDim2.fromOffset(cx, y0 - 17)
		d.name.Visible = true
	else
		d.name.Visible = false
	end
	local av, amax = getArmor(plr, char, hum)
	local showArmor = V.armor and av ~= nil
	local showHealth = V.health
	local numX = showArmor and (x0 - 16) or (x0 - 10)
	local numYh, numYa
	if showHealth then
		local pct = math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1)
		d.hbBg.Position = UDim2.fromOffset(x0 - 7, y0 - 1)
		d.hbBg.Size = UDim2.fromOffset(4, h + 2)
		d.hbBg.Visible = true
		d.hb.Position = UDim2.fromOffset(x0 - 6, y0 + h * (1 - pct))
		d.hb.Size = UDim2.fromOffset(2, h * pct)
		d.hb.BackgroundColor3 = Color3.fromRGB(255 * (1 - pct), 255 * pct, 0)
		d.hb.Visible = true
		numYh = math.clamp(y0 + h * (1 - pct), y0, y1 - 4)
	else
		d.hbBg.Visible = false
		d.hb.Visible = false
		d.hNum.Visible = false
	end
	if showArmor then
		local apct = math.clamp(av / amax, 0, 1)
		local abX = showHealth and (x0 - 13) or (x0 - 7)
		d.abBg.Position = UDim2.fromOffset(abX, y0 - 1)
		d.abBg.Size = UDim2.fromOffset(4, h + 2)
		d.abBg.Visible = true
		d.ab.Position = UDim2.fromOffset(abX + 1, y0 + h * (1 - apct))
		d.ab.Size = UDim2.fromOffset(2, h * apct)
		d.ab.Visible = true
		numYa = math.clamp(y0 + h * (1 - apct), y0, y1 - 4)
	else
		d.abBg.Visible = false
		d.ab.Visible = false
		d.aNum.Visible = false
	end
	if numYh and numYa and math.abs(numYa - numYh) < 11 then
		numYa = math.clamp(numYh + 11, y0, y1 + 8)
	end
	if numYh then
		d.hNum.Text = tostring(math.floor(hum.Health + 0.5))
		d.hNum.Position = UDim2.fromOffset(numX, numYh)
		d.hNum.Visible = true
	end
	if numYa then
		d.aNum.Text = tostring(math.floor(av + 0.5))
		d.aNum.Position = UDim2.fromOffset(numX, numYa)
		d.aNum.Visible = true
	end
	local by = y1 + 6
	if V.distance then
		d.dist.Text = math.floor(dist) .. "m"
		d.dist.Position = UDim2.fromOffset(cx, by)
		d.dist.Visible = true
		d.distBg.Position = UDim2.fromOffset(cx - 22, by)
		d.distBg.Size = UDim2.fromOffset(44, 14)
		d.distBg.Visible = true
		by = by + (16)
	else
		d.dist.Visible = false
		d.distBg.Visible = false
	end
	local wname = V.weapon and getWeapon(char) or nil
	if wname then
		d.weapon.Text = wname
		d.weapon.Position = UDim2.fromOffset(cx, by)
		d.weapon.Visible = true
		d.weapBg.Position = UDim2.fromOffset(cx - 35, by)
		d.weapBg.Size = UDim2.fromOffset(70, 14)
		d.weapBg.Visible = true
	else
		d.weapon.Visible = false
		d.weapBg.Visible = false
	end
	local headPart = char:FindFirstChild("Head")
	if V.skeleton and headPart then
		local headScreenPos, headOn = cam:WorldToViewportPoint(headPart.Position)
		local thV = cam:WorldToViewportPoint(headPart.Position + Vector3.new(0, headPart.Size.Y / 2, 0))
		local bhV = cam:WorldToViewportPoint(headPart.Position - Vector3.new(0, headPart.Size.Y / 2, 0))
		-- Diamètre proportionnel à la distance : hauteur projetée de la tête, plafonné à 45% de la largeur de la boîte
		local headDiam = math.min(math.abs(bhV.Y - thV.Y), w * 0.45)
		if headOn and headScreenPos.Z > 0 and headDiam >= 2 then
			d.headCircle.Position = UDim2.fromOffset(headScreenPos.X, headScreenPos.Y)
			d.headCircle.Size = UDim2.fromOffset(headDiam, headDiam)
			d.headCircle.Visible = true
		else
			d.headCircle.Visible = false
		end
		local points = getSkeletonPoints(char)
		local skelTh = math.clamp(2.2 - dist / 150, 1.4, 2.2)
		local shown = {}
		for name, pos in pairs(points) do
			local wp, ok = cam:WorldToViewportPoint(pos)
			shown[name] = { pos = Vector2.new(wp.X, wp.Y), visible = ok and wp.Z > 0 }
		end
		for i = 1, #d.bones do
			local ln = d.bones[i]
			local sh = d.boneShadows[i]
			local boneData = SKELETON_BONES[i]
			local j1 = boneData and shown[boneData[1]]
			local j2 = boneData and shown[boneData[2]]
			if j1 and j2 and j1.visible and j2.visible then
				setBoneLine(ln, sh, j1.pos.X, j1.pos.Y, j2.pos.X, j2.pos.Y, skelTh)
			else
				ln.Visible = false
				if sh then sh.Visible = false end
			end
		end
	else
		if d.headCircle then d.headCircle.Visible = false end
		for i = 1, #d.bones do
			d.bones[i].Visible = false
			if d.boneShadows[i] then d.boneShadows[i].Visible = false end
		end
	end
end

Players.PlayerRemoving:Connect(removeEsp)

---------------------------------------------------------------------
-- SYSTÈMES D'ALERTE ADMIN
---------------------------------------------------------------------
local adminAlertActive = false
local adminGuiContainer = nil
local adminLeavingState = false
local adminAlertTriggeredOnce = false

local function checkAdminAlert()
	if not Settings.Visuals.adminAlert then
		if adminGuiContainer then
			adminGuiContainer:Destroy()
			adminGuiContainer = nil
		end
		adminAlertActive = false
		adminLeavingState = false
		adminAlertTriggeredOnce = false
		return
	end
	
	if adminAlertTriggeredOnce then return end

	local targetAdminNames = { "Cmoirobloxien1jk" }
	local found = false
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= player then
			for _, adminName in ipairs(targetAdminNames) do
				if p.Name == adminName or p.DisplayName == adminName then
					found = true
					break
				end
			end
		end
		if found then break end
	end
	
	if found then
		adminAlertTriggeredOnce = true
		adminLeavingState = false
		if not adminAlertActive then
			adminAlertActive = true
			if not adminGuiContainer then
				adminGuiContainer = new("ScreenGui", { Name = "KryptonAdminAlertPro", ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 999 }, Config.GuiRoot)
				setupGuiProtection(adminGuiContainer)
			end
			
			local banner = new("Frame", {
				AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, -140),
				Size = UDim2.fromOffset(460, 116), BackgroundColor3 = C.panel, BorderSizePixel = 0, ZIndex = 999
			}, adminGuiContainer)
			corner(banner, 14)
			stroke(banner, C.stroke, 1.5, 0.1)
			
			new("UIGradient", {
				Rotation = 0,
				Color = ColorSequence.new(C.bg, Color3.fromRGB(28, 19, 56)),
				Transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 0),
				}),
			}, banner)
			
			local bannerLogo = makeLogo(banner, 28, UDim2.fromOffset(14, 14))
			bannerLogo.ZIndex = 1000

			local alertCloseBtn = new("TextButton", {
				Position = UDim2.fromOffset(418, 12), Size = UDim2.fromOffset(28, 28), BackgroundTransparency = 1,
				Text = "", AutoButtonColor = false, ZIndex = 1005,
			}, banner)
			local alertCloseX = Icons.cross(alertCloseBtn, 14, 14, 11, C.muted)
			local function tintAlertX(col)
				for _, f in ipairs(alertCloseX:GetChildren()) do
					if f:IsA("Frame") then tween(f, 0.15, { BackgroundColor3 = col }) end
				end
			end
			alertCloseBtn.MouseEnter:Connect(function() tintAlertX(C.text); tween(alertCloseX, 0.3, { Rotation = 90 }, Enum.EasingStyle.Back) end)
			alertCloseBtn.MouseLeave:Connect(function() tintAlertX(C.muted); tween(alertCloseX, 0.3, { Rotation = 0 }, Enum.EasingStyle.Back) end)
			alertCloseBtn.MouseButton1Click:Connect(function()
				tween(banner, 0.3, { Position = UDim2.new(0.5, 0, 0, -140) }, Enum.EasingStyle.Back, Enum.EasingDirection.In)
				task.wait(0.32)
				if adminGuiContainer then
					adminGuiContainer:Destroy()
					adminGuiContainer = nil
				end
				adminAlertActive = false
			end)
			
			local titleHolder = new("Frame", {
				Position = UDim2.fromOffset(50, 14), Size = UDim2.fromOffset(350, 20), BackgroundTransparency = 1, ZIndex = 1000
			}, banner)
			
			local greenDot = new("Frame", {
				AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 0, 0.5, 0),
				Size = UDim2.fromOffset(8, 8), BackgroundColor3 = C.good, BorderSizePixel = 0, ZIndex = 1000
			}, titleHolder)
			corner(greenDot, 4)
			
			task.spawn(function()
				while greenDot and greenDot.Parent do
					tween(greenDot, 0.8, { BackgroundTransparency = 0.5 }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
					task.wait(0.8)
					tween(greenDot, 0.8, { BackgroundTransparency = 0 }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
					task.wait(0.8)
				end
			end)

			label(titleHolder, S("adminAlertTitle"), 13, UDim2.fromOffset(16, 0), UDim2.fromOffset(330, 20), C.text, CAT_FONT)

			local adminDescLbl = label(banner, string.format(S("adminAlertDesc"), 5), 11, UDim2.fromOffset(50, 36), UDim2.fromOffset(360, 20), C.muted, Enum.Font.GothamMedium)

			local safeBtn = new("TextButton", {
				Position = UDim2.fromOffset(16, 68), Size = UDim2.fromOffset(428, 38),
				BackgroundColor3 = C.field, Text = "", AutoButtonColor = false, ZIndex = 1000
			}, banner)
			corner(safeBtn, 8)
			local safeSt = stroke(safeBtn, C.stroke, 1)
			
			local shieldIcon = holder(safeBtn, 12, 10, 18, 18)
			ring(shieldIcon, 4.5, 0.5, 9, 10, 4.5, C.text, 1.6)
			corner(new("Frame", { Position = UDim2.fromOffset(2, 8), Size = UDim2.fromOffset(14, 9), BackgroundColor3 = C.text, BorderSizePixel = 0 }, shieldIcon), 2)
			for _, d in ipairs(shieldIcon:GetDescendants()) do if d:IsA("GuiObject") then d.ZIndex = 1001 end end

			local safeLbl = label(safeBtn, "Désactiver le cheat", 11, UDim2.fromOffset(36, 4), UDim2.fromOffset(380, 16), C.text, Enum.Font.GothamBold, Enum.TextXAlignment.Left)
			safeLbl.ZIndex = 1001

			local safeSubLbl = label(safeBtn, S("adminAlertOptDesc"), 9, UDim2.fromOffset(36, 20), UDim2.fromOffset(380, 14), C.muted, Enum.Font.Gotham, Enum.TextXAlignment.Left)
			safeSubLbl.ZIndex = 1001

			local function executeDeactivation()
				Settings.Visuals.enable = false
				Settings.Visuals.boxes = false
				Settings.Visuals.snaplines = false
				Settings.Visuals.skeleton = false
				Settings.Visuals.names = false
				Settings.Visuals.distance = false
				Settings.Visuals.health = false
				Settings.Visuals.armor = false
				Settings.Visuals.weapon = false
				Settings.Visuals.count = false

				safeLbl.Text = S("adminAlertDescDone")
				safeLbl.TextColor3 = C.good
				safeLbl.Size = UDim2.fromOffset(380, 30)
				safeSubLbl.Visible = false
				shieldIcon.Visible = false
				tween(safeBtn, 0.2, { BackgroundColor3 = Color3.fromRGB(28, 54, 36) })
				tween(safeSt, 0.2, { Color = C.good })
				adminDescLbl.Text = S("adminAlertDescDone")
			end

			task.spawn(function()
				for i = 5, 1, -1 do
					if not banner or not banner.Parent or not adminAlertActive then return end
					adminDescLbl.Text = string.format(S("adminAlertDesc"), i)
					task.wait(1)
				end
				if banner and banner.Parent and adminAlertActive then
					executeDeactivation()
				end
			end)

			safeBtn.MouseEnter:Connect(function()
				tween(safeBtn, 0.15, { BackgroundColor3 = Color3.fromRGB(41, 30, 83) })
				tween(safeSt, 0.15, { Color = Color3.fromRGB(117, 111, 152) })
			end)
			safeBtn.MouseLeave:Connect(function()
				tween(safeBtn, 0.15, { BackgroundColor3 = C.field })
				tween(safeSt, 0.15, { Color = C.stroke })
			end)
			safeBtn.MouseButton1Click:Connect(function()
				executeDeactivation()
			end)

			tween(banner, 0.55, { Position = UDim2.new(0.5, 0, 0, 18) }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
		end
	else
		if adminAlertActive and not adminLeavingState then
			adminLeavingState = true
			adminAlertActive = false
			if adminGuiContainer then
				for _, ch in ipairs(adminGuiContainer:GetChildren()) do
					if ch:IsA("Frame") then
						ch.BackgroundColor3 = C.panel
						local st = ch:FindFirstChildOfClass("UIStroke")
						if st then st.Color = C.good end
						for _, lbl in ipairs(ch:GetChildren()) do
							if lbl:IsA("TextLabel") and lbl.TextSize == 13 then
								lbl.TextColor3 = C.good
								lbl.Text = "ADMIN PARTI — SÉCURISÉ"
							elseif lbl:IsA("TextLabel") and lbl.TextSize == 11 then
								lbl.Visible = false
							elseif lbl:IsA("TextButton") then
								lbl.Visible = false
							end
						end
						tween(ch, 0.4, { Position = UDim2.new(0.5, 0, 0, -120) }, Enum.EasingStyle.Back, Enum.EasingDirection.In)
					end
				end
				task.delay(4, function()
					if adminGuiContainer and adminLeavingState then
						adminGuiContainer:Destroy()
						adminGuiContainer = nil
						adminLeavingState = false
					end
				end)
			end
		end
	end
end

Players.PlayerAdded:Connect(function(p)
	p.CharacterAdded:Connect(function() checkAdminAlert() end)
	checkAdminAlert()
end)

Players.PlayerRemoving:Connect(function(p) checkAdminAlert() end)

local lastRenderTick = os.clock()
local espConn = RunService.RenderStepped:Connect(function()
	if not Authed then return end
	local now = os.clock()
	local dt = now - lastRenderTick
	lastRenderTick = now
	dt = math.clamp(dt, 0.001, 0.1)

	if Settings.Misc.disableCheat then
		espCount.Visible = false
		for plr in pairs(espObjs) do removeEsp(plr) end
		return
	end
	local V = Settings.Visuals
	local cam = workspace.CurrentCamera
	if not cam then return end
	local vs = cam.ViewportSize
	if V.enable and V.count then
		espCount.Text = S("playersLbl") .. ": " .. #Players:GetPlayers()
		espCount.Visible = true
	else
		espCount.Visible = false
	end
	
	checkAdminAlert()

	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= player then
			pcall(updatePlayer, plr, V, cam, vs, dt)
		end
	end
end)
pcall(function() if getgenv then getgenv().KryptonESPConn = espConn end end)

---------------------------------------------------------------------
-- PANNEAU DROIT (Radar & Logo KR)
---------------------------------------------------------------------
local right = new("Frame", {
	Position = UDim2.fromOffset(340, 0), Size = UDim2.fromOffset(404, 466),
	BackgroundColor3 = Color3.fromRGB(24, 15, 48), BorderSizePixel = 0,
}, window)
corner(right, 14)
new("UIGradient", {
	Rotation = 0,
	Color = ColorSequence.new(C.bg, Color3.fromRGB(28, 19, 56)),
	Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.3, 0.3), NumberSequenceKeypoint.new(1, 0),
	}),
}, right)

makeParticles(right, 404, 466, 18)

local CENTER = Vector2.new(553 - 340, 212)

local function circle(radius, transp)
	local f = new("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(CENTER.X, CENTER.Y),
		Size = UDim2.fromOffset(radius * 2, radius * 2), BackgroundTransparency = 1,
	}, right)
	corner(f, radius)
	stroke(f, Color3.fromRGB(67, 51, 132), 1, transp)
	return f
end
local c1 = circle(138, 0.5)
local c2 = circle(85, 0.65)

task.spawn(function()
	while right and right.Parent do
		tween(c1, 2, { Size = UDim2.fromOffset(290, 290) })
		tween(c2, 2, { Size = UDim2.fromOffset(180, 180) })
		task.wait(2)
		tween(c1, 2, { Size = UDim2.fromOffset(276, 276) })
		tween(c2, 2, { Size = UDim2.fromOffset(170, 170) })
		task.wait(2)
	end
end)

local sweep = new("Frame", {
	AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(CENTER.X, CENTER.Y),
	Size = UDim2.fromOffset(276, 276), BackgroundTransparency = 1,
}, right)
corner(sweep, 138)
stroke(sweep, Color3.new(1, 1, 1), 2, 0)
local sweepGrad = new("UIGradient", {
	Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.55, 1),
		NumberSequenceKeypoint.new(0.8, 0.45), NumberSequenceKeypoint.new(1, 0.05),
	}),
}, sweep:FindFirstChildOfClass("UIStroke"))

task.spawn(function()
	while right and right.Parent do
		local r = new("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(CENTER.X, CENTER.Y),
			Size = UDim2.fromOffset(80, 80), BackgroundTransparency = 1,
		}, right)
		new("UICorner", { CornerRadius = UDim.new(0.5, 0) }, r)
		local s = stroke(r, Color3.fromRGB(220, 220, 235), 1.5, 0.35)
		tween(r, 2.6, { Size = UDim2.fromOffset(276, 276) })
		tween(s, 2.6, { Transparency = 1 })
		task.wait(1.4)
	end
end)

local dot = new("Frame", {
	AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(6, 6),
	BackgroundColor3 = Color3.fromRGB(240, 240, 255), BorderSizePixel = 0,
}, right)
corner(dot, 3)
new("UIStroke", { Color = Color3.new(1, 1, 1), Transparency = 0.5, Thickness = 3 }, dot)

local dot2 = new("Frame", {
	AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(4, 4),
	BackgroundColor3 = Color3.fromRGB(170, 163, 219), BorderSizePixel = 0,
}, right)
corner(dot2, 2)
new("UIStroke", { Color = Color3.new(1, 1, 1), Transparency = 0.6, Thickness = 2 }, dot2)

local angle = math.rad(100)
local sweepConn
sweepConn = RunService.RenderStepped:Connect(function(dt)
	if not right or not right.Parent then sweepConn:Disconnect() return end
	angle = angle + (dt * 0.7)
	dot.Position = UDim2.fromOffset(CENTER.X + math.cos(angle) * 138, CENTER.Y + math.sin(angle) * 138)
	dot2.Position = UDim2.fromOffset(CENTER.X + math.cos(-angle * 1.6 + 2) * 85, CENTER.Y + math.sin(-angle * 1.6 + 2) * 85)
	sweepGrad.Rotation = (sweepGrad.Rotation + dt * 80) % 360
end)

local glow = new("Frame", {
	AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(CENTER.X, CENTER.Y),
	Size = UDim2.fromOffset(180, 180), BackgroundColor3 = Color3.new(1, 1, 1),
	BackgroundTransparency = 0.94, BorderSizePixel = 0,
}, right)
new("UICorner", { CornerRadius = UDim.new(0.5, 0) }, glow)
task.spawn(function()
	while right and right.Parent do
		tween(glow, 1.6, { BackgroundTransparency = 0.88, Size = UDim2.fromOffset(205, 205) }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
		task.wait(1.6)
		tween(glow, 1.6, { BackgroundTransparency = 0.96, Size = UDim2.fromOffset(170, 170) }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
		task.wait(1.6)
	end
end)

local bigLogo = makeLogo(right, 130, UDim2.fromOffset(CENTER.X, CENTER.Y), Vector2.new(0.5, 0.5))

task.spawn(function()
	local t = 0
	while right and right.Parent do
		t = t + (task.wait())
		bigLogo.Position = UDim2.fromOffset(CENTER.X, CENTER.Y + math.sin(t * 2) * 5)
		bigLogo.Rotation = math.sin(t * 1.5) * 2
		glow.Position = bigLogo.Position
	end
end)

label(right, Config.Name, 16, UDim2.fromOffset(CENTER.X - 100, 421), UDim2.fromOffset(200, 22), C.text, Enum.Font.GothamBold, Enum.TextXAlignment.Center)
label(right, Config.Subtitle, 10, UDim2.fromOffset(CENTER.X - 100, 444), UDim2.fromOffset(200, 14), C.muted, Enum.Font.GothamMedium, Enum.TextXAlignment.Center)

---------------------------------------------------------------------
-- BARRE DU HAUT & ELEMENTS LOGIN
---------------------------------------------------------------------
local topbar = new("Frame", { Size = UDim2.fromOffset(744, 60), BackgroundTransparency = 1 }, window)
makeDraggable(window, topbar)

local closeBtn = new("TextButton", {
	Position = UDim2.fromOffset(704, 16), Size = UDim2.fromOffset(32, 32), BackgroundTransparency = 1,
	Text = "", AutoButtonColor = false, ZIndex = 5,
}, window)
local closeX = Icons.cross(closeBtn, 16, 16, 11, C.muted)
local function tintX(col)
	for _, f in ipairs(closeX:GetChildren()) do
		if f:IsA("Frame") then tween(f, 0.15, { BackgroundColor3 = col }) end
	end
end
closeBtn.MouseEnter:Connect(function() tintX(C.text); tween(closeX, 0.3, { Rotation = 90 }, Enum.EasingStyle.Back) end)
closeBtn.MouseLeave:Connect(function() tintX(C.muted); tween(closeX, 0.3, { Rotation = 0 }, Enum.EasingStyle.Back) end)
closeBtn.MouseButton1Click:Connect(function()
	tween(window, 0.3, { Size = UDim2.fromOffset(744, 0) }, Enum.EasingStyle.Back, Enum.EasingDirection.In)
	task.wait(0.32)
	gui:Destroy()
end)

makeLogo(window, 32, UDim2.fromOffset(24, 20))

local discordBtn = new("TextButton", {
	Position = UDim2.fromOffset(170, 22), Size = UDim2.fromOffset(30, 30),
	BackgroundColor3 = C.discord, Text = "", AutoButtonColor = false, ZIndex = 3, ClipsDescendants = true,
}, window)
corner(discordBtn, 8)

if DiscordAsset then
	local dImg = new("ImageLabel", {
		BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1),
		Image = DiscordAsset, ScaleType = Enum.ScaleType.Crop, ZIndex = 4,
	}, discordBtn)
	corner(dImg, 8)
end

discordBtn.MouseEnter:Connect(function()
	tween(discordBtn, 0.2, { BackgroundColor3 = Color3.fromRGB(112, 124, 255), Size = UDim2.fromOffset(34, 34), Position = UDim2.fromOffset(168, 20), Rotation = 6 }, Enum.EasingStyle.Back)
end)
discordBtn.MouseLeave:Connect(function()
	tween(discordBtn, 0.2, { BackgroundColor3 = C.discord, Size = UDim2.fromOffset(30, 30), Position = UDim2.fromOffset(170, 22), Rotation = 0 }, Enum.EasingStyle.Back)
end)
Icons.globe(window, 212, 27, C.muted).ZIndex = 3

local langBtns, langStrokes = {}, {}
local function langButton(code, x)
	local b = new("TextButton", {
		Position = UDim2.fromOffset(x, 23), Size = UDim2.fromOffset(32, 26), BackgroundColor3 = C.field,
		Text = code, Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = C.muted,
		AutoButtonColor = false, ZIndex = 3,
	}, window)
	corner(b, 6)
	langStrokes[code] = stroke(b, C.stroke, 1)
	langBtns[code] = b
	b.MouseEnter:Connect(function() tween(b, 0.15, { BackgroundColor3 = Color3.fromRGB(41, 30, 83) }) end)
	b.MouseLeave:Connect(function() tween(b, 0.15, { BackgroundColor3 = C.field }) end)
end
langButton("FR", 238)
langButton("EN", 276)

local isSignup = false
local Y_USER, Y_PASS = 104, 156
local Y_REMEMBER, Y_STATUS, Y_SUBMIT, Y_GETKEY = 206, 238, 258, 308

local leftContainer = new("Frame", {
	Position = UDim2.fromOffset(24, 75), Size = UDim2.fromOffset(300, 380),
	BackgroundTransparency = 1,
}, window)

local title = label(leftContainer, "", 22, UDim2.fromOffset(0, 0), UDim2.fromOffset(300, 30), C.text, Enum.Font.GothamBlack)
local subtitle = label(leftContainer, "", 11, UDim2.fromOffset(0, 32), UDim2.fromOffset(300, 16), C.muted, Enum.Font.Gotham)

local tabContainer = new("Frame", {
	Position = UDim2.fromOffset(0, 56), Size = UDim2.fromOffset(300, 36), BackgroundColor3 = C.panel,
}, leftContainer)
corner(tabContainer, 8)
stroke(tabContainer, C.stroke, 1)

local tabPill = new("Frame", {
	Position = UDim2.fromOffset(3, 3), Size = UDim2.fromOffset(144, 30), BackgroundColor3 = C.field,
	BorderSizePixel = 0, ZIndex = 1,
}, tabContainer)
corner(tabPill, 6)

local function makeTab(x, active)
	local b = new("TextButton", {
		Position = UDim2.fromOffset(x, 3), Size = UDim2.fromOffset(144, 30), BackgroundTransparency = 1,
		Text = "", Font = Enum.Font.GothamBold, TextSize = 12,
		TextColor3 = active and C.text or C.muted, AutoButtonColor = false, ZIndex = 2,
	}, tabContainer)
	corner(b, 6)
	return b
end

local tabSignin = makeTab(3, true)
local tabSignup = makeTab(153, false)

local function field(y, iconFn)
	local f = new("Frame", {
		Position = UDim2.fromOffset(0, y), Size = UDim2.fromOffset(300, 40), BackgroundColor3 = C.field, BorderSizePixel = 0,
	}, leftContainer)
	corner(f, 8)
	local st = stroke(f, C.stroke, 1)
	iconFn(f, 12, 11, C.muted)
	local box = new("TextBox", {
		BackgroundTransparency = 1, Position = UDim2.fromOffset(38, 0), Size = UDim2.fromOffset(250, 40),
		Text = "", PlaceholderText = "", PlaceholderColor3 = C.muted, TextColor3 = C.text,
		Font = Enum.Font.GothamMedium, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left,
		ClearTextOnFocus = false,
	}, f)
	box.Focused:Connect(function()
		tween(st, 0.15, { Color = Color3.fromRGB(117, 111, 152), Thickness = 1.6 })
		tween(f, 0.15, { BackgroundColor3 = Color3.fromRGB(40, 29, 81) })
	end)
	box.FocusLost:Connect(function()
		tween(st, 0.15, { Color = C.stroke, Thickness = 1 })
		tween(f, 0.15, { BackgroundColor3 = C.field })
	end)
	return f, box, st
end

local maskUpdaters = {}
local function secretField(y, iconFn, phFn)
	local f, box, st = field(y, iconFn)
	box.Size = UDim2.fromOffset(214, 40)
	local hidden = true
	local overlay = new("TextLabel", {
		BackgroundTransparency = 1, Position = UDim2.fromOffset(38, 0), Size = UDim2.fromOffset(214, 40),
		Text = "", Font = Enum.Font.GothamMedium, TextSize = 13, TextColor3 = C.text,
		TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 2,
	}, f)
	local function updateMask()
		if hidden then
			box.TextTransparency = 1
			box.PlaceholderText = ""
			local n = utf8.len(box.Text) or #box.Text
			if n == 0 then
				overlay.Text = phFn()
				overlay.TextColor3 = C.muted
			else
				overlay.Text = string.rep("•", n)
				overlay.TextColor3 = C.text
			end
		else
			box.TextTransparency = 0
			box.PlaceholderText = phFn()
			overlay.Text = ""
		end
	end
	box:GetPropertyChangedSignal("Text"):Connect(updateMask)
	local eyeBtn = new("TextButton", {
		Position = UDim2.fromOffset(262, 5), Size = UDim2.fromOffset(30, 30), BackgroundTransparency = 1,
		Text = "", AutoButtonColor = false, ZIndex = 4,
	}, f)
	local eyeIcon
	local function drawEye()
		if eyeIcon then eyeIcon:Destroy() end
		eyeIcon = Icons.eye(eyeBtn, 6, 6, C.muted, hidden)
		eyeIcon.ZIndex = 4
	end
	drawEye()
	eyeBtn.MouseEnter:Connect(function() tintIcon(eyeIcon, C.text) end)
	eyeBtn.MouseLeave:Connect(function() tintIcon(eyeIcon, C.muted) end)
	eyeBtn.MouseButton1Click:Connect(function()
		hidden = not hidden
		drawEye()
		updateMask()
	end)
	maskUpdaters[#maskUpdaters + 1] = updateMask
	updateMask()
	return f, box, st
end

local userField, userBox, userStroke = field(Y_USER, Icons.user)
local passField, passBox, passStroke = secretField(Y_PASS, Icons.lock, function() return S("passPh") end)

local remember = true
local rememberBtn = new("TextButton", {
	Position = UDim2.fromOffset(0, Y_REMEMBER), Size = UDim2.fromOffset(300, 24), BackgroundTransparency = 1,
	Text = "", AutoButtonColor = false, ZIndex = 3,
}, leftContainer)
local rBox = new("Frame", {
	AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.fromOffset(6, 12), Size = UDim2.fromOffset(18, 18),
	BackgroundColor3 = C.field, BorderSizePixel = 0,
}, rememberBtn)
corner(rBox, 5)
local rStroke = stroke(rBox, C.stroke, 1)
local rMark = new("Frame", {
	AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromOffset(18, 18), BackgroundTransparency = 1,
}, rBox)
Icons.check(rMark, Color3.fromRGB(20, 12, 40))
local rMarkScale = new("UIScale", { Scale = 1 }, rMark)
local rememberLbl = label(rememberBtn, "", 12, UDim2.fromOffset(34, 0), UDim2.fromOffset(250, 24), Color3.fromRGB(210, 210, 220), Enum.Font.Gotham)

local function setRemember(on, instant)
	remember = on
	local bg = on and C.text or C.field
	local sk = on and C.text or C.stroke
	if instant then
		rBox.BackgroundColor3 = bg
		rStroke.Color = sk
		rMarkScale.Scale = on and 1 or 0
	else
		tween(rBox, 0.2, { BackgroundColor3 = bg })
		tween(rStroke, 0.2, { Color = sk })
		tween(rMarkScale, 0.25, { Scale = on and 1 or 0 }, on and Enum.EasingStyle.Back or Enum.EasingStyle.Quad)
	end
end
setRemember(true, true)
rememberBtn.MouseButton1Click:Connect(debounced(function() setRemember(not remember) end))
rememberBtn.MouseEnter:Connect(function() tween(rememberLbl, 0.15, { TextColor3 = C.text }) end)
rememberBtn.MouseLeave:Connect(function() tween(rememberLbl, 0.15, { TextColor3 = Color3.fromRGB(210, 210, 220) }) end)

local status = label(leftContainer, "", 11, UDim2.fromOffset(0, Y_STATUS), UDim2.fromOffset(300, 16), C.err, Enum.Font.GothamMedium)

local submit = new("TextButton", {
	Position = UDim2.fromOffset(0, Y_SUBMIT), Size = UDim2.fromOffset(300, 42), BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	Text = "", AutoButtonColor = false, ClipsDescendants = true,
}, leftContainer)
corner(submit, 10)
local submitText = new("TextLabel", {
	BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Font = Enum.Font.GothamBold, TextSize = 13,
	TextColor3 = Color3.new(0, 0, 0), Text = "",
}, submit)

local shine = new("Frame", {
	Size = UDim2.fromOffset(40, 70), Position = UDim2.fromOffset(-60, -14), Rotation = 20,
	BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.55, BorderSizePixel = 0,
}, submit)
new("UIGradient", {
	Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1),
	}),
}, shine)
task.spawn(function()
	while submit and submit.Parent do
		shine.Position = UDim2.fromOffset(-60, -14)
		tween(shine, 0.9, { Position = UDim2.fromOffset(340, -14) }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
		task.wait(4)
	end
end)

submit.MouseEnter:Connect(function() tween(submit, 0.15, { BackgroundColor3 = Color3.fromRGB(230, 230, 240) }) end)
submit.MouseLeave:Connect(function()
	tween(submit, 0.15, { BackgroundColor3 = Color3.fromRGB(255, 255, 255), Size = UDim2.fromOffset(300, 42), Position = UDim2.fromOffset(0, Y_SUBMIT) })
end)
submit.MouseButton1Down:Connect(function()
	tween(submit, 0.1, { Size = UDim2.fromOffset(292, 38), Position = UDim2.fromOffset(4, Y_SUBMIT + 2) })
end)
submit.MouseButton1Up:Connect(function()
	tween(submit, 0.2, { Size = UDim2.fromOffset(300, 42), Position = UDim2.fromOffset(0, Y_SUBMIT) }, Enum.EasingStyle.Back)
end)

local getKeyBtn = new("TextButton", {
	Position = UDim2.fromOffset(0, Y_GETKEY), Size = UDim2.fromOffset(300, 36), BackgroundColor3 = C.discord,
	Text = "", AutoButtonColor = false, Visible = false, ClipsDescendants = true,
}, leftContainer)
corner(getKeyBtn, 8)

local getKeyText = new("TextLabel", {
	BackgroundTransparency = 1, Position = UDim2.fromOffset(36, 0), Size = UDim2.fromOffset(254, 36),
	Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = C.text, Text = "",
	TextXAlignment = Enum.TextXAlignment.Left,
}, getKeyBtn)

if DiscordAsset then
	local btnDImg = new("ImageLabel", {
		Position = UDim2.fromOffset(12, 10), Size = UDim2.fromOffset(16, 16),
		BackgroundTransparency = 1, Image = DiscordAsset, ScaleType = Enum.ScaleType.Crop,
	}, getKeyBtn)
	corner(btnDImg, 4)
end

getKeyBtn.MouseEnter:Connect(function() tween(getKeyBtn, 0.15, { BackgroundColor3 = Color3.fromRGB(105, 116, 255) }) end)
getKeyBtn.MouseLeave:Connect(function() tween(getKeyBtn, 0.15, { BackgroundColor3 = C.discord }) end)

local gameState = nil
local badge = new("Frame", {
	AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromOffset(CENTER.X, 388),
	Size = UDim2.fromOffset(190, 28), BackgroundColor3 = C.panel, BorderSizePixel = 0,
}, right)
corner(badge, 14)
local badgeStroke = stroke(badge, C.stroke, 1)
local badgeDot = new("Frame", {
	AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(18, 14),
	Size = UDim2.fromOffset(8, 8), BackgroundColor3 = C.muted, BorderSizePixel = 0,
}, badge)
new("UICorner", { CornerRadius = UDim.new(0.5, 0) }, badgeDot)
local badgeText = label(badge, "", 11, UDim2.fromOffset(34, 0), UDim2.fromOffset(150, 28), C.text, Enum.Font.GothamMedium)

task.spawn(function()
	while badge and badge.Parent do
		local r = new("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(18, 14),
			Size = UDim2.fromOffset(8, 8), BackgroundTransparency = 1,
		}, badge)
		new("UICorner", { CornerRadius = UDim.new(0.5, 0) }, r)
		local s = stroke(r, badgeDot.BackgroundColor3, 1.5, 0.2)
		tween(r, 1.2, { Size = UDim2.fromOffset(22, 22) })
		tween(s, 1.2, { Transparency = 1 })
		task.delay(1.3, function() if r then r:Destroy() end end)
		task.wait(1.8)
	end
end)

local function updateGameBadge()
	local col, txt, st = C.muted, "...", C.stroke
	if gameState == true then
		col, txt, st = C.good, S("gameSupported"), Color3.fromRGB(46, 80, 56)
	elseif gameState == false then
		col, txt, st = C.err, S("gameUnsupported"), Color3.fromRGB(100, 48, 48)
	end
	tween(badgeDot, 0.3, { BackgroundColor3 = col })
	tween(badgeStroke, 0.3, { Color = st })
	badgeText.Text = txt
end

task.spawn(function()
	gameState = isGameSupported()
	updateGameBadge()
end)

do
	local final = badge.Position
	badge.Position = UDim2.new(final.X.Scale, final.X.Offset, final.Y.Scale, final.Y.Offset + 18)
	task.delay(0.9, function()
		tween(badge, 0.5, { Position = final }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
	end)
end

---------------------------------------------------------------------
-- NOTIFICATIONS (une seule, en haut à droite de l'écran) : "Titre      ON / OFF / statut"
-- La couleur du texte d'état et de la barre suit la couleur du menu (Customize), blanc par défaut.
---------------------------------------------------------------------
local optToast = { list = {} }
local ToastTextService = game:GetService("TextService")
local function toastTextW(text, size, font)
	local ok, v = pcall(function() return ToastTextService:GetTextSize(text, size, font, Vector2.new(1000, 100)).X end)
	return (ok and v) or (#text * size * 0.55)
end
-- Fond du launcher : (24,24,31) -> (12,12,15) ; teinte douce de la couleur du menu quand elle est saturée
local TOAST_MAX, TOAST_H, TOAST_GAP, TOAST_TOP, TOAST_SECS = 4, 66, 8, 16, 2
local function toastScale() return math.clamp(gui.AbsoluteSize.X / 700, 0.6, 1) end
-- Pile de notifications : la plus récente en haut, les anciennes descendent (4 maximum)
local function layoutToasts()
	local sc = toastScale()
	for i, t in ipairs(optToast.list) do
		if t.frame.Parent then
			t.scale.Scale = sc
			tween(t.frame, 0.32, { Position = UDim2.new(1, -16, 0, TOAST_TOP + (i - 1) * (TOAST_H * sc + TOAST_GAP)) }, Enum.EasingStyle.Quint)
		end
	end
end
gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(layoutToasts)
local function dismissToast(t, instant)
	if t.dead then return end
	t.dead = true
	local idx = table.find(optToast.list, t)
	if idx then table.remove(optToast.list, idx) end
	if instant then
		t.frame:Destroy()
	else
		tween(t.frame, 0.3, { Position = UDim2.new(1, 460, 0, t.frame.Position.Y.Offset) }, Enum.EasingStyle.Back, Enum.EasingDirection.In)
		task.delay(0.35, function() if t.frame.Parent then t.frame:Destroy() end end)
	end
	layoutToasts()
end
-- showOptionToast(titre, true/false)       -> "ON" / "OFF"
-- showOptionToast(titre, nil, "SAUVEGARDÉ") -> statut texte libre
-- showOptionToast(texte)                    -> message simple (sans état)
local function showOptionToast(titleText, isOn, statusText)
	if Settings.Misc.disableNotif then return end
	titleText = tostring(titleText or "")
	local stateText = statusText
	if stateText == nil and isOn ~= nil then stateText = isOn and "ON" or "OFF" end

	-- même notification déjà affichée : remplacée (pas de doublon dans la pile)
	local copy = {}
	for i, t in ipairs(optToast.list) do copy[i] = t end
	for _, t in ipairs(copy) do
		if t.key == titleText then dismissToast(t, true) end
	end

	local PADX = 16
	local W, titleW, stateW = 320, 288, 0
	if stateText then
		stateW = math.ceil(toastTextW(stateText, 15, Enum.Font.GothamBold)) + 4
		local tw = math.ceil(toastTextW(titleText, 16, Enum.Font.GothamBold))
		W = math.clamp(tw + stateW + PADX * 2 + 48, 260, 420)
		titleW = W - PADX * 2 - stateW - 12
	end

	local f = new("Frame", {
		Name = "KryptonOptionToast",
		AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 460, 0, TOAST_TOP),
		Size = UDim2.fromOffset(W, TOAST_H), BackgroundColor3 = Color3.fromRGB(21, 13, 43),
		BackgroundTransparency = 0.08, BorderSizePixel = 0, ZIndex = 400, ClipsDescendants = true,
	}, gui)
	f:SetAttribute("NoTheme", true)
	corner(f, 22)
	local scl = new("UIScale", { Scale = toastScale() }, f)

	local PADL = PADX + 6
	local t = label(f, titleText, 16, UDim2.fromOffset(PADL, 9), UDim2.fromOffset(titleW, 28), Color3.new(1, 1, 1), Enum.Font.GothamBold)
	t.ZIndex = 401
	t.TextTruncate = Enum.TextTruncate.AtEnd
	t:SetAttribute("NoTheme", true)
	if stateText then
		-- ON et autres statuts = couleur du menu (ACCENT), OFF = gris
		local stCol = (stateText == "OFF") and Color3.fromRGB(129, 123, 168) or ACCENT
		local st = label(f, stateText, 15, UDim2.new(1, -PADL, 0, 9), UDim2.fromOffset(stateW, 28), stCol, Enum.Font.GothamBold, Enum.TextXAlignment.Right)
		st.AnchorPoint = Vector2.new(1, 0)
		st.ZIndex = 401
		st:SetAttribute("NoTheme", true)
	end
	-- Barre de durée fine et arrondie sous le titre : se vide en 2 s
	local barW = W - PADL * 2
	local bar = new("Frame", {
		Position = UDim2.fromOffset(PADL, 44), Size = UDim2.fromOffset(barW, 3), BackgroundColor3 = ACCENT, BorderSizePixel = 0, ZIndex = 402,
	}, f)
	bar:SetAttribute("NoTheme", true)
	corner(bar, 2)

	local entry = { frame = f, scale = scl, key = titleText }
	table.insert(optToast.list, 1, entry)
	-- plus de 4 : la dernière (la plus ancienne) est supprimée
	while #optToast.list > TOAST_MAX do
		dismissToast(optToast.list[#optToast.list], false)
	end
	layoutToasts()
	tween(bar, TOAST_SECS, { Size = UDim2.fromOffset(0, 3) }, Enum.EasingStyle.Linear)
	task.delay(TOAST_SECS, function() dismissToast(entry, false) end)
end
-- Ancienne bannière centrale : même style que les autres notifications
local function showNotification(text) showOptionToast(text) end

---------------------------------------------------------------------
-- KRYPTON HUB PRINCIPAL
---------------------------------------------------------------------
local refreshAdminUI = function() end

local function openHub(username, rank, expires, expiresAt)
	Authed = true
	Session.rank = rank
	local hub = new("Frame", {
		Size = UDim2.fromOffset(0, 0), AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0), BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 50,
	}, gui)
	corner(hub, 16)
	-- Fond dégradé du menu (plus profond en bas)
	new("UIGradient", {
		Rotation = 90,
		Color = ColorSequence.new(Color3.fromRGB(30, 21, 61), Color3.fromRGB(17, 10, 36)),
	}, hub)
	local hubStroke = stroke(hub, C.stroke, 1, 0.2)
	-- Éléments décoratifs qui suivent aussi la couleur du menu (liseré, séparateurs, particules...)
	local MenuExtras = {}
	local function regExtra(inst, prop, base, amt)
		MenuExtras[#MenuExtras + 1] = { inst = inst, prop = prop, base = base, amt = amt }
	end
	-- Registre explicite des éléments qui doivent suivre la couleur du menu (sliders, cases du Player...)
	-- Plus fiable que le scan par couleur : ne dépend pas de l'état d'une animation en cours.
	local LivePainters = {}
	
	local function showToast(titleText, statusText)
		showOptionToast(titleText, nil, statusText)
	end

	-- Échelle du hub (adaptée à l'écran) + multiplicateur choisi par l'utilisateur via le triangle de redimensionnement
	local hs = new("UIScale", {}, hub)
	local userMult = 1
	local function baseScale()
		local v = gui.AbsoluteSize
		return math.clamp(math.min(v.X / 720, v.Y / 480), 0.4, 1)
	end
	local function us()
		local v = gui.AbsoluteSize
		local base = baseScale()
		local maxS = math.max(base, math.min(v.X / 660, v.Y / 420))
		hs.Scale = math.clamp(base * userMult, 0.4, maxS)
	end
	us()
	gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(us)
	local hubParticles = makeParticles(hub, 640, 400, 14)
	for _, p in ipairs(hubParticles) do regExtra(p.f, "BackgroundColor3", Color3.fromRGB(200, 200, 210), 0.55) end
	local header = new("Frame", { Size = UDim2.fromOffset(640, 56), BackgroundTransparency = 1 }, hub)
	makeDraggable(hub, header)
	local hubLogo = makeLogo(hub, 36, UDim2.fromOffset(16, 10))
	local hubTitle = new("TextLabel", {
		BackgroundTransparency = 1, Position = UDim2.fromOffset(40, 10), Size = UDim2.fromOffset(180, 36),
		Text = "Zeno Scripts", Font = Enum.Font.Michroma, TextSize = 16, TextColor3 = C.text,
		TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Center,
		TextTransparency = 1,
	}, hub)
	tween(hubTitle, 0.6, { TextTransparency = 0, Position = UDim2.fromOffset(60, 10) }, Enum.EasingStyle.Quint)
	label(hub, "v1.9", 10, UDim2.fromOffset(210, 25), UDim2.fromOffset(28, 14), C.muted, Enum.Font.Gotham)
	-- Pastille "Universal" à côté de la version quand le jeu n'est pas supporté
	local uniTag = new("Frame", {
		Position = UDim2.fromOffset(242, 24), Size = UDim2.fromOffset(58, 16),
		BackgroundColor3 = C.field, BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false,
	}, hub)
	corner(uniTag, 8)
	local uniStroke = stroke(uniTag, ACCENT, 1, 1)
	local uniLbl = label(uniTag, S("universal"), 9, UDim2.fromScale(0, 0), UDim2.fromScale(1, 1), C.text, Enum.Font.GothamBold, Enum.TextXAlignment.Center)
	uniLbl.TextTransparency = 1
	task.spawn(function()
		local sup = gameState
		if sup == nil then sup = isGameSupported() end
		if sup or not (hub and hub.Parent) then return end
		uniTag.Visible = true
		tween(uniTag, 0.5, { BackgroundTransparency = 0.25 })
		tween(uniStroke, 0.5, { Transparency = 0.2 })
		tween(uniLbl, 0.5, { TextTransparency = 0 })
	end)
	local sep = new("Frame", { Position = UDim2.fromOffset(0, 56), Size = UDim2.fromOffset(0, 1), BackgroundColor3 = C.stroke, BorderSizePixel = 0 }, hub)
	task.delay(0.3, function() tween(sep, 0.8, { Size = UDim2.fromOffset(640, 1) }, Enum.EasingStyle.Quint) end)
	local sepGlow = new("Frame", {
		Position = UDim2.fromOffset(0, 56), Size = UDim2.fromOffset(640, 2),
		BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 2,
	}, hub)
	regExtra(sepGlow, "BackgroundColor3", Color3.new(1, 1, 1), 1)
	local sepGlowGrad = new("UIGradient", {
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.35), NumberSequenceKeypoint.new(1, 1),
		}),
		Offset = Vector2.new(-1, 0),
	}, sepGlow)
	task.spawn(function()
		while hub and hub.Parent do
			sepGlowGrad.Offset = Vector2.new(-1, 0)
			tween(sepGlowGrad, 2.2, { Offset = Vector2.new(1, 0) }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
			task.wait(3.6)
		end
	end)
	-- Séparateur vertical discret entre le menu latéral et le contenu
	local vDiv = new("Frame", {
		Position = UDim2.fromOffset(172, 70), Size = UDim2.fromOffset(1, 300),
		BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.8, BorderSizePixel = 0,
	}, hub)
	new("UIGradient", {
		Rotation = 90,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1),
		}),
	}, vDiv)
	regExtra(vDiv, "BackgroundColor3", Color3.new(1, 1, 1), 1)
	task.spawn(function()
		local t = 0
		while hub and hub.Parent do
			t = t + (task.wait())
			hubLogo.Rotation = math.sin(t * 1.6) * 4
		end
	end)

	-- Triangle de redimensionnement (coin bas droit du hub)
	do
		local rzHolder = new("Frame", {
			Position = UDim2.fromOffset(640 - 22, 400 - 22), Size = UDim2.fromOffset(16, 16),
			BackgroundTransparency = 1, ClipsDescendants = true, ZIndex = 60,
		}, hub)
		rzHolder:SetAttribute("NoTheme", true)
		local rzTri = new("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(16, 16),
			Size = UDim2.fromOffset(21.2, 21.2), Rotation = 45,
			BackgroundColor3 = C.muted, BorderSizePixel = 0, ZIndex = 61,
		}, rzHolder)
		corner(rzTri, 3)
		rzTri:SetAttribute("NoTheme", true)
		local rzBtn = new("TextButton", {
			Position = UDim2.fromOffset(640 - 32, 400 - 32), Size = UDim2.fromOffset(32, 32),
			BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 65,
		}, hub)
		rzBtn.MouseEnter:Connect(function() tween(rzTri, 0.15, { BackgroundColor3 = C.text }) end)
		rzBtn.MouseLeave:Connect(function() tween(rzTri, 0.15, { BackgroundColor3 = C.muted }) end)
		local resizing, rzStartMouse, rzStartScale = false, nil, 1
		rzBtn.InputBegan:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
				resizing = true
				rzStartMouse = i.Position
				rzStartScale = hs.Scale
			end
		end)
		UserInputService.InputChanged:Connect(function(i)
			if resizing and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
				local dx = i.Position.X - rzStartMouse.X
				local dy = i.Position.Y - rzStartMouse.Y
				-- Le hub est centré : le coin bas droit se déplace de (W/2, H/2) par unité d'échelle
				local ds = (dx * 320 + dy * 200) / (320 * 320 + 200 * 200)
				local desired = rzStartScale + ds
				userMult = math.clamp(desired / baseScale(), 0.6, 1.6)
				us()
			end
		end)
		UserInputService.InputEnded:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
				resizing = false
			end
		end)
	end

	local setHub
	local hClose = new("TextButton", {
		Position = UDim2.fromOffset(597, 13), Size = UDim2.fromOffset(30, 30), BackgroundColor3 = C.field,
		BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 5,
	}, hub)
	corner(hClose, 9)
	local hCloseSt = stroke(hClose, C.stroke, 1, 1)
	local hX = Icons.cross(hClose, 15, 15, 11, C.muted)
	hClose.MouseEnter:Connect(function()
		tween(hClose, 0.15, { BackgroundTransparency = 0.2 })
		tween(hCloseSt, 0.15, { Transparency = 0 })
		for _, f in ipairs(hX:GetChildren()) do if f:IsA("Frame") then tween(f, 0.15, { BackgroundColor3 = C.text }) end end
		tween(hX, 0.3, { Rotation = 90 }, Enum.EasingStyle.Back)
	end)
	hClose.MouseLeave:Connect(function()
		tween(hClose, 0.15, { BackgroundTransparency = 1 })
		tween(hCloseSt, 0.15, { Transparency = 1 })
		for _, f in ipairs(hX:GetChildren()) do if f:IsA("Frame") then tween(f, 0.15, { BackgroundColor3 = C.muted }) end end
		tween(hX, 0.3, { Rotation = 0 }, Enum.EasingStyle.Back)
	end)
	hClose.MouseButton1Click:Connect(function() setHub(false) end)
	local cats = {
		{ key = "catVisuals", icon = Icons.hubEye },
		{ key = "catAssist", icon = Icons.hubAim },
		{ key = "catPlayer", icon = Icons.hubUser },
		{ key = "catFarm", icon = Icons.hubFarm },
		{ key = "catMisc", icon = Icons.hubGear },
		{ key = "catCustom", icon = Icons.hubPalette },
	}
	local TXT_OFF = Color3.fromRGB(142, 136, 184)
	local TXT_HOVER = Color3.fromRGB(220, 220, 235)
	local side = new("ScrollingFrame", {
		Position = UDim2.fromOffset(14, 66), Size = UDim2.fromOffset(150, 246), BackgroundTransparency = 1,
		BorderSizePixel = 0, ScrollBarThickness = 2, ScrollBarImageColor3 = Color3.fromRGB(87, 84, 116),
		CanvasSize = UDim2.fromOffset(0, #cats * 36 + 4), ScrollingDirection = Enum.ScrollingDirection.Y,
		ElasticBehavior = Enum.ElasticBehavior.Never, ClipsDescendants = true,
	}, hub)
	local pill = new("Frame", { Size = UDim2.fromOffset(150, 36), BackgroundColor3 = C.panel, BorderSizePixel = 0 }, side)
	corner(pill, 10)
	local pillStroke = stroke(pill, C.stroke, 1)
	local pillBar = new("Frame", { Position = UDim2.fromOffset(0, 5), Size = UDim2.fromOffset(3, 26), BackgroundColor3 = ACCENT, BorderSizePixel = 0 }, pill)
	corner(pillBar, 2)
	task.spawn(function()
		while hub and hub.Parent do
			tween(pillBar, 0.9, { Size = UDim2.fromOffset(3, 18), Position = UDim2.fromOffset(0, 9) }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
			tween(pillStroke, 0.9, { Transparency = 0.5 }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
			task.wait(0.9)
			tween(pillBar, 0.9, { Size = UDim2.fromOffset(3, 26), Position = UDim2.fromOffset(0, 5) }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
			tween(pillStroke, 0.9, { Transparency = 0 }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
			task.wait(0.9)
		end
	end)
	local pages = {}
	local trList, onLang = {}, {}
	local applyLang
	local refreshVisualsUI
	local refreshDD = function() end
	local function reg(lbl, key)
		trList[#trList + 1] = { lbl = lbl, key = key }
		lbl.Text = S(key)
		return lbl
	end
	-- Slider "barre pleine" (style Viseur Central) : libellé dans la barre, valeur à droite
	local BAR_BG = Color3.fromRGB(21, 13, 43) -- même fond que les notifications
	local BAR_COL = ACCENT
	-- remplissage = couleur du menu, légèrement assombrie pour que le texte reste lisible
	local function sliderFillCol(col) return col:Lerp(BAR_BG, 0.45) end
	local function barSlider(parent, x, y, totalW, h, titleKey, minV, maxV, step, fmt, get, set, onGrab)
		local VALW = 150
		local barW = totalW - VALW - 8
		local track = new("Frame", {
			Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(barW, h),
			BackgroundColor3 = BAR_BG, BorderSizePixel = 0, ClipsDescendants = true,
		}, parent)
		corner(track, 8)
		track:SetAttribute("NoTheme", true)
		local fill = new("Frame", {
			Size = UDim2.fromOffset(0, h), BackgroundColor3 = sliderFillCol(ACCENT), BorderSizePixel = 0,
		}, track)
		fill:SetAttribute("NoTheme", true)
		corner(fill, 8)
		-- suit la couleur du menu (Customize), comme les notifications
		LivePainters[#LivePainters + 1] = function(col)
			if not (fill and fill.Parent) then return false end
			tween(fill, 0.35, { BackgroundColor3 = sliderFillCol(col) })
		end
		local titleLbl = label(track, "", 14, UDim2.fromOffset(12, 0), UDim2.fromOffset(barW - 16, h), Color3.new(1, 1, 1), Enum.Font.GothamBold)
		titleLbl.ZIndex = 3
		titleLbl.TextStrokeTransparency = 0.75
		reg(titleLbl, titleKey)
		local valLbl = label(parent, "", 13, UDim2.fromOffset(x + barW + 8, y), UDim2.fromOffset(VALW, h), Color3.new(1, 1, 1), Enum.Font.GothamMedium)
		valLbl.TextTruncate = Enum.TextTruncate.AtEnd
		local cur = get()
		local function show(v, instant)
			cur = v
			local frac = math.clamp((v - minV) / (maxV - minV), 0, 1)
			valLbl.Text = S(titleKey) .. " : " .. fmt(v)
			local w = math.max(frac * barW, 16)
			if instant then fill.Size = UDim2.fromOffset(w, h)
			else tween(fill, 0.06, { Size = UDim2.fromOffset(w, h) }, Enum.EasingStyle.Quad) end
		end
		show(cur, true)
		onLang[#onLang + 1] = function() show(cur, true) end
		local sliding = false
		local function upd(input)
			local f = math.clamp((input.Position.X - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
			local v = math.floor((minV + f * (maxV - minV)) / step + 0.5) * step
			v = math.clamp(math.floor(v * 1000 + 0.5) / 1000, minV, maxV)
			set(v)
			show(v)
		end
		local btn = new("TextButton", {
			Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(barW, h),
			BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 8,
		}, parent)
		btn.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				sliding = true
				if onGrab then onGrab(true) end
				upd(input)
			end
		end)
		UserInputService.InputChanged:Connect(function(input)
			if sliding and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then upd(input) end
		end)
		UserInputService.InputEnded:Connect(function(input)
			if sliding and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
				sliding = false
				if onGrab then onGrab(false) end
			end
		end)
		return { show = show, btn = btn }
	end
	local function comingSoon(catKey)
		local pgC = new("CanvasGroup", {
			Position = UDim2.fromOffset(180, 72), Size = UDim2.fromOffset(446, 310),
			BackgroundTransparency = 1, Visible = false,
		}, hub)
		pages[#pages + 1] = pgC
		local catDef
		for _, c in ipairs(cats) do if c.key == catKey then catDef = c break end end
		local ico = catDef.icon(pgC, 0, 0, Color3.fromRGB(86, 82, 114), C.bg)
		ico.AnchorPoint = Vector2.new(0.5, 0.5)
		ico.Position = UDim2.fromOffset(223, 104)
		new("UIScale", { Scale = 2.6 }, ico)
		reg(label(pgC, "", 22, UDim2.fromOffset(0, 156), UDim2.fromOffset(446, 28), C.text, CAT_FONT, Enum.TextXAlignment.Center), catKey)
		reg(label(pgC, "", 12, UDim2.fromOffset(0, 184), UDim2.fromOffset(446, 18), C.muted, Enum.Font.Gotham, Enum.TextXAlignment.Center), "comingSoonTitle")
		task.spawn(function()
			while ico and ico.Parent do
				tween(ico, 1.4, { Position = UDim2.fromOffset(223, 98) }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
				task.wait(1.4)
				tween(ico, 1.4, { Position = UDim2.fromOffset(223, 110) }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
				task.wait(1.4)
			end
		end)
	end
	local SUB_W = 88
	local function makeSubTabs(parent, keys, callback)
		-- largeur de chaque onglet = texte le plus long (toutes langues) + marges
		local TS = game:GetService("TextService")
		local widths, offs, acc = {}, {}, 3
		for i, key in ipairs(keys) do
			local w = SUB_W
			for _, tbl in pairs(Lang) do
				local txt = type(tbl) == "table" and tbl[key]
				if txt then
					local ok, sz = pcall(function() return TS:GetTextSize(txt, 12, Enum.Font.GothamBold, Vector2.new(400, 24)) end)
					if ok and sz.X + 30 > w then w = math.ceil(sz.X + 30) end
				end
			end
			widths[i], offs[i] = w, acc
			acc = acc + w + 2
		end
		local subBar = new("Frame", {
			Position = UDim2.fromOffset(0, 32), Size = UDim2.fromOffset(acc + 1, 28),
			BackgroundColor3 = C.panel, BorderSizePixel = 0,
		}, parent)
		corner(subBar, 10)
		stroke(subBar, C.stroke, 1)
		local subPill = new("Frame", {
			Position = UDim2.fromOffset(offs[1], 2), Size = UDim2.fromOffset(widths[1], 24),
			BackgroundColor3 = C.field, BorderSizePixel = 0, ZIndex = 1,
		}, subBar)
		corner(subPill, 8)
		stroke(subPill, C.stroke, 1, 0.45)
		local subBtns = {}
		local function showSubTab(idx)
			callback(idx)
			for i, b in ipairs(subBtns) do
				tween(b, 0.2, { TextColor3 = (i == idx) and C.text or C.muted })
			end
			tween(subPill, 0.28, { Position = UDim2.fromOffset(offs[idx], 2), Size = UDim2.fromOffset(widths[idx], 24) }, Enum.EasingStyle.Quint)
		end
		for i, key in ipairs(keys) do
			local b = new("TextButton", {
				Position = UDim2.fromOffset(offs[i], 2), Size = UDim2.fromOffset(widths[i], 24),
				BackgroundTransparency = 1, Text = "", Font = Enum.Font.GothamBold, TextSize = 12,
				TextXAlignment = Enum.TextXAlignment.Center, TextTruncate = Enum.TextTruncate.None,
				TextColor3 = (i == 1) and C.text or C.muted, AutoButtonColor = false, ZIndex = 2,
			}, subBar)
			reg(b, key)
			subBtns[i] = b
			b.MouseButton1Click:Connect(debounced(function() showSubTab(i) end, 0.15))
		end
	end

	local function miscPage()
		local pgM = new("Frame", {
			Position = UDim2.fromOffset(180, 72), Size = UDim2.fromOffset(446, 310),
			BackgroundTransparency = 1, Visible = false,
		}, hub)
		pages[#pages + 1] = pgM
		reg(label(pgM, "", 20, UDim2.fromOffset(0, 0), UDim2.fromOffset(300, 28), C.text, CAT_FONT), "catMisc")
		local subPagesM = {}
		makeSubTabs(pgM, { "subSettings", "subProfils", "subTranslation" }, function(idx)
			for i, p in ipairs(subPagesM) do p.Visible = (i == idx) end
		end)
		local pSet = new("Frame", { Position = UDim2.fromOffset(0, 68), Size = UDim2.fromOffset(446, 242), BackgroundTransparency = 1, Visible = true }, pgM)
		subPagesM[1] = pSet
		local card = new("Frame", {
			Position = UDim2.fromOffset(0, 0), Size = UDim2.fromOffset(446, 64),
			BackgroundColor3 = C.panel, BorderSizePixel = 0,
		}, pSet)
		corner(card, 10)
		stroke(card, C.stroke, 1)
		Icons.key(card, 16, 23, ACCENT)
		reg(label(card, "", 14, UDim2.fromOffset(46, 12), UDim2.fromOffset(280, 20), C.text, CAT_FONT), "resetHwid")
		reg(label(card, "", 11, UDim2.fromOffset(46, 35), UDim2.fromOffset(280, 16), C.muted, Enum.Font.Gotham), "resetDesc")
		local btn = new("TextButton", {
			Position = UDim2.fromOffset(334, 17), Size = UDim2.fromOffset(100, 30), BackgroundColor3 = C.field,
			Text = S("resetBtn"), Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = C.text, AutoButtonColor = false,
		}, card)
		corner(btn, 8)
		local btnSt = stroke(btn, C.stroke, 1)
		local busy, armed = false, false
		local function idle()
			btn.Text = S("resetBtn")
			tween(btn, 0.15, { BackgroundColor3 = C.field })
			tween(btnSt, 0.15, { Color = C.stroke })
		end
		onLang[#onLang + 1] = function() if not busy and not armed then btn.Text = S("resetBtn") end end
		btn.MouseEnter:Connect(function() if not busy and not armed then tween(btn, 0.15, { BackgroundColor3 = Color3.fromRGB(41, 30, 83) }) end end)
		btn.MouseLeave:Connect(function() if not busy and not armed then tween(btn, 0.15, { BackgroundColor3 = C.field }) end end)
		btn.MouseButton1Click:Connect(function()
			if busy then return end
			if not armed then
				armed = true
				btn.Text = S("resetConfirm")
				tween(btn, 0.15, { BackgroundColor3 = Color3.fromRGB(58, 30, 30) })
				tween(btnSt, 0.15, { Color = C.err })
				task.delay(3, function() if armed and not busy then armed = false; idle() end end)
				return
			end
			armed = false
			busy = true
			btn.Text = S("resetting")
			task.spawn(function()
				local ok = resetHwid(username)
				btn.Text = ok and S("resetOk") or S("resetFail")
				tween(btn, 0.2, { BackgroundColor3 = ok and Color3.fromRGB(28, 54, 36) or Color3.fromRGB(58, 30, 30) })
				tween(btnSt, 0.2, { Color = ok and C.good or C.err })
				task.wait(2.2)
				busy = false
				idle()
			end)
		end)
		---------------------------------------------------------------
		-- MODE STREAMER / DISABLE CHEAT
		---------------------------------------------------------------
		local MS = Settings.Misc
		local function setGuisEnabled(v)
			for _, g in ipairs({ gui, espGui, adminGuiContainer }) do
				if g and g.Parent then pcall(function() g.Enabled = v end) end
			end
		end
		-- Capture Roblox (screenshot / enregistrement) : le menu disparaît pendant la capture
		pcall(function()
			local CS = game:GetService("CaptureService")
			CS.CaptureBegan:Connect(function() if MS.streamer then setGuisEnabled(false) end end)
			CS.CaptureEnded:Connect(function() setGuisEnabled(not MS.streamer) end)
		end)

		-- Mode Streamer : cache tout (menu, K flottant, ESP, alertes). Réaffichage : 3 appuis rapides dans le coin haut-gauche de l'écran
		local recallGui = nil
		local streamerPaint = nil
		local function setStreamerHidden(on)
			setGuisEnabled(not on)
			if on then
				if recallGui and recallGui.Parent then return end
				recallGui = new("ScreenGui", {
					Name = "KryptonRecall", ResetOnSpawn = false, IgnoreGuiInset = true,
					DisplayOrder = 1000, ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
				}, Config.GuiRoot)
				local zone = new("TextButton", {
					Size = UDim2.fromOffset(90, 90), Position = UDim2.fromOffset(0, 0),
					BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
				}, recallGui)
				local taps, last = 0, 0
				zone.MouseButton1Click:Connect(function()
					local now = os.clock()
					if now - last > 1.2 then taps = 0 end
					last = now
					taps = taps + 1
					if taps >= 3 then
						MS.streamer = false
						setGuisEnabled(true)
						if streamerPaint then streamerPaint() end
						if recallGui then recallGui:Destroy() recallGui = nil end
					end
				end)
			else
				if recallGui then recallGui:Destroy() recallGui = nil end
			end
		end

		local snapshot = nil
		local function setDisableCheat(on)
			if on then
				snapshot = { V = {}, draw = {}, hide = {}, A = {} }
				for k, v in pairs(Settings.Visuals) do
					if type(v) == "boolean" then snapshot.V[k] = v; Settings.Visuals[k] = false end
				end
				for k, v in pairs(Settings.Filter.draw) do snapshot.draw[k] = v; Settings.Filter.draw[k] = false end
				for k, v in pairs(Settings.Filter.hide) do snapshot.hide[k] = v; Settings.Filter.hide[k] = false end
				for _, k in ipairs({ "enable", "fovShow", "indicator" }) do snapshot.A[k] = Settings.Aim[k]; Settings.Aim[k] = false end
			elseif snapshot then
				for k, v in pairs(snapshot.V) do Settings.Visuals[k] = v end
				for k, v in pairs(snapshot.draw) do Settings.Filter.draw[k] = v end
				for k, v in pairs(snapshot.hide) do Settings.Filter.hide[k] = v end
				for k, v in pairs(snapshot.A) do Settings.Aim[k] = v end
				snapshot = nil
			end
			if Settings.Aim.refresh then Settings.Aim.refresh() end
			if refreshVisualsUI then refreshVisualsUI() end
		end

		local function miscToggle(y, titleKey, descKey, stateKey, onChange)
			local row = new("Frame", {
				Position = UDim2.fromOffset(0, y), Size = UDim2.fromOffset(446, 52),
				BackgroundColor3 = C.panel, BorderSizePixel = 0,
			}, pSet)
			corner(row, 10)
			stroke(row, C.stroke, 1)
			reg(label(row, "", 13, UDim2.fromOffset(14, 8), UDim2.fromOffset(380, 18), C.text, Enum.Font.GothamBold), titleKey)
			reg(label(row, "", 10, UDim2.fromOffset(14, 28), UDim2.fromOffset(380, 16), C.muted, Enum.Font.Gotham), descKey)
			local cb = new("Frame", {
				AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(1, -36, 0.5, 0),
				Size = UDim2.fromOffset(22, 22), BackgroundColor3 = Color3.fromRGB(28, 19, 56), BorderSizePixel = 0,
			}, row)
			corner(cb, 7)
			local cbSt = stroke(cb, C.stroke, 1)
			local mark = new("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
				Size = UDim2.fromOffset(18, 18), BackgroundTransparency = 1,
			}, cb)
			Icons.check(mark, C.bg)
			local markScale = new("UIScale", { Scale = MS[stateKey] and 1 or 0 }, mark)
			local btnT = new("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 5 }, row)
			local function paint()
				local on = MS[stateKey]
				tween(cb, 0.18, { BackgroundColor3 = on and ACCENT or Color3.fromRGB(28, 19, 56) })
				tween(cbSt, 0.18, { Color = on and ACCENT or C.stroke })
				tween(markScale, 0.22, { Scale = on and 1 or 0 }, on and Enum.EasingStyle.Back or Enum.EasingStyle.Quad)
			end
			btnT.MouseEnter:Connect(function() tween(row, 0.15, { BackgroundColor3 = Color3.fromRGB(36, 25, 72) }) end)
			btnT.MouseLeave:Connect(function() tween(row, 0.15, { BackgroundColor3 = C.panel }) end)
			btnT.MouseButton1Click:Connect(function()
				MS[stateKey] = not MS[stateKey]
				paint()
				showOptionToast(S(titleKey), MS[stateKey])
				onChange(MS[stateKey])
			end)
			paint()
			return paint
		end
		streamerPaint = miscToggle(72, "miscStreamer", "miscStreamerDesc", "streamer", function(on)
			setStreamerHidden(on)
		end)
		miscToggle(130, "miscDisable", "miscDisableDesc", "disableCheat", function(on)
			setDisableCheat(on)
		end)
		miscToggle(188, "disableNotif", "disableNotifDesc", "disableNotif", function(on)
			-- à la désactivation, une dernière notification confirme le retour des notifications
			if not on then showOptionToast(S("disableNotif"), false) end
		end)

		local pProf = new("Frame", { Position = UDim2.fromOffset(0, 68), Size = UDim2.fromOffset(446, 242), BackgroundTransparency = 1, Visible = false }, pgM)
		subPagesM[2] = pProf
		local profilesHeaderLbl = label(pProf, "", 13, UDim2.fromOffset(0, 0), UDim2.fromOffset(320, 20), C.text, CAT_FONT)

		-- Liste des profils : source de vérité en mémoire, synchronisée avec le fichier (si l'executor le permet)
		local profileCounter = 0
		local function newProfileId()
			profileCounter = profileCounter + (1)
			return tostring(os.time()) .. "_" .. tostring(profileCounter) .. "_" .. tostring(math.random(1000, 9999))
		end
		local function copyVisuals(srcT)
			local out = {}
			for k, v in pairs(srcT) do
				local tv = type(v)
				if tv == "boolean" or tv == "number" or tv == "string" then out[k] = v end
			end
			return out
		end
		local function loadProfilesFromFile()
			local list = {}
			if not (isfile and readfile and isfile(Config.ProfilesFile)) then return list end
			local ok, res = pcall(function() return HttpService:JSONDecode(readfile(Config.ProfilesFile)) end)
			if not (ok and type(res) == "table") then return list end
			local source = res.profiles
			if type(source) ~= "table" then
				-- ancien format : { ["1"] = {...}, ["2"] = {...} }
				source = {}
				local nums = {}
				for k, v in pairs(res) do
					if tonumber(k) and type(v) == "table" then nums[#nums + 1] = tonumber(k) end
				end
				table.sort(nums)
				for _, n in ipairs(nums) do
					local v = res[n] or res[tostring(n)]
					if type(v) == "table" then source[#source + 1] = { name = "Profile " .. n, data = v } end
				end
			end
			for _, p in ipairs(source) do
				if type(p) == "table" and type(p.data) == "table" then
					list[#list + 1] = {
						id = (type(p.id) == "string" and p.id ~= "") and p.id or newProfileId(),
						name = string.sub(tostring(p.name or "Profile"), 1, 20),
						data = p.data,
					}
				end
				if #list >= 10 then break end
			end
			return list
		end
		local profilesList = loadProfilesFromFile()
		local function saveProfilesToFile()
			if not writefile then return end
			pcall(function() writefile(Config.ProfilesFile, HttpService:JSONEncode({ profiles = profilesList })) end)
		end
		local loadedProfileId = nil
		local renderProfilesList
		local function updateHeader() profilesHeaderLbl.Text = string.format(S("profilesCount"), #profilesList) end
		onLang[#onLang + 1] = updateHeader

		-- Applique un profil : les clés absentes reviennent à leur valeur par défaut
		local function applyProfileData(data)
			local V = Settings.Visuals
			for k, cur in pairs(V) do
				local nv = data[k]
				if k == "snapPos" then
					V[k] = (nv == "Top" or nv == "Bottom") and nv or "Bottom"
				elseif k == "maxDistance" then
					V[k] = (type(nv) == "number") and math.clamp(math.floor(nv), 0, 1000) or 1000
				elseif type(cur) == "boolean" then
					V[k] = (nv == true)
				end
			end
			if refreshVisualsUI then refreshVisualsUI() end
		end

		local profScroll = new("ScrollingFrame", {
			Position = UDim2.fromOffset(0, 30), Size = UDim2.fromOffset(446, 212),
			BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2,
			ScrollBarImageColor3 = Color3.fromRGB(86, 82, 114), AutomaticCanvasSize = Enum.AutomaticSize.Y,
			CanvasSize = UDim2.fromOffset(0, 0), ScrollingDirection = Enum.ScrollingDirection.Y,
		}, pProf)
		new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 6) }, profScroll)

		local ICON_REST = Color3.fromRGB(142, 136, 184)
		local TRASH_REST = Color3.fromRGB(224, 112, 112)
		local TRASH_HOVER = Color3.fromRGB(255, 70, 70)

		local addBtn = new("TextButton", {
			Position = UDim2.fromOffset(418, 0), Size = UDim2.fromOffset(28, 28),
			BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
		}, pProf)
		local addIconObj = Icons.plus(addBtn, ICON_REST)
		addBtn.MouseEnter:Connect(function() tintIcon(addIconObj, C.text) end)
		addBtn.MouseLeave:Connect(function() tintIcon(addIconObj, ICON_REST) end)
		addBtn.MouseButton1Click:Connect(function()
			if #profilesList >= 10 then return end
			local prof = { id = newProfileId(), name = S("newProfileName"), data = copyVisuals(Settings.Visuals) }
			profilesList[#profilesList + 1] = prof
			loadedProfileId = prof.id
			saveProfilesToFile()
			renderProfilesList()
			task.defer(function() profScroll.CanvasPosition = Vector2.new(0, 100000) end)
			showToast(prof.name, S("toastCreated"))
		end)

		local eraseBtn = new("TextButton", {
			Position = UDim2.fromOffset(384, 0), Size = UDim2.fromOffset(28, 28),
			BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
		}, pProf)
		local eraseIconObj = Icons.eraser(eraseBtn, ICON_REST)
		eraseBtn.MouseEnter:Connect(function() tintIcon(eraseIconObj, C.text) end)
		eraseBtn.MouseLeave:Connect(function() tintIcon(eraseIconObj, ICON_REST) end)
		eraseBtn.MouseButton1Click:Connect(function()
			local V = Settings.Visuals
			for k, v in pairs(V) do
				if type(v) == "boolean" then V[k] = false end
			end
			V.snapPos = "Bottom"
			V.maxDistance = 1000
			local title = S("settingsTitle")
			for _, p in ipairs(profilesList) do
				if p.id == loadedProfileId then title = p.name end
			end
			loadedProfileId = nil
			if refreshVisualsUI then refreshVisualsUI() end
			renderProfilesList()
			showToast(title, S("toastReset"))
		end)

		renderProfilesList = function()
			for _, ch in ipairs(profScroll:GetChildren()) do
				if ch:IsA("Frame") then ch:Destroy() end
			end
			updateHeader()
			for idx, prof in ipairs(profilesList) do
				local isLoaded = (loadedProfileId == prof.id)
				local row = new("Frame", {
					Size = UDim2.fromOffset(440, 40), BackgroundColor3 = C.panel, BorderSizePixel = 0, LayoutOrder = idx,
				}, profScroll)
				corner(row, 8)
				stroke(row, C.stroke, 1)
				local nameLbl = label(row, prof.name, 12, UDim2.fromOffset(12, 0), UDim2.fromOffset(270, 40), isLoaded and C.text or Color3.fromRGB(190, 190, 202), Enum.Font.GothamMedium)
				nameLbl.TextTruncate = Enum.TextTruncate.AtEnd
				local function actionButton(x, iconFn, rest, hover, cb)
					local btn = new("TextButton", {
						Position = UDim2.fromOffset(x, 6), Size = UDim2.fromOffset(28, 28),
						BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
					}, row)
					local ico = iconFn(btn, rest)
					btn.MouseEnter:Connect(function() tintIcon(ico, hover) end)
					btn.MouseLeave:Connect(function() tintIcon(ico, rest) end)
					btn.MouseButton1Click:Connect(cb)
					return btn, ico
				end

				-- Charger (masqué pour le profil actuellement chargé)
				if not isLoaded then
					actionButton(296, Icons.download, ICON_REST, C.text, function()
						applyProfileData(prof.data)
						loadedProfileId = prof.id
						renderProfilesList()
						showToast(prof.name, S("toastLoaded"))
					end)
				end

				-- Sauvegarder les réglages actuels dans ce profil
				actionButton(326, Icons.floppy, ICON_REST, C.text, function()
					prof.data = copyVisuals(Settings.Visuals)
					loadedProfileId = prof.id
					saveProfilesToFile()
					renderProfilesList()
					showToast(prof.name, S("toastSaved"))
				end)

				-- Renommer
				local renameBtn = new("TextButton", {
					Position = UDim2.fromOffset(356, 6), Size = UDim2.fromOffset(28, 28),
					BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
				}, row)
				local renameIco = Icons.pencil(renameBtn, ICON_REST)
				local isRenaming = false
				local renameBox
				renameBtn.MouseEnter:Connect(function() if not isRenaming then tintIcon(renameIco, C.text) end end)
				renameBtn.MouseLeave:Connect(function() if not isRenaming then tintIcon(renameIco, ICON_REST) end end)
				local function finishRename()
					if not isRenaming then return end
					isRenaming = false
					local newN = string.gsub(renameBox.Text, "^%s+", "")
					newN = string.gsub(newN, "%s+$", "")
					if newN ~= "" then
						prof.name = string.sub(newN, 1, 20)
						saveProfilesToFile()
					end
					renderProfilesList()
					showToast(prof.name, S("toastRenamed"))
				end
				renameBtn.MouseButton1Click:Connect(function()
					if isRenaming then
						finishRename()
						return
					end
					isRenaming = true
					nameLbl.Visible = false
					for _, ch in ipairs(renameBtn:GetChildren()) do ch:Destroy() end
					Icons.checkImg(renameBtn, C.good)
					renameBox = new("TextBox", {
						Position = UDim2.fromOffset(12, 6), Size = UDim2.fromOffset(270, 28),
						BackgroundTransparency = 1, Text = prof.name, TextColor3 = C.text,
						Font = Enum.Font.GothamBold, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left,
						ClearTextOnFocus = false,
					}, row)
					renameBox:GetPropertyChangedSignal("Text"):Connect(function()
						if #renameBox.Text > 20 then renameBox.Text = string.sub(renameBox.Text, 1, 20) end
					end)
					renameBox.FocusLost:Connect(function() finishRename() end)
					renameBox:CaptureFocus()
				end)

				-- Supprimer
				actionButton(386, Icons.trash, TRASH_REST, TRASH_HOVER, function()
					if loadedProfileId == prof.id then loadedProfileId = nil end
					table.remove(profilesList, idx)
					saveProfilesToFile()
					renderProfilesList()
					showToast(prof.name, S("toastDeleted"))
				end)
			end
		end
		renderProfilesList()
		local pTrans = new("Frame", { Position = UDim2.fromOffset(0, 68), Size = UDim2.fromOffset(446, 242), BackgroundTransparency = 1, Visible = false }, pgM)
		subPagesM[3] = pTrans
		local tCard = new("Frame", {
			Position = UDim2.fromOffset(0, 0), Size = UDim2.fromOffset(446, 64),
			BackgroundColor3 = C.panel, BorderSizePixel = 0,
		}, pTrans)
		corner(tCard, 10)
		stroke(tCard, C.stroke, 1)
		Icons.globe(tCard, 16, 23, ACCENT)
		reg(label(tCard, "", 14, UDim2.fromOffset(46, 12), UDim2.fromOffset(280, 20), C.text, CAT_FONT), "language")
		reg(label(tCard, "", 11, UDim2.fromOffset(46, 35), UDim2.fromOffset(280, 16), C.muted, Enum.Font.Gotham), "chooseLang")
		local langRefs = {}
		for idx, code in ipairs({ "FR", "EN" }) do
			local b = new("TextButton", {
				Position = UDim2.fromOffset(350 + (idx - 1) * 44, 18), Size = UDim2.fromOffset(36, 28),
				BackgroundColor3 = C.field, Text = code, Font = Enum.Font.GothamBold, TextSize = 12,
				TextColor3 = C.muted, AutoButtonColor = false,
			}, tCard)
			corner(b, 7)
			local st = stroke(b, C.stroke, 1)
			langRefs[code] = { b = b, st = st }
			b.MouseEnter:Connect(function() tween(b, 0.15, { BackgroundColor3 = Color3.fromRGB(41, 30, 83) }) end)
			b.MouseLeave:Connect(function() tween(b, 0.15, { BackgroundColor3 = C.field }) end)
			b.MouseButton1Click:Connect(function()
				currentLang = code
				saveLang()
				applyLang()
			end)
		end
		onLang[#onLang + 1] = function()
			local onFR = ("FR" == currentLang)
			local onEN = ("EN" == currentLang)
			langRefs["FR"].b.TextColor3 = onFR and C.text or C.muted
			tween(langRefs["FR"].st, 0.2, { Color = onFR and C.text or C.stroke })
			langRefs["EN"].b.TextColor3 = onEN and C.text or C.muted
			tween(langRefs["EN"].st, 0.2, { Color = onEN and C.text or C.stroke })
		end
	end

	-- Style du K flottant (rempli après la création de kFloat, plus bas dans openHub)
	local applyKLogoStyle = function(style) end
	local PreviewSkel = {}
	local PreviewMain = {}

	-- PAGE PERSONNALISER (CAT CUSTOMIZE) : sous-catégories "Menu" (palette, Rainbow) et "Logo" (Change Logo)
	local function customPage()
		local pgCustom = new("Frame", {
			Position = UDim2.fromOffset(180, 72), Size = UDim2.fromOffset(446, 310),
			BackgroundTransparency = 1, Visible = false,
		}, hub)
		pages[#pages + 1] = pgCustom
		reg(label(pgCustom, "", 20, UDim2.fromOffset(0, 0), UDim2.fromOffset(300, 28), C.text, CAT_FONT), "catCustom")

		-- Sous-catégories (même principe que Général / Avancé dans Visuels)
		local subPagesC = {}
		makeSubTabs(pgCustom, { "subMenu", "subLogo" }, function(idx)
			for i, p in ipairs(subPagesC) do p.Visible = (i == idx) end
		end)
		local function newSubScroll(visible)
			return new("ScrollingFrame", {
				Position = UDim2.fromOffset(0, 68), Size = UDim2.fromOffset(446, 242),
				BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2,
				ScrollBarImageColor3 = Color3.fromRGB(86, 82, 114), AutomaticCanvasSize = Enum.AutomaticSize.Y,
				CanvasSize = UDim2.fromOffset(0, 0), ScrollingDirection = Enum.ScrollingDirection.Y,
				Visible = visible,
			}, pgCustom)
		end
		local menuScroll = newSubScroll(true)
		local logoScroll = newSubScroll(false)
		subPagesC[1] = menuScroll
		subPagesC[2] = logoScroll
		new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 8) }, logoScroll)

		---------------------------------------------------------------
		-- PALETTE DE COULEURS / RAINBOW / LOGO PREMIUM
		---------------------------------------------------------------
		local Palette = { applied = nil, rainbowESP = false, rainbowMenu = false }
		local DEFAULT_ESP_SKEL = Color3.new(1, 1, 1)
		local DEFAULT_ESP_MAIN = Color3.new(1, 1, 1)
		local rankKey = string.lower(tostring(rank or "standard"))
		local isPremiumRank = (rankKey ~= "free" and rankKey ~= "standard" and rankKey ~= "")
		local selfPainters = {}
		local menuCache = {}
		local lastMenuCol = ACCENT
		hubLogo:SetAttribute("NoTheme", true)

		local function colorClose(a, b, tol)
			tol = tol or 0.02
			return math.abs(a.R - b.R) < tol and math.abs(a.G - b.G) < tol and math.abs(a.B - b.B) < tol
		end
		local function toHex(c)
			return string.format("#%02X%02X%02X", math.floor(c.R * 255 + 0.5), math.floor(c.G * 255 + 0.5), math.floor(c.B * 255 + 0.5))
		end
		local function themable(d)
			local a = d.Parent
			while a and a ~= hub do
				if a:GetAttribute("NoTheme") then return false end
				a = a.Parent
			end
			return true
		end
		-- Repère tous les éléments du hub qui ont la couleur recherchée
		local function scanColor(matchFn)
			local out = {}
			for _, d in ipairs(hub:GetDescendants()) do
				local prop
				if d:IsA("Frame") then
					if d.BackgroundTransparency < 1 and not d:FindFirstChildOfClass("UIGradient") and matchFn(d.BackgroundColor3) then
						prop = "BackgroundColor3"
					end
				elseif d:IsA("ImageLabel") or d:IsA("ImageButton") then
					if d.ImageTransparency < 1 and d.Image ~= LogoAsset and matchFn(d.ImageColor3) then
						prop = "ImageColor3"
					end
				elseif d:IsA("UIStroke") then
					local p = d.Parent
					if p and not (p:IsA("TextLabel") or p:IsA("TextButton") or p:IsA("TextBox")) and matchFn(d.Color) then
						prop = "Color"
					end
				end
				if prop and themable(d) then out[#out + 1] = { inst = d, prop = prop } end
			end
			return out
		end
		local function paintList(list, col, instant)
			for i = #list, 1, -1 do
				local e = list[i]
				if e.inst and e.inst.Parent then
					if instant then e.inst[e.prop] = col else tween(e.inst, 0.35, { [e.prop] = col }) end
				else
					table.remove(list, i)
				end
			end
		end

		-- Couleur du menu (boutons, cases, icônes, contour...)
		local STROKE_BASE = Color3.fromRGB(52, 38, 103)
		local strokeCache = {}
		-- Contours / séparateurs légèrement teintés par la couleur du menu (gris d'origine si la couleur est blanche/grise)
		local function strokeFor(col)
			local h, sat = Color3.toHSV(col)
			if sat < 0.12 then return STROKE_BASE end
			local tint = Color3.fromHSV(h, math.clamp(sat, 0.35, 0.9), 0.46)
			return STROKE_BASE:Lerp(tint, math.clamp(sat * 0.75, 0, 0.6))
		end
		local function paintMenu(col, instant, rescan)
			if rescan then
				local prevA, prevL, prevS = ACCENT, lastMenuCol, C.stroke
				menuCache = scanColor(function(c) return colorClose(c, prevA) or colorClose(c, prevL) end)
				strokeCache = scanColor(function(c) return colorClose(c, prevS, 0.012) end)
			end
			ACCENT = col
			lastMenuCol = col
			local sCol = strokeFor(col)
			C.stroke = sCol
			paintList(menuCache, col, instant)
			paintList(strokeCache, sCol, instant)
			local isWhite = colorClose(col, Color3.new(1, 1, 1), 0.02)
			for i = #MenuExtras, 1, -1 do
				local e = MenuExtras[i]
				if e.inst and e.inst.Parent then
					local c = isWhite and e.base or e.base:Lerp(col, e.amt)
					if instant then e.inst[e.prop] = c else tween(e.inst, 0.35, { [e.prop] = c }) end
				else
					table.remove(MenuExtras, i)
				end
			end
			if instant then
				pillBar.BackgroundColor3 = col
				hubStroke.Color = col
			else
				tween(pillBar, 0.35, { BackgroundColor3 = col })
				tween(hubStroke, 0.35, { Color = col })
			end
			for _, f in ipairs(selfPainters) do f(col) end
			for i = #LivePainters, 1, -1 do
				local okp, keep = pcall(LivePainters[i], col)
				if okp and keep == false then table.remove(LivePainters, i) end
			end
			for _, ex in ipairs(ExpiryRegistry) do pcall(ex.recolor, col) end
		end

		-- Couleur de l'ESP (squelette, boîtes, lignes, noms) + aperçu
		local function setEspColor(skelCol, mainCol)
			ESP_SKEL = skelCol
			ESP_WHITE = mainCol
			for _, d in pairs(espObjs) do
				if d.snap then d.snap.BackgroundColor3 = mainCol end
				if d.name then d.name.TextColor3 = mainCol end
				if d.corners then
					for i = 1, #d.corners do d.corners[i].BackgroundColor3 = mainCol end
				end
				if d.headCircle then
					local hs = d.headCircle:FindFirstChildOfClass("UIStroke")
					if hs then hs.Color = skelCol end
				end
				if d.bones then
					for i = 1, #d.bones do d.bones[i].BackgroundColor3 = skelCol end
				end
			end
			paintList(PreviewSkel, skelCol, true)
			paintList(PreviewMain, mainCol, true)
		end
		local function restoreEsp()
			if Palette.applied then setEspColor(Palette.applied, Palette.applied)
			else setEspColor(DEFAULT_ESP_SKEL, DEFAULT_ESP_MAIN) end
		end
		local function restoreMenu()
			paintMenu(Palette.applied or Color3.new(1, 1, 1), false, false)
			if refreshVisualsUI then refreshVisualsUI() end
		end

		-- Conteneur persistant de la sous-catégorie "Menu"
		local palContainer = new("Frame", {
			Size = UDim2.fromOffset(440, 0), AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = 0,
		}, menuScroll)
		palContainer:SetAttribute("Persist", true)
		new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 8) }, palContainer)

		---------------------------------------------------------------
		-- 1) PALETTE (Teinte / Saturation / Luminosité) + Apply Changes
		---------------------------------------------------------------
		local CARD_BASE_H, CARD_OPEN_H = 198, 250
		local palCard = new("Frame", {
			Size = UDim2.fromOffset(440, CARD_BASE_H), BackgroundColor3 = C.panel, BorderSizePixel = 0,
			ClipsDescendants = true, LayoutOrder = 1,
		}, palContainer)
		corner(palCard, 10)
		stroke(palCard, C.stroke, 1)
		reg(label(palCard, "", 12, UDim2.fromOffset(12, 6), UDim2.fromOffset(416, 18), C.text, Enum.Font.GothamBold), "customPaletteTitle")
		reg(label(palCard, "", 10, UDim2.fromOffset(12, 25), UDim2.fromOffset(416, 16), C.muted, Enum.Font.Gotham), "customPaletteDesc")

		local selH, selS, selV = Color3.toHSV(ACCENT)
		local function selColor() return Color3.fromHSV(selH, selS, selV) end
		local updateSel

		-- Sélecteur de couleur : carré saturation / luminosité + barre de teinte verticale
		local PK_X, PK_Y, PK_W, PK_H = 12, 46, 250, 140
		local HB_X = PK_X + PK_W + 16
		local pickerHolder = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1 }, palCard)
		pickerHolder:SetAttribute("NoTheme", true)
		local pickBorder = new("Frame", {
			Position = UDim2.fromOffset(PK_X - 6, PK_Y - 6), Size = UDim2.fromOffset(HB_X - PK_X + 32, PK_H + 12),
			BackgroundTransparency = 1, BorderSizePixel = 0,
		}, pickerHolder)
		corner(pickBorder, 6)
		stroke(pickBorder, C.stroke, 1.5)
		local svBase = new("Frame", {
			Position = UDim2.fromOffset(PK_X, PK_Y), Size = UDim2.fromOffset(PK_W, PK_H),
			BackgroundColor3 = Color3.fromHSV(selH, 1, 1), BorderSizePixel = 0,
		}, pickerHolder)
		corner(svBase, 3)
		local svWhite = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 }, svBase)
		corner(svWhite, 3)
		new("UIGradient", { Transparency = NumberSequence.new(0, 1) }, svWhite)
		local svBlack = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0 }, svBase)
		corner(svBlack, 3)
		new("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(1, 0) }, svBlack)
		local svCursor = new("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(18, 18),
			BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 6,
		}, pickerHolder)
		corner(svCursor, 9)
		stroke(svCursor, Color3.new(1, 1, 1), 1.5)

		local hueBar = new("Frame", {
			Position = UDim2.fromOffset(HB_X, PK_Y), Size = UDim2.fromOffset(16, PK_H),
			BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0,
		}, pickerHolder)
		corner(hueBar, 2)
		do
			local keys = {}
			for i = 0, 6 do keys[#keys + 1] = ColorSequenceKeypoint.new(i / 6, Color3.fromHSV((i % 6) / 6, 1, 1)) end
			new("UIGradient", { Rotation = 90, Color = ColorSequence.new(keys) }, hueBar)
		end
		-- Repères triangulaires de part et d'autre de la barre de teinte
		local function hueMarker(pointRight)
			local mk = new("Frame", {
				AnchorPoint = Vector2.new(0, 0.5), Size = UDim2.fromOffset(7, 14),
				BackgroundTransparency = 1, ClipsDescendants = true, ZIndex = 6,
			}, pickerHolder)
			new("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(pointRight and 0 or 7, 7),
				Size = UDim2.fromOffset(9.9, 9.9), Rotation = 45,
				BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 6,
			}, mk)
			return mk
		end
		local hueL, hueR = hueMarker(true), hueMarker(false)

		local function bindDrag(btn, onPos)
			local dragging = false
			btn.InputBegan:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					dragging = true
					menuScroll.ScrollingEnabled = false
					onPos(input)
				end
			end)
			UserInputService.InputChanged:Connect(function(input)
				if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
					onPos(input)
				end
			end)
			UserInputService.InputEnded:Connect(function(input)
				if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
					dragging = false
					menuScroll.ScrollingEnabled = true
				end
			end)
		end
		local svBtn = new("TextButton", {
			Position = UDim2.fromOffset(PK_X - 6, PK_Y - 6), Size = UDim2.fromOffset(PK_W + 12, PK_H + 12),
			BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 5,
		}, pickerHolder)
		bindDrag(svBtn, function(input)
			selS = math.clamp((input.Position.X - svBase.AbsolutePosition.X) / svBase.AbsoluteSize.X, 0, 1)
			selV = 1 - math.clamp((input.Position.Y - svBase.AbsolutePosition.Y) / svBase.AbsoluteSize.Y, 0, 1)
			updateSel()
		end)
		local hueBtn = new("TextButton", {
			Position = UDim2.fromOffset(HB_X - 8, PK_Y - 6), Size = UDim2.fromOffset(32, PK_H + 12),
			BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 5,
		}, pickerHolder)
		bindDrag(hueBtn, function(input)
			selH = math.min(math.clamp((input.Position.Y - hueBar.AbsolutePosition.Y) / hueBar.AbsoluteSize.Y, 0, 1), 0.999)
			updateSel()
		end)

		local prevSwatch = new("Frame", {
			Position = UDim2.fromOffset(HB_X + 38, PK_Y), Size = UDim2.fromOffset(112, 36),
			BackgroundColor3 = selColor(), BorderSizePixel = 0,
		}, palCard)
		prevSwatch:SetAttribute("NoTheme", true)
		corner(prevSwatch, 8)
		stroke(prevSwatch, C.stroke, 1)
		local rgbLbl = label(palCard, "", 11, UDim2.fromOffset(HB_X + 38, PK_Y + 44), UDim2.fromOffset(112, 16), C.text, Enum.Font.GothamBold)
		local hexLbl = label(palCard, "", 11, UDim2.fromOffset(HB_X + 38, PK_Y + 62), UDim2.fromOffset(112, 16), C.muted, Enum.Font.GothamMedium)

		-- Menu déroulant "Apply Changes"
		local applyPanel = new("Frame", {
			Position = UDim2.fromOffset(12, 204), Size = UDim2.fromOffset(416, 0),
			BackgroundTransparency = 1, ClipsDescendants = true, Visible = false,
		}, palCard)
		local applyBtn2 = new("TextButton", {
			Size = UDim2.fromOffset(416, 36), BackgroundColor3 = C.field, Text = "", AutoButtonColor = false,
		}, applyPanel)
		corner(applyBtn2, 8)
		local applySt = stroke(applyBtn2, C.stroke, 1)
		local applyDot = new("Frame", {
			Position = UDim2.fromOffset(12, 11), Size = UDim2.fromOffset(14, 14),
			BackgroundColor3 = selColor(), BorderSizePixel = 0,
		}, applyBtn2)
		applyDot:SetAttribute("NoTheme", true)
		corner(applyDot, 7)
		stroke(applyDot, Color3.new(1, 1, 1), 1, 0.3)
		reg(label(applyBtn2, "", 12, UDim2.fromOffset(36, 0), UDim2.fromOffset(330, 36), C.text, Enum.Font.GothamBold), "applyChanges")
		local chev = holder(applyBtn2, 388, 11, 14, 14)
		for _, rot in ipairs({ 40, -40 }) do
			corner(new("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(rot > 0 and 4.2 or 9.8, 7),
				Size = UDim2.fromOffset(7, 1.8), Rotation = rot, BackgroundColor3 = C.muted, BorderSizePixel = 0,
			}, chev), 1)
		end
		applyBtn2.MouseEnter:Connect(function()
			tween(applyBtn2, 0.15, { BackgroundColor3 = Color3.fromRGB(41, 30, 83) })
			tween(applySt, 0.15, { Color = Color3.fromRGB(117, 111, 152) })
		end)
		applyBtn2.MouseLeave:Connect(function()
			tween(applyBtn2, 0.15, { BackgroundColor3 = C.field })
			tween(applySt, 0.15, { Color = C.stroke })
		end)

		local applyShown = false
		local function showApply(on)
			if on == applyShown then return end
			applyShown = on
			if on then applyPanel.Visible = true end
			tween(palCard, 0.3, { Size = UDim2.fromOffset(440, on and CARD_OPEN_H or CARD_BASE_H) }, Enum.EasingStyle.Quint)
			tween(applyPanel, 0.3, { Size = UDim2.fromOffset(416, on and 36 or 0) }, Enum.EasingStyle.Quint)
			tween(chev, 0.3, { Rotation = on and 180 or 0 })
			if not on then
				task.delay(0.32, function() if not applyShown then applyPanel.Visible = false end end)
			end
		end

		updateSel = function()
			local col = selColor()
			svBase.BackgroundColor3 = Color3.fromHSV(selH, 1, 1)
			svCursor.Position = UDim2.fromOffset(PK_X + selS * PK_W, PK_Y + (1 - selV) * PK_H)
			hueL.Position = UDim2.fromOffset(HB_X - 7, PK_Y + selH * PK_H)
			hueR.Position = UDim2.fromOffset(HB_X + 16, PK_Y + selH * PK_H)
			prevSwatch.BackgroundColor3 = col
			applyDot.BackgroundColor3 = col
			rgbLbl.Text = string.format("RGB  %d, %d, %d", math.floor(col.R * 255 + 0.5), math.floor(col.G * 255 + 0.5), math.floor(col.B * 255 + 0.5))
			hexLbl.Text = toHex(col)
			showApply(not colorClose(col, Palette.applied or lastMenuCol, 0.004))
		end

		applyBtn2.MouseButton1Click:Connect(function()
			local col = selColor()
			Palette.applied = col
			if not Palette.rainbowMenu then
				paintMenu(col, false, true)
				if refreshVisualsUI then refreshVisualsUI() end
			end
			if not Palette.rainbowESP then setEspColor(col, col) end
			showToast(toHex(col), S("toastApplied"))
			updateSel()
		end)
		updateSel()

		---------------------------------------------------------------
		-- 2) RAINBOW ESP / RAINBOW MENU
		---------------------------------------------------------------
		local function toggleRow(order, key, onChange)
			local row = new("Frame", {
				Size = UDim2.fromOffset(440, 40), BackgroundColor3 = C.panel, BorderSizePixel = 0, LayoutOrder = order,
			}, palContainer)
			corner(row, 10)
			stroke(row, C.stroke, 1)
			reg(label(row, "", 12, UDim2.fromOffset(14, 0), UDim2.fromOffset(300, 40), C.text, Enum.Font.GothamMedium), key)
			local cb = new("Frame", {
				AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(1, -36, 0.5, 0),
				Size = UDim2.fromOffset(22, 22), BackgroundColor3 = C.field, BorderSizePixel = 0,
			}, row)
			corner(cb, 7)
			local cbSt = stroke(cb, C.stroke, 1)
			local mark = new("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
				Size = UDim2.fromOffset(18, 18), BackgroundTransparency = 1,
			}, cb)
			Icons.check(mark, C.bg)
			local markScale = new("UIScale", { Scale = 0 }, mark)
			local on = false
			selfPainters[#selfPainters + 1] = function(col)
				if on then cb.BackgroundColor3 = col; cbSt.Color = col end
			end
			local btn = new("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 5 }, row)
			btn.MouseEnter:Connect(function() tween(row, 0.15, { BackgroundColor3 = Color3.fromRGB(36, 25, 72) }) end)
			btn.MouseLeave:Connect(function() tween(row, 0.15, { BackgroundColor3 = C.panel }) end)
			btn.MouseButton1Click:Connect(debounced(function()
				on = not on
				tween(cb, 0.18, { BackgroundColor3 = on and ACCENT or C.field })
				tween(cbSt, 0.18, { Color = on and ACCENT or C.stroke })
				tween(markScale, 0.22, { Scale = on and 1 or 0 }, on and Enum.EasingStyle.Back or Enum.EasingStyle.Quad)
				showOptionToast(S(key), on)
				onChange(on)
			end))
		end

		toggleRow(2, "rainbowEsp", function(on)
			Palette.rainbowESP = on
			if not on then restoreEsp() end
		end)
		toggleRow(3, "rainbowMenu", function(on)
			Palette.rainbowMenu = on
			if on then
				paintMenu(Color3.fromHSV((os.clock() * 0.12) % 1, 0.85, 1), true, true)
			else
				restoreMenu()
			end
		end)

		local rbLast, rbRefresh = 0, 0
		local rbConn
		rbConn = RunService.RenderStepped:Connect(function()
			if not hub or not hub.Parent then rbConn:Disconnect() return end
			if not (Palette.rainbowESP or Palette.rainbowMenu) then return end
			local now = os.clock()
			if now - rbLast < 0.04 then return end
			rbLast = now
			local col = Color3.fromHSV((now * 0.12) % 1, 0.85, 1)
			if Palette.rainbowESP then setEspColor(col, col) end
			if Palette.rainbowMenu then
				paintMenu(col, true, false)
				if now - rbRefresh > 0.5 then
					rbRefresh = now
					if refreshVisualsUI then refreshVisualsUI() end
				end
			end
		end)

		---------------------------------------------------------------
		-- 3) CHANGER LE LOGO (réservé Premium) - sous-catégorie "Logo"
		---------------------------------------------------------------
		local LogoStyles = {
			{ key = "logoOriginal" },
			{ key = "logoGold", base = Color3.fromRGB(255, 200, 40), light = Color3.fromRGB(255, 240, 170) },
			{ key = "logoSilver", base = Color3.fromRGB(190, 195, 210), light = Color3.fromRGB(245, 248, 255) },
			{ key = "logoRuby", base = Color3.fromRGB(225, 30, 60), light = Color3.fromRGB(255, 150, 165) },
			{ key = "logoSapphire", base = Color3.fromRGB(40, 100, 255), light = Color3.fromRGB(150, 190, 255) },
			{ key = "logoEmerald", base = Color3.fromRGB(30, 200, 120), light = Color3.fromRGB(150, 255, 200) },
			{ key = "logoAmethyst", base = Color3.fromRGB(160, 70, 240), light = Color3.fromRGB(215, 170, 255) },
			{ key = "logoNeon", base = Color3.fromRGB(255, 40, 150), light = Color3.fromRGB(255, 160, 215) },
			{ key = "logoIce", base = Color3.fromRGB(70, 210, 255), light = Color3.fromRGB(190, 245, 255) },
		}
		local logoOrig, logoShine = {}, {}
		local function logoSequence(st)
			local W = Color3.new(1, 1, 1)
			return ColorSequence.new({
				ColorSequenceKeypoint.new(0, st.base),
				ColorSequenceKeypoint.new(0.3, st.light),
				ColorSequenceKeypoint.new(0.45, W),
				ColorSequenceKeypoint.new(0.55, W),
				ColorSequenceKeypoint.new(0.7, st.light),
				ColorSequenceKeypoint.new(1, st.base),
			})
		end
		local function styleLogo(h, st)
			local target = h:FindFirstChildOfClass("ImageLabel")
			if not target then
				for _, ch in ipairs(h:GetChildren()) do
					if ch:IsA("TextLabel") and ch:FindFirstChildOfClass("UIGradient") then target = ch end
				end
			end
			if not target then return end
			local grad = target:FindFirstChildOfClass("UIGradient")
			if st.base then
				if not grad then
					grad = new("UIGradient", {}, target)
					grad.Name = "KLogoGrad"
				end
				if not logoOrig[grad] then logoOrig[grad] = { c = grad.Color, r = grad.Rotation, created = (grad.Name == "KLogoGrad") } end
				grad.Color = logoSequence(st)
				grad.Rotation = 20
				logoShine[grad] = true
			elseif grad and logoOrig[grad] then
				local o = logoOrig[grad]
				logoShine[grad] = nil
				if o.created then
					logoOrig[grad] = nil
					grad:Destroy()
				else
					grad.Color = o.c
					grad.Rotation = o.r
					grad.Offset = Vector2.new(0, 0)
				end
			end
		end
		task.spawn(function()
			while hub and hub.Parent do
				for g in pairs(logoShine) do
					if g.Parent then
						g.Offset = Vector2.new(-1, 0)
						tween(g, 1.2, { Offset = Vector2.new(1, 0) }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
					else
						logoShine[g] = nil
					end
				end
				task.wait(2.6)
			end
		end)

		-- Bannière d'erreur (logo en haut à gauche + "Premium Members" brillant)
		local logoErr = new("CanvasGroup", {
			Position = UDim2.fromOffset(0, 50), Size = UDim2.fromOffset(446, 44),
			BackgroundColor3 = Color3.fromRGB(26, 17, 53), BorderSizePixel = 0,
			GroupTransparency = 1, Visible = false, ZIndex = 40,
		}, pgCustom)
		corner(logoErr, 12)
		stroke(logoErr, C.stroke, 1)
		local errLogo = makeLogo(logoErr, 30, UDim2.fromOffset(10, 7))
		errLogo:SetAttribute("NoTheme", true)
		local errRow = new("Frame", { Position = UDim2.fromOffset(48, 0), Size = UDim2.fromOffset(388, 44), BackgroundTransparency = 1 }, logoErr)
		new("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal, SortOrder = Enum.SortOrder.LayoutOrder,
			HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, 4),
		}, errRow)
		new("TextLabel", {
			LayoutOrder = 1, BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 44),
			Text = "This Feature is only for", Font = Enum.Font.GothamMedium, TextSize = 13, TextColor3 = C.text,
		}, errRow)
		local errPremium = new("TextLabel", {
			LayoutOrder = 2, BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 44),
			Text = "Premium Members", Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = Color3.new(1, 1, 1),
		}, errRow)
		applyRankShine(errPremium, rankTheme("premium"))

		local logoErrToken = 0
		local function showPremiumError()
			logoErrToken = logoErrToken + (1)
			local tok = logoErrToken
			logoErr.Visible = true
			logoErr.Position = UDim2.fromOffset(0, 50)
			tween(logoErr, 0.35, { Position = UDim2.fromOffset(0, 68), GroupTransparency = 0 }, Enum.EasingStyle.Back)
			task.delay(3.2, function()
				if logoErrToken ~= tok then return end
				tween(logoErr, 0.25, { Position = UDim2.fromOffset(0, 50), GroupTransparency = 1 })
				task.wait(0.28)
				if logoErrToken == tok then logoErr.Visible = false end
			end)
		end

		-- Carte "Change Logo" avec menu déroulant
		local LOGO_HEAD_H = 56
		local LOGO_LIST_H = 5 * 40 - 6
		local LOGO_OPEN_H = LOGO_HEAD_H + 8 + LOGO_LIST_H + 10
		local logoCard = new("Frame", {
			Size = UDim2.fromOffset(440, LOGO_HEAD_H), BackgroundColor3 = C.panel, BorderSizePixel = 0,
			ClipsDescendants = true, LayoutOrder = 1,
		}, logoScroll)
		corner(logoCard, 10)
		stroke(logoCard, C.stroke, 1)
		reg(label(logoCard, "", 12, UDim2.fromOffset(12, 9), UDim2.fromOffset(230, 18), C.text, Enum.Font.GothamBold), "changeLogo")
		reg(label(logoCard, "", 10, UDim2.fromOffset(12, 29), UDim2.fromOffset(230, 16), C.muted, Enum.Font.Gotham), "changeLogoDesc")

		local ddBtn = new("TextButton", {
			Position = UDim2.fromOffset(246, 12), Size = UDim2.fromOffset(182, 32),
			BackgroundColor3 = C.field, Text = "", AutoButtonColor = false,
		}, logoCard)
		corner(ddBtn, 8)
		local ddSt = stroke(ddBtn, C.stroke, 1)
		local ddLogo = makeLogo(ddBtn, 22, UDim2.fromOffset(8, 5))
		ddLogo:SetAttribute("NoTheme", true)
		local ddName = label(ddBtn, "", 11, UDim2.fromOffset(38, 0), UDim2.fromOffset(112, 32), C.text, Enum.Font.GothamMedium)
		ddName.TextTruncate = Enum.TextTruncate.AtEnd
		local ddChev = holder(ddBtn, 158, 9, 14, 14)
		for _, rot in ipairs({ 40, -40 }) do
			corner(new("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(rot > 0 and 4.2 or 9.8, 7),
				Size = UDim2.fromOffset(7, 1.8), Rotation = rot, BackgroundColor3 = C.muted, BorderSizePixel = 0,
			}, ddChev), 1)
		end
		ddBtn.MouseEnter:Connect(function() tween(ddSt, 0.15, { Color = Color3.fromRGB(117, 111, 152) }) end)
		ddBtn.MouseLeave:Connect(function() tween(ddSt, 0.15, { Color = C.stroke }) end)

		local logoList = new("Frame", {
			Position = UDim2.fromOffset(12, LOGO_HEAD_H + 8), Size = UDim2.fromOffset(416, LOGO_LIST_H), BackgroundTransparency = 1,
		}, logoCard)
		local currentLogo = LogoStyles[1]
		local logoCells = {}
		local function refreshLogoCells()
			for _, c in ipairs(logoCells) do
				local sel = (c.style == currentLogo)
				tween(c.st, 0.15, { Color = sel and ACCENT or C.stroke, Thickness = sel and 1.5 or 1 })
			end
			ddName.Text = S(currentLogo.key)
		end
		onLang[#onLang + 1] = function() ddName.Text = S(currentLogo.key) end
		selfPainters[#selfPainters + 1] = function(col)
			for _, c in ipairs(logoCells) do
				if c.style == currentLogo then c.st.Color = col end
			end
		end
		local logoOpen = false
		local function setLogoList(open)
			logoOpen = open
			tween(logoCard, 0.3, { Size = UDim2.fromOffset(440, open and LOGO_OPEN_H or LOGO_HEAD_H) }, Enum.EasingStyle.Quint)
			tween(ddChev, 0.3, { Rotation = open and 180 or 0 })
		end
		for i, st in ipairs(LogoStyles) do
			local colI, rowI = (i - 1) % 2, math.floor((i - 1) / 2)
			local cell = new("TextButton", {
				Position = UDim2.fromOffset(colI * 212, rowI * 40), Size = UDim2.fromOffset(204, 34),
				BackgroundColor3 = C.field, Text = "", AutoButtonColor = false,
			}, logoList)
			corner(cell, 8)
			local cst = stroke(cell, C.stroke, 1)
			local lg = makeLogo(cell, 24, UDim2.fromOffset(8, 5))
			lg:SetAttribute("NoTheme", true)
			styleLogo(lg, st)
			local nl = reg(label(cell, "", 12, UDim2.fromOffset(42, 0), UDim2.fromOffset(156, 34), C.text, Enum.Font.GothamMedium), st.key)
			nl.TextTruncate = Enum.TextTruncate.AtEnd
			logoCells[#logoCells + 1] = { style = st, st = cst }
			cell.MouseEnter:Connect(function() tween(cell, 0.15, { BackgroundColor3 = Color3.fromRGB(41, 30, 83) }) end)
			cell.MouseLeave:Connect(function() tween(cell, 0.15, { BackgroundColor3 = C.field }) end)
			cell.MouseButton1Click:Connect(function()
				if not isPremiumRank then showPremiumError() return end
				currentLogo = st
				styleLogo(hubLogo, st)
				styleLogo(ddLogo, st)
				applyKLogoStyle(st)
				refreshLogoCells()
				showToast(S(st.key), S("toastApplied"))
				setLogoList(false)
			end)
		end
		refreshLogoCells()
		ddBtn.MouseButton1Click:Connect(function()
			if not isPremiumRank then
				showPremiumError()
				return
			end
			setLogoList(not logoOpen)
		end)
	end

	local function visualsPage()
		local V = Settings.Visuals
		local pgF = new("Frame", {
			Position = UDim2.fromOffset(180, 72), Size = UDim2.fromOffset(446, 310),
			BackgroundTransparency = 1, Visible = false,
		}, hub)
		pages[#pages + 1] = pgF
		reg(label(pgF, "", 20, UDim2.fromOffset(0, 0), UDim2.fromOffset(300, 28), C.text, CAT_FONT), "catVisuals")
		local subPagesV = {}
		makeSubTabs(pgF, { "subGeneral", "subAdvanced", "subFilter" }, function(idx)
			for i, p in ipairs(subPagesV) do p.Visible = (i == idx) end
		end)
		local pgGeneral = new("Frame", {
			Position = UDim2.fromOffset(0, 68), Size = UDim2.fromOffset(446, 242), BackgroundTransparency = 1, Visible = true,
		}, pgF)
		subPagesV[1] = pgGeneral
		local function card(parent, x, w, h)
			local f = new("Frame", {
				Position = UDim2.fromOffset(x, 0), Size = UDim2.fromOffset(w, h),
				BackgroundColor3 = C.panel, BorderSizePixel = 0, ClipsDescendants = true,
			}, parent)
			corner(f, 10)
			stroke(f, C.stroke, 1)
			return f
		end
		local setCard = card(pgGeneral, 0, 226, 242)
		local preCard = card(pgGeneral, 238, 208, 242)
		reg(label(setCard, "", 13, UDim2.fromOffset(14, 8), UDim2.fromOffset(160, 20), C.text, CAT_FONT), "settingsTitle")
		Icons.previewSymbol(preCard, 14, 11, ACCENT)
		reg(label(preCard, "", 13, UDim2.fromOffset(36, 8), UDim2.fromOffset(170, 20), C.text, CAT_FONT), "previewTitle")
		local opts = {
			{ "enable", "optEnable" }, { "boxes", "optBoxes" }, { "snaplines", "optSnaplines" },
			{ "skeleton", "optSkeleton" }, { "names", "optNames" }, { "distance", "optDistance" }, { "health", "optHealth" },
			{ "armor", "optArmor" }, { "weapon", "optWeapon" }, { "count", "optCount" },
		}
		local ROW_H, RH = 34, 30
		local scroll = new("ScrollingFrame", {
			Position = UDim2.fromOffset(0, 34), Size = UDim2.fromOffset(226, 202),
			BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2,
			ScrollBarImageColor3 = Color3.fromRGB(86, 82, 114), AutomaticCanvasSize = Enum.AutomaticSize.Y,
			CanvasSize = UDim2.fromOffset(0, 0), ScrollingDirection = Enum.ScrollingDirection.Y,
		}, setCard)
		local BW, BH = 208, 208
		local body = new("Frame", {
			Position = UDim2.fromOffset(0, 30), Size = UDim2.fromOffset(BW, BH),
			BackgroundColor3 = Color3.fromRGB(18, 10, 37), BackgroundTransparency = 0.25, BorderSizePixel = 0, ClipsDescendants = true,
		}, preCard)
		corner(body, 8)
		local vp = new("ViewportFrame", {
			Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0,
			Ambient = Color3.fromRGB(220, 220, 230), LightColor = Color3.fromRGB(255, 255, 255),
			LightDirection = Vector3.new(0.3, -0.5, -1),
		}, body)
		local function projectVF(cam, worldPos, W, H)
			local lp = cam.CFrame:PointToObjectSpace(worldPos)
			if lp.Z >= 0 then return 0, 0, false end
			local t = math.tan(math.rad(cam.FieldOfView / 2))
			local x = W / 2 + (lp.X / (-lp.Z * t)) * (H / 2)
			local y = H / 2 - (lp.Y / (-lp.Z * t)) * (H / 2)
			return x, y, true
		end
		local function buildModel()
			-- Personnage Roblox basique construit pièce par pièce (noms R15 pour le squelette)
			local model = Instance.new("Model")
			local function part(name, size, pos, col)
				local p = Instance.new("Part")
				p.Name = name; p.Size = size; p.Position = pos; p.Color = col
				p.Material = Enum.Material.Plastic
				p.TopSurface = Enum.SurfaceType.Smooth; p.BottomSurface = Enum.SurfaceType.Smooth
				p.Parent = model
				return p
			end
			-- Personnage Roblox basique : peau claire, t-shirt noir Zeno, jean foncé, chaussures noires
			local skin = Color3.fromRGB(234, 184, 146)
			local shirt = Color3.fromRGB(22, 14, 45)
			local pants = Color3.fromRGB(45, 55, 85)
			local shoes = Color3.fromRGB(27, 18, 55)
			local head = part("Head", Vector3.new(1.2, 1.2, 1.2), Vector3.new(0, 4.85, 0), skin)
			local hm = Instance.new("SpecialMesh")
			hm.MeshType = Enum.MeshType.Head
			hm.Scale = Vector3.new(1.25, 1.25, 1.25)
			hm.Parent = head
			local face = Instance.new("Decal")
			face.Name = "face"
			face.Texture = "rbxasset://textures/face.png"
			face.Face = Enum.NormalId.Front
			face.Parent = head
			part("UpperTorso", Vector3.new(2, 1.6, 1), Vector3.new(0, 3.4, 0), shirt)
			-- Impression du t-shirt (devant = -Z, face à la caméra) : logo Zeno + titre en petits pixels 3D
			local logoP = part("ShirtLogo", Vector3.new(0.85, 0.85, 0.01), Vector3.new(0, 3.72, -0.505), shirt)
			local logoD = Instance.new("Decal")
			if LogoAsset then
				logoD.Texture = LogoAsset
				logoD.Face = Enum.NormalId.Front
				logoD.Parent = logoP
			else
				logoD:Destroy()
			end
			local GLYPHS = {
				K = { "101", "101", "110", "101", "101" }, R = { "110", "101", "110", "101", "101" },
				Y = { "101", "101", "010", "010", "010" }, P = { "110", "101", "110", "100", "100" },
				T = { "111", "010", "010", "010", "010" }, O = { "111", "101", "101", "101", "111" },
				N = { "101", "111", "111", "101", "101" },
				Z = { "111", "001", "010", "100", "111" }, E = { "111", "100", "110", "100", "111" },
			}
			local TITLE, PX = "ZENO", 0.06
			local totalW = (#TITLE * 3 + (#TITLE - 1)) * PX
			local col0 = 0
			for ci = 1, #TITLE do
				local g = GLYPHS[TITLE:sub(ci, ci)]
				for r = 1, 5 do
					for c = 1, 3 do
						if g[r]:sub(c, c) == "1" then
							local cx = col0 + (c - 1)
							part("ShirtText", Vector3.new(PX, PX, 0.02), Vector3.new(totalW / 2 - (cx + 0.5) * PX, 3.15 - (r - 0.5) * PX, -0.511), Color3.fromRGB(255, 255, 255))
						end
					end
				end
				col0 = col0 + 4
			end
			part("LowerTorso", Vector3.new(2, 0.4, 1), Vector3.new(0, 2.4, 0), shirt)
			for _, s2 in ipairs({ { "Left", -1.5 }, { "Right", 1.5 } }) do
				local n, x = s2[1], s2[2]
				local lx = x / 3
				part(n .. "UpperArm", Vector3.new(1, 0.9, 1), Vector3.new(x, 3.75, 0), shirt)
				part(n .. "LowerArm", Vector3.new(1, 0.8, 1), Vector3.new(x, 2.9, 0), skin)
				part(n .. "Hand", Vector3.new(1, 0.3, 1), Vector3.new(x, 2.35, 0), skin)
				part(n .. "UpperLeg", Vector3.new(1, 0.95, 1), Vector3.new(lx, 1.725, 0), pants)
				part(n .. "LowerLeg", Vector3.new(1, 0.95, 1), Vector3.new(lx, 0.775, 0), pants)
				part(n .. "Foot", Vector3.new(1, 0.3, 1), Vector3.new(lx, 0.15, 0), shoes)
			end
			local primary = model.PrimaryPart or model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("UpperTorso") or model:FindFirstChild("Torso")
			if primary then model.PrimaryPart = primary end
			for _, d in ipairs(model:GetDescendants()) do if d:IsA("BasePart") then d.Anchored = true; d.CanCollide = false end end
			return model
		end
		local model = buildModel()
		model.Parent = vp
		task.spawn(function()
			pcall(function() game:GetService("ContentProvider"):PreloadAsync(model:GetDescendants()) end)
		end)
		model:PivotTo(CFrame.new(0, 0, 0))
		local cf, size = model:GetBoundingBox()
		local FIT, CYFRAC = 0.54, 0.47
		local dist = size.Y / (FIT * 2 * math.tan(math.rad(20)))
		local aim = cf.Position - Vector3.new(0, (0.5 - CYFRAC) * (size.Y / FIT), 0)
		local cam = Instance.new("Camera")
		cam.FieldOfView = 40
		cam.CFrame = CFrame.lookAt(aim + Vector3.new(0, 0, -dist), aim)
		cam.Parent = vp
		vp.CurrentCamera = cam
		-- Rotation autour du centre de la boîte englobante : le modèle reste centré et aligné avec le squelette
		local function place(a) model:PivotTo(CFrame.new(cf.Position) * CFrame.Angles(0, a, 0) * CFrame.new(-cf.Position)) end
		place(0)
		local BOXH = BH * FIT
		local BOXW = BOXH * 0.6
		local CXb, CYb = BW / 2, BH * CYFRAC
		local bx0, by0 = CXb - BOXW / 2, CYb - BOXH / 2
		local bx1, by1 = bx0 + BOXW, by0 + BOXH
		local function group()
			return new("CanvasGroup", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, GroupTransparency = 1 }, body)
		end
		local gSnap, gSkel, gBox, gName, gHealth, gArmor, gWeapon, gCount, gDist =
			group(), group(), group(), group(), group(), group(), group(), group(), group()
		-- Ces éléments d'aperçu ne doivent PAS changer avec la couleur du menu (seulement avec la couleur ESP)
		gSkel:SetAttribute("NoTheme", true)
		gSnap:SetAttribute("NoTheme", true)
		gBox:SetAttribute("NoTheme", true)
		gName:SetAttribute("NoTheme", true)
		local snapCol = Color3.fromRGB(255, 255, 255)
		local snapItems = { Bottom = {}, Top = {} }
		snapItems.Bottom[1] = mkLine(gSnap, snapCol)
		setLine(snapItems.Bottom[1], BW / 2, BH, CXb, by1, 1.5)
		snapItems.Bottom[2] = fillDot(gSnap, CXb - 2.5, by1 - 2.5, 5, snapCol)
		snapItems.Top[1] = mkLine(gSnap, snapCol)
		setLine(snapItems.Top[1], BW / 2, 0, CXb, by0, 1.5)
		snapItems.Top[2] = fillDot(gSnap, CXb - 2.5, by0 - 2.5, 5, snapCol)
		for _, pos in ipairs({ "Bottom", "Top" }) do
			for _, it in ipairs(snapItems[pos]) do
				PreviewMain[#PreviewMain + 1] = { inst = it, prop = "BackgroundColor3" }
			end
		end
		local distLbl = new("TextLabel", {
			BackgroundTransparency = 1, Position = UDim2.fromOffset(CXb - 70, by1 + 6), Size = UDim2.fromOffset(140, 14),
			Text = "24m", Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = Color3.fromRGB(220, 220, 230),
			TextStrokeTransparency = 0.55, TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 3,
		}, gDist)
		local distBgPrev = new("Frame", { BackgroundColor3 = Color3.fromRGB(16, 9, 33), BackgroundTransparency = 0.35, BorderSizePixel = 0, ZIndex = 2 }, gDist)
		corner(distBgPrev, 3)
		local skelCol = Color3.new(1, 1, 1)
		local previewHeadCircle = new("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(12, 12),
			BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false,
		}, gSkel)
		corner(previewHeadCircle, 100)
		PreviewSkel[#PreviewSkel + 1] = { inst = stroke(previewHeadCircle, skelCol, 1.5), prop = "Color" }
		local previewBones, previewBoneShadows = {}, {}
		for i = 1, #SKELETON_BONES do
			local b, sh = mkBone(gSkel, skelCol)
			previewBones[i] = b
			PreviewSkel[#PreviewSkel + 1] = { inst = b, prop = "BackgroundColor3" }
			previewBoneShadows[i] = sh
		end
		-- Boîte d'aperçu : même style en coins que la vraie boîte ESP
		local pvCorners = {}
		do
			local cl = math.clamp(math.min(BOXW, BOXH) * 0.28, 4, 40)
			local th = 2
			local pvSegs = {
				{ bx0, by0, cl, th }, { bx0, by0, th, cl },
				{ bx1 - cl, by0, cl, th }, { bx1 - th, by0, th, cl },
				{ bx0, by1 - th, cl, th }, { bx0, by1 - cl, th, cl },
				{ bx1 - cl, by1 - th, cl, th }, { bx1 - th, by1 - cl, th, cl },
			}
			for _, sg in ipairs(pvSegs) do
				local f = new("Frame", {
					Position = UDim2.fromOffset(sg[1], sg[2]), Size = UDim2.fromOffset(sg[3], sg[4]),
					BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0,
				}, gBox)
				PreviewMain[#PreviewMain + 1] = { inst = f, prop = "BackgroundColor3" }
				pvCorners[#pvCorners + 1] = f
			end
		end
		local nameLblPrev = new("TextLabel", {
			BackgroundTransparency = 1, Position = UDim2.fromOffset(CXb - 70, by0 - 17), Size = UDim2.fromOffset(140, 14),
			Text = player.DisplayName, Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = Color3.new(1, 1, 1),
			TextStrokeTransparency = 0.55, TextXAlignment = Enum.TextXAlignment.Center,
		}, gName)
		local nameBgPrev = new("Frame", { BackgroundColor3 = Color3.fromRGB(16, 9, 33), BackgroundTransparency = 0.35, BorderSizePixel = 0, ZIndex = 1 }, gName)
		corner(nameBgPrev, 3)
		nameLblPrev.ZIndex = 2
		PreviewMain[#PreviewMain + 1] = { inst = nameLblPrev, prop = "TextColor3" }
		local hBar = new("Frame", {
			Position = UDim2.fromOffset(bx0 - 7, by0), Size = UDim2.fromOffset(4, BOXH),
			BackgroundColor3 = Color3.fromRGB(31, 21, 63), BorderSizePixel = 0,
		}, gHealth)
		corner(hBar, 2)
		local hClip = new("Frame", {
			AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1, ClipsDescendants = true,
		}, hBar)
		local hFill = new("Frame", {
			AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.fromOffset(4, BOXH),
			BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0,
		}, hClip)
		corner(hFill, 2)
		new("UIGradient", {
			Rotation = 90,
			Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(70, 230, 110)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(240, 210, 70)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(240, 70, 70)),
			}),
		}, hFill)
		local hNum = new("TextLabel", {
			AnchorPoint = Vector2.new(1, 0.5), Size = UDim2.fromOffset(26, 12), BackgroundTransparency = 1, Text = "100",
			Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = Color3.fromRGB(110, 231, 140), TextXAlignment = Enum.TextXAlignment.Right,
			TextStrokeTransparency = 0.5,
		}, gHealth)
		local aBar = new("Frame", {
			Position = UDim2.fromOffset(bx0 - 13, by0), Size = UDim2.fromOffset(4, BOXH),
			BackgroundColor3 = Color3.fromRGB(31, 21, 63), BorderSizePixel = 0,
		}, gArmor)
		corner(aBar, 2)
		local aClip = new("Frame", {
			AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1, ClipsDescendants = true,
		}, aBar)
		local aFill = new("Frame", {
			AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.fromOffset(4, BOXH),
			BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0,
		}, aClip)
		corner(aFill, 2)
		new("UIGradient", {
			Rotation = 90,
			Color = ColorSequence.new(Color3.fromRGB(120, 190, 255), Color3.fromRGB(60, 100, 230)),
		}, aFill)
		local aNum = new("TextLabel", {
			AnchorPoint = Vector2.new(1, 0.5), Size = UDim2.fromOffset(26, 12), BackgroundTransparency = 1, Text = "75",
			Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = Color3.fromRGB(130, 190, 255), TextXAlignment = Enum.TextXAlignment.Right,
			TextStrokeTransparency = 0.5,
		}, gArmor)
		local weaponLbl = new("TextLabel", {
			BackgroundTransparency = 1, Position = UDim2.fromOffset(CXb - 70, by1 + 6), Size = UDim2.fromOffset(140, 14),
			Text = "AK-47", Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = Color3.fromRGB(255, 230, 180),
			TextStrokeTransparency = 0.55, TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 3,
		}, gWeapon)
		local weapBgPrev = new("Frame", { BackgroundColor3 = Color3.fromRGB(16, 9, 33), BackgroundTransparency = 0.35, BorderSizePixel = 0, ZIndex = 2 }, gWeapon)
		corner(weapBgPrev, 3)
		local countBox = new("Frame", {
			Position = UDim2.fromOffset(6, 6), Size = UDim2.fromOffset(84, 20),
			BackgroundColor3 = C.bg, BackgroundTransparency = 0.15, BorderSizePixel = 0,
		}, gCount)
		corner(countBox, 6)
		stroke(countBox, C.stroke, 1)
		local countLbl = new("TextLabel", {
			BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Font = Enum.Font.GothamMedium,
			TextSize = 11, TextColor3 = C.text, Text = "", TextXAlignment = Enum.TextXAlignment.Center,
		}, countBox)
		local function updateCount() countLbl.Text = S("playersLbl") .. ": " .. #Players:GetPlayers() end
		updateCount()
		onLang[#onLang + 1] = updateCount
		local groups = {
			boxes = gBox, snaplines = gSnap, skeleton = gSkel, names = gName, distance = gDist,
			health = gHealth, armor = gArmor, weapon = gWeapon, count = gCount,
		}
		local rows = {}
		local render
		render = function()
			for pos, items in pairs(snapItems) do
				for _, it in ipairs(items) do it.Visible = (V.snapPos == pos) end
			end
			for k, g in pairs(groups) do
				local on = V.enable and V[k]
				tween(g, 0.2, { GroupTransparency = on and 0 or 1 })
			end
			for k, r in pairs(rows) do
				r.set(V[k])
				if k ~= "enable" then tween(r.lbl, 0.15, { TextColor3 = V.enable and C.text or C.muted }) end
			end
		end
		local refreshFilterUI = function() end
		local syncMaxDistUI = function() end
		refreshVisualsUI = function()
			render()
			if refreshDD then refreshDD() end
			if refreshAdminUI then refreshAdminUI() end
			syncMaxDistUI()
			refreshFilterUI()
		end
		local BOX_OFF = Color3.fromRGB(28, 19, 56)
		-- contour inactif = C.stroke (suit la couleur du menu)
		for idx, o in ipairs(opts) do
			local k, tk = o[1], o[2]
			-- Chaque option est une petite carte arrondie avec une barre d'accent quand elle est active
			local row = new("Frame", {
				Position = UDim2.fromOffset(8, (idx - 1) * ROW_H + 4), Size = UDim2.fromOffset(208, RH),
				BackgroundColor3 = Color3.fromRGB(33, 23, 67), BackgroundTransparency = 0.3, BorderSizePixel = 0,
			}, scroll)
			corner(row, 8)
			stroke(row, C.stroke, 1, 0.5)
			local accBar = new("Frame", {
				Position = UDim2.fromOffset(0, 7), Size = UDim2.fromOffset(3, RH - 14),
				BackgroundColor3 = ACCENT, BackgroundTransparency = 1, BorderSizePixel = 0,
			}, row)
			corner(accBar, 2)
			local cbox = new("Frame", {
				AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 12, 0.5, 0),
				Size = UDim2.fromOffset(20, 20), BackgroundColor3 = BOX_OFF, BorderSizePixel = 0,
			}, row)
			corner(cbox, 6)
			local cboxSt = stroke(cbox, C.stroke, 1)
			local mark = new("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
				Size = UDim2.fromOffset(18, 18), BackgroundTransparency = 1,
			}, cbox)
			Icons.check(mark, C.bg)
			local markScale = new("UIScale", { Scale = 0 }, mark)
			if k == "snaplines" then
				row.ZIndex = 20
				local ddBtn = new("TextButton", {
					AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -8, 0.5, 0),
					Size = UDim2.fromOffset(56, 22), BackgroundColor3 = C.field, Text = "",
					AutoButtonColor = false, ZIndex = 8,
				}, row)
				corner(ddBtn, 6)
				local ddSt = stroke(ddBtn, C.stroke, 1)
				local ddLbl = label(ddBtn, "", 10, UDim2.fromOffset(8, 0), UDim2.fromOffset(36, 22), C.text, Enum.Font.GothamMedium)
				ddLbl.ZIndex = 9
				for _, rot in ipairs({ 40, -40 }) do
					corner(new("Frame", {
						AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(rot > 0 and 44.2 or 47.8, 11.5),
						Size = UDim2.fromOffset(5, 1.6), Rotation = rot, BackgroundColor3 = C.muted,
						BorderSizePixel = 0, ZIndex = 9,
					}, ddBtn), 1)
				end
				local ddList = new("Frame", {
					Position = UDim2.fromOffset(208 - 8 - 56, RH / 2 + 14), Size = UDim2.fromOffset(56, 50),
					BackgroundColor3 = C.field, BorderSizePixel = 0, Visible = false, ZIndex = 15,
				}, row)
				corner(ddList, 6)
				stroke(ddList, C.stroke, 1)
				local ddOpts = {}
				for n, pos in ipairs({ "Top", "Bottom" }) do
					local ob = new("TextButton", {
						Position = UDim2.fromOffset(2, 2 + (n - 1) * 23), Size = UDim2.fromOffset(52, 22),
						BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 1, Text = "",
						AutoButtonColor = false, ZIndex = 16,
					}, ddList)
					corner(ob, 5)
					local ol = label(ob, "", 10, UDim2.fromOffset(8, 0), UDim2.fromOffset(40, 22), C.text, Enum.Font.GothamMedium)
					ol.ZIndex = 17
					ddOpts[pos] = { ob = ob, ol = ol }
					ob.MouseEnter:Connect(function() ob.BackgroundTransparency = 0.88 end)
					ob.MouseLeave:Connect(function() ob.BackgroundTransparency = 1 end)
					ob.MouseButton1Click:Connect(function()
						V.snapPos = pos
						ddList.Visible = false
						refreshDD()
						render()
					end)
				end
				refreshDD = function()
					ddLbl.Text = S(V.snapPos == "Top" and "snapTop" or "snapBottom")
					for pos, o in pairs(ddOpts) do
						o.ol.Text = S(pos == "Top" and "snapTop" or "snapBottom")
						o.ol.TextColor3 = (V.snapPos == pos) and C.text or C.muted
					end
				end
				refreshDD()
				onLang[#onLang + 1] = refreshDD
				ddBtn.MouseEnter:Connect(function() tween(ddSt, 0.15, { Color = Color3.fromRGB(117, 111, 152) }) end)
				ddBtn.MouseLeave:Connect(function() tween(ddSt, 0.15, { Color = C.stroke }) end)
				ddBtn.MouseButton1Click:Connect(function() ddList.Visible = not ddList.Visible end)
			end
			local lbl = reg(label(row, "", 12, UDim2.fromOffset(40, 0), UDim2.fromOffset((k == "snaplines") and 100 or 160, RH), C.text, Enum.Font.GothamMedium), tk)
			lbl.TextTruncate = Enum.TextTruncate.AtEnd
			local btn = new("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 5 }, row)
			btn.MouseEnter:Connect(function()
				tween(row, 0.15, { BackgroundTransparency = 0, BackgroundColor3 = Color3.fromRGB(40, 29, 81) })
				if not V[k] then tween(cboxSt, 0.15, { Color = Color3.fromRGB(107, 103, 141) }) end
			end)
			btn.MouseLeave:Connect(function()
				tween(row, 0.15, { BackgroundTransparency = 0.3, BackgroundColor3 = Color3.fromRGB(33, 23, 67) })
				if not V[k] then tween(cboxSt, 0.15, { Color = C.stroke }) end
			end)
			rows[k] = {
				lbl = lbl,
				set = function(on)
					tween(cbox, 0.18, { BackgroundColor3 = on and ACCENT or BOX_OFF })
					tween(cboxSt, 0.18, { Color = on and ACCENT or C.stroke })
					tween(accBar, 0.18, { BackgroundTransparency = on and 0 or 1, BackgroundColor3 = ACCENT })
					tween(markScale, 0.22, { Scale = on and 1 or 0 }, on and Enum.EasingStyle.Back or Enum.EasingStyle.Quad)
				end,
			}
			btn.MouseButton1Click:Connect(function() V[k] = not V[k]; render(); showOptionToast(S(tk), V[k]) end)
		end
		render()
		local pgAdvanced = new("Frame", {
			Position = UDim2.fromOffset(0, 68), Size = UDim2.fromOffset(446, 242), BackgroundTransparency = 1, Visible = false,
		}, pgF)
		subPagesV[2] = pgAdvanced
		
		local secTitle = reg(label(pgAdvanced, "", 11, UDim2.fromOffset(0, 0), UDim2.fromOffset(446, 16), C.muted, Enum.Font.GothamBold), "secSystemCat")
		secTitle.TextSize = 10
		secTitle.TextColor3 = C.muted
		Icons.fadeLine(pgAdvanced, 0, 17, 446)
		
		local advCard = new("Frame", {
			Position = UDim2.fromOffset(0, 22), Size = UDim2.fromOffset(446, 64),
			BackgroundColor3 = C.panel, BorderSizePixel = 0,
		}, pgAdvanced)
		corner(advCard, 10)
		stroke(advCard, C.stroke, 1)
		reg(label(advCard, "", 12, UDim2.fromOffset(48, 11), UDim2.fromOffset(380, 18), C.text, Enum.Font.GothamBold), "adminAlertTitle")
		reg(label(advCard, "", 10, UDim2.fromOffset(48, 33), UDim2.fromOffset(380, 22), C.muted, Enum.Font.Gotham), "adminAlertDesc")
		local advCbox = new("Frame", {
			AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 14, 0.5, 0),
			Size = UDim2.fromOffset(22, 22), BackgroundColor3 = V.adminAlert and ACCENT or BOX_OFF, BorderSizePixel = 0,
		}, advCard)
		corner(advCbox, 6)
		local advCboxSt = stroke(advCbox, V.adminAlert and ACCENT or C.stroke, 1)
		local advMark = new("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(18, 18), BackgroundTransparency = 1,
		}, advCbox)
		Icons.check(advMark, C.bg)
		local advMarkScale = new("UIScale", { Scale = V.adminAlert and 1 or 0 }, advMark)
		refreshAdminUI = function()
			local on = V.adminAlert
			tween(advCbox, 0.18, { BackgroundColor3 = on and ACCENT or BOX_OFF })
			tween(advCboxSt, 0.18, { Color = on and ACCENT or C.stroke })
			tween(advMarkScale, 0.22, { Scale = on and 1 or 0 }, on and Enum.EasingStyle.Back or Enum.EasingStyle.Quad)
		end
		local advBtn = new("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 5 }, advCard)
		advBtn.MouseEnter:Connect(function() if not V.adminAlert then tween(advCboxSt, 0.15, { Color = Color3.fromRGB(107, 103, 141) }) end end)
		advBtn.MouseLeave:Connect(function() if not V.adminAlert then tween(advCboxSt, 0.15, { Color = C.stroke }) end end)
		advBtn.MouseButton1Click:Connect(debounced(function()
			V.adminAlert = not V.adminAlert
			refreshAdminUI()
			showOptionToast(S("adminAlertTitle"), V.adminAlert)
		end))

		local espTitle = reg(label(pgAdvanced, "", 11, UDim2.fromOffset(0, 96), UDim2.fromOffset(446, 16), C.muted, Enum.Font.GothamBold), "advancedEspCat")
		espTitle.TextSize = 10
		espTitle.TextColor3 = C.muted
		Icons.fadeLine(pgAdvanced, 0, 113, 446)

		local sliderCard = new("Frame", {
			Position = UDim2.fromOffset(0, 118), Size = UDim2.fromOffset(446, 52),
			BackgroundColor3 = C.panel, BorderSizePixel = 0,
		}, pgAdvanced)
		corner(sliderCard, 10)
		stroke(sliderCard, C.stroke, 1)
		local espBar = barSlider(sliderCard, 10, 10, 426, 32, "espMaxDist", 0, 1000, 10,
			function(v) return v .. " m" end,
			function() return V.maxDistance end,
			function(v) V.maxDistance = v end)
		syncMaxDistUI = function() espBar.show(math.clamp(V.maxDistance, 0, 1000), true) end

		---------------------------------------------------------------
		-- SOUS-ONGLET FILTER : "Dessiner X" (couleur au choix) / "Cacher X"
		---------------------------------------------------------------
		local FS = Settings.Filter
		local pgFilter = new("Frame", {
			Position = UDim2.fromOffset(0, 68), Size = UDim2.fromOffset(446, 242), BackgroundTransparency = 1, Visible = false,
		}, pgF)
		subPagesV[3] = pgFilter
		local fScroll = new("ScrollingFrame", {
			Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2,
			ScrollBarImageColor3 = Color3.fromRGB(86, 82, 114), AutomaticCanvasSize = Enum.AutomaticSize.Y,
			CanvasSize = UDim2.fromOffset(0, 0), ScrollingDirection = Enum.ScrollingDirection.Y,
		}, pgFilter)
		local FROW_H, FRH = 32, 28
		local fRows = {}
		local openPicker

		local function filterRow(x, w, idx, kind, key)
			local store = (kind == "draw") and FS.draw or FS.hide
			local row = new("Frame", {
				Position = UDim2.fromOffset(x, (idx - 1) * FROW_H + 4), Size = UDim2.fromOffset(w, FRH),
				BackgroundColor3 = Color3.fromRGB(33, 23, 67), BackgroundTransparency = 0.3, BorderSizePixel = 0,
			}, fScroll)
			corner(row, 8)
			stroke(row, C.stroke, 1, 0.5)
			local accBar = new("Frame", {
				Position = UDim2.fromOffset(0, 7), Size = UDim2.fromOffset(3, FRH - 14),
				BackgroundColor3 = ACCENT, BackgroundTransparency = 1, BorderSizePixel = 0,
			}, row)
			corner(accBar, 2)
			local cbox = new("Frame", {
				AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 12, 0.5, 0),
				Size = UDim2.fromOffset(20, 20), BackgroundColor3 = BOX_OFF, BorderSizePixel = 0,
			}, row)
			corner(cbox, 6)
			local cboxSt = stroke(cbox, C.stroke, 1)
			local mark = new("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
				Size = UDim2.fromOffset(18, 18), BackgroundTransparency = 1,
			}, cbox)
			Icons.check(mark, C.bg)
			local markScale = new("UIScale", { Scale = 0 }, mark)
			local lbl = label(row, "", 12, UDim2.fromOffset(40, 0), UDim2.fromOffset(w - 40 - ((kind == "draw") and 36 or 8), FRH), C.text, Enum.Font.GothamMedium)
			lbl.TextTruncate = Enum.TextTruncate.AtEnd
			local function setText()
				lbl.Text = S((kind == "draw") and "filterDraw" or "filterHide") .. " " .. S(FILTER_LANG[key])
			end
			setText()
			onLang[#onLang + 1] = setText
			local btn = new("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 5 }, row)
			btn.MouseEnter:Connect(function()
				tween(row, 0.15, { BackgroundTransparency = 0, BackgroundColor3 = Color3.fromRGB(40, 29, 81) })
				if not store[key] then tween(cboxSt, 0.15, { Color = Color3.fromRGB(107, 103, 141) }) end
			end)
			btn.MouseLeave:Connect(function()
				tween(row, 0.15, { BackgroundTransparency = 0.3, BackgroundColor3 = Color3.fromRGB(33, 23, 67) })
				if not store[key] then tween(cboxSt, 0.15, { Color = C.stroke }) end
			end)
			local r = {}
			r.set = function()
				local on = store[key]
				tween(cbox, 0.18, { BackgroundColor3 = on and ACCENT or BOX_OFF })
				tween(cboxSt, 0.18, { Color = on and ACCENT or C.stroke })
				tween(accBar, 0.18, { BackgroundTransparency = on and 0 or 1, BackgroundColor3 = ACCENT })
				tween(markScale, 0.22, { Scale = on and 1 or 0 }, on and Enum.EasingStyle.Back or Enum.EasingStyle.Quad)
			end
			btn.MouseButton1Click:Connect(function()
				store[key] = not store[key]
				if store[key] then
					local other = (kind == "draw") and FS.hide or FS.draw
					other[key] = false
				end
				refreshFilterUI()
				showOptionToast(lbl.Text, store[key])
			end)
			if kind == "draw" then
				-- Pastille de couleur (non recolorée par le thème) : ouvre le sélecteur de couleur
				local swHold = new("Frame", {
					AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -8, 0.5, 0),
					Size = UDim2.fromOffset(22, 22), BackgroundTransparency = 1, ZIndex = 6,
				}, row)
				swHold:SetAttribute("NoTheme", true)
				local sw
				if IconAssets.bucket then
					sw = new("ImageButton", {
						Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Image = IconAssets.bucket,
						ImageColor3 = FS.colors[key], ScaleType = Enum.ScaleType.Fit, AutoButtonColor = false, ZIndex = 6,
					}, swHold)
					r.setColor = function(col) sw.ImageColor3 = col end
				else
					sw = new("TextButton", {
						Size = UDim2.fromScale(1, 1), BackgroundColor3 = FS.colors[key], Text = "",
						AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 6,
					}, swHold)
					corner(sw, 6)
					stroke(sw, Color3.new(1, 1, 1), 1, 0.45)
					r.setColor = function(col) sw.BackgroundColor3 = col end
				end
				sw.MouseButton1Click:Connect(function() openPicker(key) end)
				r.sw = sw
			end
			fRows[kind .. key] = r
			return r
		end

		for i, key in ipairs(FILTER_KEYS) do
			filterRow(4, 216, i, "draw", key)
			filterRow(226, 212, i, "hide", key)
		end

		-- Fenêtre du sélecteur de couleur (carré saturation/luminosité + barre de teinte)
		local pickKey
		local pH, pS, pV = 0, 1, 1
		local PW, PHt = 330, 190
		local pop = new("Frame", {
			Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.fromRGB(24, 15, 48), BorderSizePixel = 0,
			Visible = false, ZIndex = 30, Active = true,
		}, pgFilter)
		pop:SetAttribute("NoTheme", true)
		corner(pop, 10)
		stroke(pop, Color3.fromRGB(52, 38, 103), 1)
		local pSV = new("Frame", {
			Position = UDim2.fromOffset(12, 12), Size = UDim2.fromOffset(PW, PHt),
			BackgroundColor3 = Color3.fromHSV(0, 1, 1), BorderSizePixel = 0,
		}, pop)
		corner(pSV, 4)
		local pWhite = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 }, pSV)
		corner(pWhite, 4)
		new("UIGradient", { Transparency = NumberSequence.new(0, 1) }, pWhite)
		local pBlack = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0 }, pSV)
		corner(pBlack, 4)
		new("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(1, 0) }, pBlack)
		local pCursor = new("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(18, 18),
			BackgroundColor3 = Color3.fromRGB(190, 190, 195), BackgroundTransparency = 0.15, BorderSizePixel = 0, ZIndex = 6,
		}, pop)
		corner(pCursor, 9)
		stroke(pCursor, Color3.new(1, 1, 1), 1.5)
		local pHue = new("Frame", {
			Position = UDim2.fromOffset(12 + PW + 12, 12), Size = UDim2.fromOffset(18, PHt),
			BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0,
		}, pop)
		corner(pHue, 3)
		do
			local keys = {}
			for i = 0, 6 do keys[#keys + 1] = ColorSequenceKeypoint.new(i / 6, Color3.fromHSV((i % 6) / 6, 1, 1)) end
			new("UIGradient", { Rotation = 90, Color = ColorSequence.new(keys) }, pHue)
		end
		-- Repères triangulaires de part et d'autre de la barre de teinte
		local function pHueMarker(pointRight)
			local mk = new("Frame", {
				AnchorPoint = Vector2.new(0, 0.5), Size = UDim2.fromOffset(7, 14),
				BackgroundTransparency = 1, ClipsDescendants = true, ZIndex = 6,
			}, pop)
			new("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(pointRight and 0 or 7, 7),
				Size = UDim2.fromOffset(9.9, 9.9), Rotation = 45,
				BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 6,
			}, mk)
			return mk
		end
		local pHueL, pHueR = pHueMarker(true), pHueMarker(false)
		local pPrev = new("Frame", {
			Position = UDim2.fromOffset(384, 12), Size = UDim2.fromOffset(50, 50), BackgroundColor3 = Color3.new(1, 0, 0), BorderSizePixel = 0,
		}, pop)
		corner(pPrev, 8)
		stroke(pPrev, Color3.new(1, 1, 1), 1, 0.6)
		local pHex = label(pop, "", 9, UDim2.fromOffset(378, 66), UDim2.fromOffset(62, 14), Color3.fromRGB(200, 200, 210), Enum.Font.GothamBold, Enum.TextXAlignment.Center)
		local pTitle = label(pop, "", 12, UDim2.fromOffset(14, 210), UDim2.fromOffset(330, 22), Color3.new(1, 1, 1), Enum.Font.GothamBold)
		local pOk = new("TextButton", {
			Position = UDim2.fromOffset(384, 168), Size = UDim2.fromOffset(50, 34), BackgroundColor3 = Color3.fromRGB(40, 29, 81),
			Text = "", AutoButtonColor = false, ZIndex = 7,
		}, pop)
		corner(pOk, 8)
		stroke(pOk, Color3.fromRGB(117, 111, 152), 1)
		local pOkLbl = label(pOk, "", 12, UDim2.fromScale(0, 0), UDim2.fromScale(1, 1), Color3.new(1, 1, 1), Enum.Font.GothamBold, Enum.TextXAlignment.Center)
		pOkLbl.ZIndex = 8
		local function pickerTexts()
			pOkLbl.Text = S("filterOk")
			if pickKey then pTitle.Text = S("filterDraw") .. " " .. S(FILTER_LANG[pickKey]) end
		end
		onLang[#onLang + 1] = pickerTexts
		pOk.MouseEnter:Connect(function() tween(pOk, 0.15, { BackgroundColor3 = Color3.fromRGB(55, 41, 109) }) end)
		pOk.MouseLeave:Connect(function() tween(pOk, 0.15, { BackgroundColor3 = Color3.fromRGB(40, 29, 81) }) end)

		local function updatePick()
			local col = Color3.fromHSV(pH, pS, pV)
			pSV.BackgroundColor3 = Color3.fromHSV(pH, 1, 1)
			pCursor.Position = UDim2.fromOffset(12 + pS * PW, 12 + (1 - pV) * PHt)
			pHueL.Position = UDim2.fromOffset(12 + PW + 12 - 7, 12 + pH * PHt)
			pHueR.Position = UDim2.fromOffset(12 + PW + 12 + 18, 12 + pH * PHt)
			pPrev.BackgroundColor3 = col
			pHex.Text = string.format("#%02X%02X%02X", math.floor(col.R * 255 + 0.5), math.floor(col.G * 255 + 0.5), math.floor(col.B * 255 + 0.5))
			if pickKey then
				FS.colors[pickKey] = col
				local rr = fRows["draw" .. pickKey]
				if rr and rr.setColor then rr.setColor(col) end
			end
		end
		local function bindPickDrag(btn, onPos)
			local dragging = false
			btn.InputBegan:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					dragging = true
					onPos(input)
				end
			end)
			UserInputService.InputChanged:Connect(function(input)
				if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
					onPos(input)
				end
			end)
			UserInputService.InputEnded:Connect(function(input)
				if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
					dragging = false
				end
			end)
		end
		local pSVBtn = new("TextButton", {
			Position = UDim2.fromOffset(12, 12), Size = UDim2.fromOffset(PW, PHt), BackgroundTransparency = 1,
			Text = "", AutoButtonColor = false, ZIndex = 5,
		}, pop)
		bindPickDrag(pSVBtn, function(input)
			pS = math.clamp((input.Position.X - pSV.AbsolutePosition.X) / pSV.AbsoluteSize.X, 0, 1)
			pV = 1 - math.clamp((input.Position.Y - pSV.AbsolutePosition.Y) / pSV.AbsoluteSize.Y, 0, 1)
			updatePick()
		end)
		local pHueBtn = new("TextButton", {
			Position = UDim2.fromOffset(12 + PW + 6, 12), Size = UDim2.fromOffset(30, PHt), BackgroundTransparency = 1,
			Text = "", AutoButtonColor = false, ZIndex = 5,
		}, pop)
		bindPickDrag(pHueBtn, function(input)
			pH = math.min(math.clamp((input.Position.Y - pHue.AbsolutePosition.Y) / pHue.AbsoluteSize.Y, 0, 1), 0.999)
			updatePick()
		end)

		openPicker = function(key)
			pickKey = key
			pH, pS, pV = Color3.toHSV(FS.colors[key])
			pH = math.min(pH, 0.999)
			pickerTexts()
			updatePick()
			pop.Visible = true
		end
		pOk.MouseButton1Click:Connect(function()
			pop.Visible = false
			pickKey = nil
		end)
		pgFilter:GetPropertyChangedSignal("Visible"):Connect(function()
			if not pgFilter.Visible then pop.Visible = false end
		end)

		refreshFilterUI = function()
			for _, r in pairs(fRows) do r.set() end
		end
		refreshFilterUI()
		onLang[#onLang + 1] = function() end

		local function posLine(f, x1, y1, x2, y2, th)
			local dx, dy = x2 - x1, y2 - y1
			f.Position = UDim2.fromOffset((x1 + x2) / 2, (y1 + y2) / 2)
			f.Size = UDim2.fromOffset(math.sqrt(dx * dx + dy * dy), th)
			f.Rotation = math.deg(math.atan2(dy, dx))
		end
		local t0, lastCount = os.clock(), 0
		local conn
		conn = RunService.RenderStepped:Connect(function()
			if not hub or not hub.Parent then conn:Disconnect() return end
			if not (pgF.Visible and hub.Visible) then return end
			local t = os.clock() - t0
			place(math.sin(t * 0.9) * 0.45)
			-- La boîte, les barres et les lignes sont recalculées à partir de la vraie projection du modèle (comme l'ESP réel)
			local rcx = projectVF(cam, cf.Position, BW, BH)
			local _, topY = projectVF(cam, cf.Position + Vector3.new(0, size.Y / 2 + 0.15, 0), BW, BH)
			local _, botY = projectVF(cam, cf.Position - Vector3.new(0, size.Y / 2 + 0.1, 0), BW, BH)
			local BOXH = math.clamp(botY - topY, 20, BH)
			local BOXW = BOXH * 0.6
			local CXb = rcx
			local bx0, by0 = CXb - BOXW / 2, topY
			local bx1, by1 = bx0 + BOXW, by0 + BOXH
			local cl = math.clamp(math.min(BOXW, BOXH) * 0.28, 4, 40)
			local pth = 2
			local pvs = {
				{ bx0, by0, cl, pth }, { bx0, by0, pth, cl },
				{ bx1 - cl, by0, cl, pth }, { bx1 - pth, by0, pth, cl },
				{ bx0, by1 - pth, cl, pth }, { bx0, by1 - cl, pth, cl },
				{ bx1 - cl, by1 - pth, cl, pth }, { bx1 - pth, by1 - cl, pth, cl },
			}
			for i, sg in ipairs(pvs) do
				local pf = pvCorners[i]
				if pf then
					pf.Position = UDim2.fromOffset(sg[1], sg[2])
					pf.Size = UDim2.fromOffset(sg[3], sg[4])
				end
			end
			-- Les lignes s'arrêtent avant les textes (nom en haut, distance/arme en bas) pour ne plus se superposer
			local belowOff = 4 + (V.distance and 16 or 0) + (V.weapon and 16 or 0)
			local sbY = math.min(by1 + belowOff, BH - 4)
			local stY = math.max(by0 - (V.names and 20 or 2), 4)
			posLine(snapItems.Bottom[1], BW / 2, BH, CXb, sbY, 1.5)
			snapItems.Bottom[2].Position = UDim2.fromOffset(CXb - 2.5, sbY - 2.5)
			posLine(snapItems.Top[1], BW / 2, 0, CXb, stY, 1.5)
			snapItems.Top[2].Position = UDim2.fromOffset(CXb - 2.5, stY - 2.5)
			nameLblPrev.Position = UDim2.fromOffset(CXb - 70, by0 - 17)
			local nw = math.clamp(nameLblPrev.TextBounds.X + 10, 24, 130)
			nameBgPrev.Size = UDim2.fromOffset(nw, 14)
			nameBgPrev.Position = UDim2.fromOffset(CXb - nw / 2, by0 - 17)
			hBar.Position = UDim2.fromOffset(bx0 - 7, by0)
			hBar.Size = UDim2.fromOffset(4, BOXH)
			hFill.Size = UDim2.fromOffset(4, BOXH)
			aBar.Position = UDim2.fromOffset(bx0 - 13, by0)
			aBar.Size = UDim2.fromOffset(4, BOXH)
			aFill.Size = UDim2.fromOffset(4, BOXH)
			local currentDist = math.floor(24 + 9 * math.sin(t * 0.7))
			distLbl.Text = currentDist .. "m"
			distBgPrev.Position = UDim2.fromOffset(CXb - 22, by1 + 6)
			distBgPrev.Size = UDim2.fromOffset(44, 14)
			local currentWeapY = by1 + 6 + (V.distance and 16 or 0)
			weaponLbl.Position = UDim2.fromOffset(CXb - 70, currentWeapY)
			weapBgPrev.Position = UDim2.fromOffset(CXb - 35, currentWeapY)
			weapBgPrev.Size = UDim2.fromOffset(70, 14)
			local hp = 78 + 22 * math.sin(t * 0.8)
			local pct = hp / 100
			hClip.Size = UDim2.fromScale(1, pct)
			hNum.Text = tostring(math.floor(hp + 0.5))
			local numY = math.clamp(by0 + BOXH * (1 - pct), by0, by1 - 4)
			local ap = 0.72 + 0.2 * math.sin(t * 0.6 + 1.2)
			aClip.Size = UDim2.fromScale(1, ap)
			aNum.Text = tostring(math.floor(ap * 100 + 0.5))
			local anumY = math.clamp(by0 + BOXH * (1 - ap), by0, by1 - 6)
			if math.abs(anumY - numY) < 11 then anumY = math.clamp(numY + 11, by0, by1 + 6) end
			hNum.Position = UDim2.fromOffset(bx0 - 16, numY)
			aNum.Position = UDim2.fromOffset(bx0 - 16, anumY)
			local headPartM = model:FindFirstChild("Head")
			if headPartM then
				local hx, hy, hon = projectVF(cam, headPartM.Position, BW, BH)
				local thx, thy, thon = projectVF(cam, headPartM.Position + Vector3.new(0, headPartM.Size.Y / 2, 0), BW, BH)
				local bhx, bhy, bhon = projectVF(cam, headPartM.Position - Vector3.new(0, headPartM.Size.Y / 2, 0), BW, BH)
				-- Même logique que l'ESP : hauteur projetée, plafonnée à 45% de la largeur de la boîte, masqué sous 2 px
				local diam = math.min(math.abs(bhy - thy), BOXW * 0.45)
				if hon and thon and bhon and diam >= 2 then
					previewHeadCircle.Position = UDim2.fromOffset(hx, hy)
					previewHeadCircle.Size = UDim2.fromOffset(diam, diam)
					previewHeadCircle.Visible = true
				else
					previewHeadCircle.Visible = false
				end
			else
				previewHeadCircle.Visible = false
			end
			local pts = getSkeletonPoints(model)
			local shownP = {}
			for name, pos in pairs(pts) do
				local px, py, ok = projectVF(cam, pos, BW, BH)
				shownP[name] = { pos = Vector2.new(px, py), visible = ok }
			end
			for i = 1, #previewBones do
				local ln = previewBones[i]
				local sh = previewBoneShadows[i]
				local boneData = SKELETON_BONES[i]
				local j1 = boneData and shownP[boneData[1]]
				local j2 = boneData and shownP[boneData[2]]
				if j1 and j2 and j1.visible and j2.visible then
					setBoneLine(ln, sh, j1.pos.X, j1.pos.Y, j2.pos.X, j2.pos.Y, 2.2)
				else
					ln.Visible = false
					if sh then sh.Visible = false end
				end
			end
			if t - lastCount > 1 then lastCount = t; updateCount() end
		end)
	end
	local function assistPage()
		local pgA = new("Frame", {
			Position = UDim2.fromOffset(180, 72), Size = UDim2.fromOffset(446, 310),
			BackgroundTransparency = 1, Visible = false,
		}, hub)
		pages[#pages + 1] = pgA
		reg(label(pgA, "", 20, UDim2.fromOffset(0, 0), UDim2.fromOffset(300, 28), C.text, CAT_FONT), "catAssist")

		local AimUI = Settings.Aim
		local aimPaints = {}
		for _, n in ipairs({ "KryptonFOV", "KryptonAimDot" }) do
			local o = espGui:FindFirstChild(n)
			if o then o:Destroy() end
		end

		-- Cercle FOV et indicateur réellement dessinés à l'écran
		local fovCircle = new("Frame", {
			Name = "KryptonFOV", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(AimUI.fovRadius * 2, AimUI.fovRadius * 2),
			BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false, ZIndex = 1,
		}, espGui)
		new("UICorner", { CornerRadius = UDim.new(0.5, 0) }, fovCircle)
		local fovStroke = new("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 1.5, Transparency = 0.15 }, fovCircle)
		local aimDot = new("Frame", {
			Name = "KryptonAimDot", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(4, 4), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0,
			Visible = false, ZIndex = 1,
		}, espGui)
		new("UICorner", { CornerRadius = UDim.new(0.5, 0) }, aimDot)

		-- Grille alignée : largeur utile 440 (marge pour la barre de défilement), 2 colonnes de 216
		local W, GAP = 440, 8
		local HALF = (W - GAP) / 2

		local function newScroll(vis)
			local f = new("ScrollingFrame", {
				Position = UDim2.fromOffset(0, 68), Size = UDim2.fromOffset(446, 242),
				BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2,
				ScrollBarImageColor3 = Color3.fromRGB(86, 82, 114), AutomaticCanvasSize = Enum.AutomaticSize.Y,
				CanvasSize = UDim2.fromOffset(0, 0), ScrollingDirection = Enum.ScrollingDirection.Y, Visible = vis,
			}, pgA)
			new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 6) }, f)
			new("UIPadding", { PaddingBottom = UDim.new(0, 6) }, f)
			return f
		end
		local sf, sfF, sfT = newScroll(true), newScroll(false), newScroll(false)
		local function lockScroll(v) sf.ScrollingEnabled = v; sfF.ScrollingEnabled = v; sfT.ScrollingEnabled = v end
		makeSubTabs(pgA, { "aimSubMain", "aimSubFilter", "aimSubTrigger" }, function(idx)
			sf.Visible = (idx == 1)
			sfF.Visible = (idx == 2)
			sfT.Visible = (idx == 3)
		end)

		local function section(parent, order, key)
			-- Même style que les titres de l'ESP : texte 10 gras collé à gauche, séparateur 1 px juste dessous
			local top = (order == 1) and 0 or 4
			local box = new("Frame", { Size = UDim2.fromOffset(W, top + 18), BackgroundTransparency = 1, LayoutOrder = order }, parent)
			local l = reg(label(box, "", 10, UDim2.fromOffset(0, top), UDim2.fromOffset(W, 16), C.muted, Enum.Font.GothamBold), key)
			Icons.fadeLine(box, 0, top + 17, W)
			return box
		end

		local function pair(parent, order)
			local f = new("Frame", { Size = UDim2.fromOffset(W, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = order }, parent)
			local L = new("Frame", { Size = UDim2.fromOffset(HALF, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1 }, f)
			new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 6) }, L)
			local R = new("Frame", { Position = UDim2.fromOffset(HALF + GAP, 0), Size = UDim2.fromOffset(HALF, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1 }, f)
			new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 6) }, R)
			return L, R
		end

		local function baseRow(parent, order, w, h)
			local row = new("Frame", {
				Size = UDim2.fromOffset(w, h), BackgroundColor3 = Color3.fromRGB(33, 23, 67), BackgroundTransparency = 0.3,
				BorderSizePixel = 0, ClipsDescendants = true, LayoutOrder = order,
			}, parent)
			corner(row, 8)
			stroke(row, C.stroke, 1, 0.5)
			return row
		end

		-- Interrupteur identique à ceux de l'ESP (case + coche + barre d'accent)
		local BOX_OFF = Color3.fromRGB(28, 19, 56)
		local function toggle(parent, order, w, titleKey, stateKey, onChange, descKey)
			local h = descKey and 52 or 40
			local row = baseRow(parent, order, w, h)
			local tl
			if descKey then
				tl = reg(label(row, "", 13, UDim2.fromOffset(44, 8), UDim2.fromOffset(w - 56, 18), C.text, Enum.Font.GothamBold), titleKey)
				local dl = reg(label(row, "", 10, UDim2.fromOffset(44, 28), UDim2.fromOffset(w - 56, 16), C.muted, Enum.Font.Gotham), descKey)
				dl.TextTruncate = Enum.TextTruncate.AtEnd
			else
				tl = reg(label(row, "", 12, UDim2.fromOffset(44, 0), UDim2.fromOffset(w - 56, h), C.text, Enum.Font.GothamMedium), titleKey)
			end
			tl.TextTruncate = Enum.TextTruncate.AtEnd
			local accBar = new("Frame", {
				Position = UDim2.fromOffset(0, 7), Size = UDim2.fromOffset(3, h - 14),
				BackgroundColor3 = ACCENT, BackgroundTransparency = 1, BorderSizePixel = 0,
			}, row)
			corner(accBar, 2)
			local cbox = new("Frame", {
				AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 14, 0.5, 0),
				Size = UDim2.fromOffset(20, 20), BackgroundColor3 = BOX_OFF, BorderSizePixel = 0,
			}, row)
			corner(cbox, 6)
			local cboxSt = stroke(cbox, C.stroke, 1)
			local mark = new("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
				Size = UDim2.fromOffset(18, 18), BackgroundTransparency = 1,
			}, cbox)
			Icons.check(mark, C.bg)
			local markScale = new("UIScale", { Scale = 0 }, mark)
			local function paint()
				local on = AimUI[stateKey]
				tween(cbox, 0.18, { BackgroundColor3 = on and ACCENT or BOX_OFF })
				tween(cboxSt, 0.18, { Color = on and ACCENT or C.stroke })
				tween(accBar, 0.18, { BackgroundTransparency = on and 0 or 1, BackgroundColor3 = ACCENT })
				tween(markScale, 0.22, { Scale = on and 1 or 0 }, on and Enum.EasingStyle.Back or Enum.EasingStyle.Quad)
			end
			paint()
			aimPaints[#aimPaints + 1] = paint
			local btn = new("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 5 }, row)
			btn.MouseEnter:Connect(function() tween(row, 0.15, { BackgroundTransparency = 0.12 }) end)
			btn.MouseLeave:Connect(function() tween(row, 0.15, { BackgroundTransparency = 0.3 }) end)
			btn.MouseButton1Click:Connect(debounced(function()
				AimUI[stateKey] = not AimUI[stateKey]
				paint()
				showOptionToast(S(titleKey), AimUI[stateKey])
				if onChange then onChange(AimUI[stateKey]) end
			end))
		end

		-- Menu déroulant (titre au-dessus, liste animée en dessous)
		local function dropdown(parent, order, w, titleKey, optKeys, stateKey)
			local OPT_H = 30
			local CLOSED_H = 66
			local openH = CLOSED_H + #optKeys * OPT_H + 8
			local row = baseRow(parent, order, w, CLOSED_H)
			reg(label(row, "", 11, UDim2.fromOffset(14, 7), UDim2.fromOffset(w - 28, 18), C.muted, Enum.Font.GothamMedium), titleKey)
			local head = new("TextButton", {
				Position = UDim2.fromOffset(10, 28), Size = UDim2.fromOffset(w - 20, 30),
				BackgroundColor3 = C.field, Text = "", AutoButtonColor = false,
			}, row)
			corner(head, 8)
			local hs = stroke(head, C.stroke, 1)
			local val = label(head, "", 12, UDim2.fromOffset(12, 0), UDim2.fromOffset(w - 62, 30), C.text, Enum.Font.GothamBold)
			val.TextTruncate = Enum.TextTruncate.AtEnd
			local chev = holder(head, w - 20 - 26, 8, 14, 14)
			for _, rot in ipairs({ 40, -40 }) do
				corner(new("Frame", {
					AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(rot > 0 and 4.2 or 9.8, 7),
					Size = UDim2.fromOffset(7, 2), Rotation = rot, BackgroundColor3 = C.muted, BorderSizePixel = 0,
				}, chev), 1)
			end
			local list = new("Frame", {
				Position = UDim2.fromOffset(10, CLOSED_H), Size = UDim2.fromOffset(w - 20, #optKeys * OPT_H),
				BackgroundTransparency = 1,
			}, row)
			local optLbls, optBgs, optDots = {}, {}, {}
			local function refresh()
				if not optKeys[AimUI[stateKey]] then AimUI[stateKey] = 1 end
				val.Text = S(optKeys[AimUI[stateKey]])
				for i = 1, #optKeys do
					local sel = (i == AimUI[stateKey])
					optLbls[i].TextColor3 = sel and C.text or C.muted
					optDots[i].Visible = sel
					optBgs[i].BackgroundTransparency = sel and 0.9 or 1
				end
			end
			onLang[#onLang + 1] = refresh
			for i, k in ipairs(optKeys) do
				local ob = new("TextButton", {
					Position = UDim2.fromOffset(0, (i - 1) * OPT_H), Size = UDim2.fromOffset(w - 20, OPT_H - 3),
					BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
				}, list)
				corner(ob, 7)
				optBgs[i] = ob
				optDots[i] = new("Frame", {
					AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 10, 0.5, 0), Size = UDim2.fromOffset(6, 6),
					BackgroundColor3 = ACCENT, BorderSizePixel = 0, Visible = false,
				}, ob)
				new("UICorner", { CornerRadius = UDim.new(0.5, 0) }, optDots[i])
				optLbls[i] = reg(label(ob, "", 11, UDim2.fromOffset(26, 0), UDim2.fromOffset(w - 56, OPT_H - 3), C.muted, Enum.Font.GothamMedium), k)
				ob.MouseEnter:Connect(function()
					if AimUI[stateKey] ~= i then tween(ob, 0.12, { BackgroundTransparency = 0.94 }) end
				end)
				ob.MouseLeave:Connect(function()
					if AimUI[stateKey] ~= i then tween(ob, 0.12, { BackgroundTransparency = 1 }) end
				end)
				ob.MouseButton1Click:Connect(function()
					AimUI[stateKey] = i
					for j = 1, #optKeys do
						if j ~= i then optBgs[j].BackgroundTransparency = 1 end
					end
					refresh()
					tween(row, 0.25, { Size = UDim2.fromOffset(w, CLOSED_H) }, Enum.EasingStyle.Quint)
					tween(chev, 0.25, { Rotation = 0 })
					tween(hs, 0.2, { Color = C.stroke })
				end)
			end
			refresh()
			local open = false
			head.MouseEnter:Connect(function() tween(hs, 0.15, { Color = Color3.fromRGB(117, 111, 152) }) end)
			head.MouseLeave:Connect(function() if not open then tween(hs, 0.15, { Color = C.stroke }) end end)
			head.MouseButton1Click:Connect(function()
				open = not open
				tween(row, 0.25, { Size = UDim2.fromOffset(w, open and openH or CLOSED_H) }, Enum.EasingStyle.Quint)
				tween(chev, 0.25, { Rotation = open and 180 or 0 })
				tween(hs, 0.15, { Color = open and ACCENT or C.stroke })
			end)
		end

		-- Curseur "barre pleine" (même style que le Viseur Central)
		local function slider(parent, order, w, titleKey, minV, maxV, step, fmt, stateKey, onChange)
			local row = baseRow(parent, order, w, 44)
			barSlider(row, 10, 7, w - 20, 30, titleKey, minV, maxV, step, fmt,
				function() return AimUI[stateKey] end,
				function(v) AimUI[stateKey] = v; if onChange then onChange(v) end end,
				function(on) lockScroll(not on) end)
		end

		-- Onglet Aimbot
		toggle(sf, 1, W, "aimEnable", "enable", nil, "aimEnableDesc")
		section(sf, 2, "aimSecAim")
		local dL, dR = pair(sf, 3)
		-- Silent Aim réservé à Urban Reload (absent de la version universelle et des autres jeux)
		local aimModes = { "aimModeLock" }
		if Config.SilentAimAllowed() then aimModes[2] = "aimModeSilent" else AimUI.mode = 1 end
		dropdown(dL, 1, HALF, "aimMode", aimModes, "mode")
		dropdown(dR, 1, HALF, "aimTarget", { "aimHead", "aimBody", "aimRoot" }, "target")
		slider(sf, 4, W, "aimSmooth", 0, 1, 0.05, function(v) return string.format("%.2f", v) end, "smooth")
		section(sf, 5, "aimSecFov")
		local tL, tR = pair(sf, 6)
		toggle(tL, 1, HALF, "aimFovShow", "fovShow", function(on) fovCircle.Visible = on end)
		toggle(tR, 1, HALF, "aimIndicator", "indicator", function(on) aimDot.Visible = on end)
		slider(sf, 7, W, "aimFov", 10, 500, 5, function(v) return tostring(math.floor(v)) end, "fovRadius", function(v)
			fovCircle.Size = UDim2.fromOffset(v * 2, v * 2)
		end)
		toggle(sf, 8, W, "aimVisCheck", "visCheck")

		-- Onglet Filtre
		section(sfF, 1, "aimSecFilter")
		toggle(sfF, 2, W, "aimTeamCheck", "teamCheck")
		toggle(sfF, 3, W, "aimFriendCheck", "friendCheck")
		toggle(sfF, 4, W, "aimAliveCheck", "aliveCheck")
		slider(sfF, 5, W, "aimMaxDist", 50, 1000, 10, function(v) return math.floor(v) .. " m" end, "maxDist")

		-- Onglet TriggerBot
		section(sfT, 1, "aimSecTrigger")
		toggle(sfT, 2, W, "trigEnable", "trigEnable", nil, "trigEnableDesc")
		slider(sfT, 3, W, "trigFov", 5, 150, 5, function(v) return tostring(math.floor(v)) .. " px" end, "trigFov")
		slider(sfT, 4, W, "trigDelay", 0, 300, 10, function(v) return tostring(math.floor(v)) .. " ms" end, "trigDelay")
		-- Cadence : Flick a un délai entre deux tirs mais on ne connaît pas sa valeur exacte,
		-- ce curseur permet de la régler soi-même (trop bas = tirs ignorés par le jeu).
		slider(sfT, 5, W, "trigCooldown", 50, 1000, 10, function(v) return tostring(math.floor(v)) .. " ms" end, "trigCooldown")

		---------------------------------------------------------------
		-- MOTEUR DE L'AIMBOT : Aimlock + Silent Aim, toutes les options sont lues en direct
		---------------------------------------------------------------
		local lpl = Players.LocalPlayer
		local genv = (getgenv and getgenv()) or {}
		genv.KryptonSilent = genv.KryptonSilent or {}
		local SS = genv.KryptonSilent
		SS.part = nil
		pcall(function() SS.mouse = lpl:GetMouse() end)

		local visParams = RaycastParams.new()
		visParams.FilterType = Enum.RaycastFilterType.Exclude
		visParams.IgnoreWater = true

		local function aimPartOf(char)
			local k = AimUI.target
			if k == 1 then
				return char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
			elseif k == 2 then
				return char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso") or char:FindFirstChild("HumanoidRootPart")
			end
			return char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart or char:FindFirstChildWhichIsA("BasePart")
		end

		local function sameTeam(plr)
			if lpl.Team ~= nil and plr.Team == lpl.Team then return true end
			if lpl.Neutral == false and plr.Neutral == false and plr.TeamColor == lpl.TeamColor then return true end
			return false
		end

		local function isVisible(cam, part, char)
			local ignore = { char }
			if lpl.Character then ignore[#ignore + 1] = lpl.Character end
			local origin = cam.CFrame.Position
			local goal = part.Position
			for _ = 1, 8 do
				visParams.FilterDescendantsInstances = ignore
				local hit = workspace:Raycast(origin, goal - origin, visParams)
				if not hit then return true end
				local p = hit.Instance
				if p:IsA("BasePart") and not p:IsA("Terrain") and (p.Transparency >= 0.95 or not p.CanCollide) then
					ignore[#ignore + 1] = p
				else
					return false
				end
			end
			return false
		end

		local function pickTarget(cam, fovOverride)
			local fov = fovOverride or AimUI.fovRadius
			local vs = cam.ViewportSize
			local center = Vector2.new(vs.X / 2, vs.Y / 2)
			local camPos = cam.CFrame.Position
			local best, bestScore = nil, math.huge
			for _, plr in ipairs(Players:GetPlayers()) do
				if plr ~= lpl then
					local char = plr.Character
					local hum = char and char:FindFirstChildOfClass("Humanoid")
					if char and ((hum == nil or hum.Health > 0) or not AimUI.aliveCheck) then
						local skip = false
						if AimUI.teamCheck and sameTeam(plr) then skip = true end
						if not skip and AimUI.friendCheck then
							if friendCache[plr.UserId] == nil then fetchRelations(plr) end
							if friendCache[plr.UserId] then skip = true end
						end
						if not skip then
							local part = aimPartOf(char)
							if part and (part.Position - camPos).Magnitude <= AimUI.maxDist then
								local sp, on = cam:WorldToViewportPoint(part.Position)
								if on and sp.Z > 0 then
									local off = (Vector2.new(sp.X, sp.Y) - center).Magnitude
									if off <= fov and off < bestScore then
										if not AimUI.visCheck or isVisible(cam, part, char) then
											best, bestScore = part, off
										end
									end
								end
							end
						end
					end
				end
			end
			return best
		end

		---------------------------------------------------------------
		-- TRIGGERBOT : tire automatiquement quand une cible valide passe sous le viseur
		-- /!\ fireWeapon() est un squelette : il faut y brancher le tir propre au jeu
		-- (Tool:Activate(), touche, ou RemoteEvent) une fois ces infos connues.
		---------------------------------------------------------------
		local trigLastShot = 0
		local trigPendingSince = nil
		-- Sur mobile, Flick se tire avec un bouton dédié à l'écran. Comme on n'a pas encore
		-- son nom/chemin exact, mets-le ici (ex: Players.LocalPlayer.PlayerGui.HUD.ShootButton)
		-- pour que le TriggerBot puisse l'activer tout seul sur téléphone.
		local MOBILE_FIRE_BUTTON_PATH = nil -- ex: { "HUD", "ShootButton" } (suite de noms depuis PlayerGui)
		local function getMobileFireButton()
			if not MOBILE_FIRE_BUTTON_PATH then return nil end
			local inst = Players.LocalPlayer:FindFirstChild("PlayerGui")
			for _, name in ipairs(MOBILE_FIRE_BUTTON_PATH) do
				inst = inst and inst:FindFirstChild(name)
			end
			return inst
		end
		local function fireWeapon()
			pcall(function()
				if UserInputService.TouchEnabled and not UserInputService.MouseEnabled then
					-- Mobile : on appuie sur le bouton de tir dédié, comme le ferait le joueur.
					local btn = getMobileFireButton()
					if btn then
						if btn:IsA("GuiButton") then
							if btn.Activated then btn.Activated:Fire() end
							if btn.MouseButton1Click then btn.MouseButton1Click:Fire() end
						end
					end
				else
					-- PC : simule le clic gauche à la position actuelle de la souris.
					if mouse1click then
						mouse1click()
					else
						local vim = game:GetService("VirtualInputManager")
						local pos = UserInputService:GetMouseLocation()
						vim:SendMouseButtonEvent(pos.X, pos.Y, 0, true, game, 0)
						vim:SendMouseButtonEvent(pos.X, pos.Y, 0, false, game, 0)
					end
				end
			end)
		end
		local function stepTrigger(cam)
			local off = (not Authed) or Settings.Misc.disableCheat
			if off or not AimUI.trigEnable then
				trigPendingSince = nil
				return
			end
			local part = pickTarget(cam, AimUI.trigFov)
			if not part then
				trigPendingSince = nil
				return
			end
			local now = os.clock()
			if not trigPendingSince then trigPendingSince = now end
			local delay = (AimUI.trigDelay or 0) / 1000
			local cooldown = (AimUI.trigCooldown or 150) / 1000
			if now - trigPendingSince >= delay and now - trigLastShot >= cooldown then
				trigLastShot = now
				fireWeapon()
			end
		end

		local function dbg(...)
			if genv.KryptonDebug then warn("[Krypton]", ...) end
		end

		-- Silent Aim : hooks installés seulement à la première utilisation (nécessite hookmetamethod)
		local function silentReady()
			-- Urban Reload : le tir passe par Remotes.Fire, on ne redirige que ce remote
			SS.remoteOnly = (Config.CurrentGame().id == "urban")
			if SS.installed then return true end
			if SS.failed then return false end
			if not (hookmetamethod and newcclosure and checkcaller and getnamecallmethod) then
				SS.failed = true
				dbg("Silent Aim indisponible : ton executor n'a pas hookmetamethod / newcclosure / checkcaller / getnamecallmethod")
				return false
			end
			local ok = pcall(function()
				-- IMPORTANT : aucun appel de méthode ":" (ex. :Dot) dans le hook avant oldNC, sinon le nom de la méthode
				-- (getnamecallmethod) est écrasé et le jeu plante avec "Dot is not a valid member of Workspace".
				local function aimed(origin, dir)
					local cam = workspace.CurrentCamera
					if not (cam and dir.Magnitude > 0 and (origin - cam.CFrame.Position).Magnitude < 30) then return false end
					local u, lv = dir.Unit, cam.CFrame.LookVector
					return (u.X * lv.X + u.Y * lv.Y + u.Z * lv.Z) > 0.75
				end
				local oldNC
				oldNC = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
					local part = SS.part
					if part and not checkcaller() then
						local m = getnamecallmethod()
						if m == "FireServer" and typeof(self) == "Instance" and self.Name == "Fire" and self.Parent and self.Parent.Name == "Remotes" then
							-- Urban Reload : Remotes.Fire envoie (origine, direction, ..., point visé, ..., id, origine2, direction2, point visé2)
							-- On redirige les directions et les points d'impact vers la cible choisie.
							local args = table.pack(...)
							local T = part.Position
							local function redirect(oi, di)
								local o, d = args[oi], args[di]
								if typeof(o) == "Vector3" and typeof(d) == "Vector3" and (T - o).Magnitude > 0.01 then
									args[di] = (T - o).Unit
								end
							end
							redirect(1, 2)
							redirect(11, 12)
							if typeof(args[5]) == "Vector3" then args[5] = T end
							if typeof(args[13]) == "Vector3" then args[13] = T end
							dbg("Fire redirigé vers", tostring(T))
							return oldNC(self, table.unpack(args, 1, args.n))
						elseif SS.remoteOnly then
							-- Urban Reload : on ne touche ni à la caméra ni aux raycasts du jeu (sinon la caméra se décale)
						elseif (m == "ViewportPointToRay" or m == "ScreenPointToRay") and self == workspace.CurrentCamera then
							local r = oldNC(self, ...)
							return Ray.new(r.Origin, (part.Position - r.Origin).Unit)
						elseif self ~= workspace then
							-- autres appels : inchangés
						elseif m == "Raycast" then
							local origin, dir, params = ...
							if typeof(origin) == "Vector3" and typeof(dir) == "Vector3" and aimed(origin, dir) then
								local want = part.Position - origin
								return oldNC(self, origin, want.Unit * math.max(dir.Magnitude, want.Magnitude + 5), params)
							end
						elseif m == "FindPartOnRay" or m == "FindPartOnRayWithIgnoreList" or m == "FindPartOnRayWithWhitelist" then
							local ray, a2, a3, a4 = ...
							if typeof(ray) == "Ray" and aimed(ray.Origin, ray.Direction) then
								local want = part.Position - ray.Origin
								return oldNC(self, Ray.new(ray.Origin, want.Unit * math.max(ray.Direction.Magnitude, want.Magnitude + 5)), a2, a3, a4)
							end
						end
					end
					return oldNC(self, ...)
				end))
				local oldIdx
				oldIdx = hookmetamethod(game, "__index", newcclosure(function(self, key)
					local part = SS.part
					if part and not SS.remoteOnly and (key == "Hit" or key == "Target" or key == "UnitRay") and self == SS.mouse and not checkcaller() then
						if key == "Hit" then return CFrame.new(part.Position) end
						if key == "UnitRay" then
							local cp = workspace.CurrentCamera.CFrame.Position
							return Ray.new(cp, (part.Position - cp).Unit)
						end
						return part
					end
					return oldIdx(self, key)
				end))
			end)
			if ok then
				SS.installed = true
				dbg("Hooks Silent Aim installés")
			else
				SS.failed = true
				dbg("Échec de l'installation des hooks Silent Aim (pcall a échoué)")
			end
			return SS.installed == true
		end

		local WHITE = Color3.new(1, 1, 1)
		local function aimStep(dt)
			local cam = workspace.CurrentCamera
			local off = (not Authed) or Settings.Misc.disableCheat
			local fr = AimUI.fovRadius
			fovCircle.Size = UDim2.fromOffset(fr * 2, fr * 2)
			fovCircle.Visible = (not off) and AimUI.fovShow
			local part = nil
			if cam and not off and AimUI.enable then part = pickTarget(cam) end
			if genv.KryptonDebug and os.clock() - (SS.logT or 0) > 1.5 then
				SS.logT = os.clock()
				dbg(("état : off=%s enable=%s mode=%s cible=%s installed=%s"):format(
					tostring(off), tostring(AimUI.enable), tostring(AimUI.mode),
					part and tostring(part.Parent and part.Parent.Name) or "aucune",
					tostring(SS.installed == true)))
			end
			local useSilent = part ~= nil and AimUI.mode == 2 and Config.SilentAimAllowed() and silentReady()
			SS.part = useSilent and part or nil
			if part and not useSilent then
				local sm = math.clamp(AimUI.smooth, 0, 0.97)
				local a = 1 - sm ^ (math.clamp(dt, 0.001, 0.1) * 60)
				cam.CFrame = cam.CFrame:Lerp(CFrame.lookAt(cam.CFrame.Position, part.Position), a)
			end
			fovStroke.Color = part and C.good or WHITE
			if AimUI.indicator and not off then
				aimDot.Visible = true
				if part and cam then
					local sp = cam:WorldToViewportPoint(part.Position)
					aimDot.Position = UDim2.fromOffset(sp.X, sp.Y)
					aimDot.Size = UDim2.fromOffset(7, 7)
					aimDot.BackgroundColor3 = C.good
				else
					aimDot.Position = UDim2.fromScale(0.5, 0.5)
					aimDot.Size = UDim2.fromOffset(4, 4)
					aimDot.BackgroundColor3 = WHITE
				end
			else
				aimDot.Visible = false
			end
		end
		pcall(function() RunService:UnbindFromRenderStep("KryptonAimbot") end)
		RunService:BindToRenderStep("KryptonAimbot", Enum.RenderPriority.Last.Value, function(dt)
			local ok = pcall(aimStep, dt)
			if not ok then SS.part = nil end
			local cam = workspace.CurrentCamera
			if cam then pcall(stepTrigger, cam) end
		end)
		Settings.Aim.refresh = function()
			for _, p in ipairs(aimPaints) do p() end
		end

	end

	---------------------------------------------------------------
	-- PAGE PLAYER : FOV personnalisé + Full Bright
	---------------------------------------------------------------
	local function playerPage()
		local Lighting = game:GetService("Lighting")
		local pgP = new("Frame", {
			Position = UDim2.fromOffset(180, 72), Size = UDim2.fromOffset(446, 310),
			BackgroundTransparency = 1, Visible = false,
		}, hub)
		pages[#pages + 1] = pgP
		reg(label(pgP, "", 20, UDim2.fromOffset(0, 0), UDim2.fromOffset(300, 28), C.text, CAT_FONT), "catPlayer")

		local W = 440
		local sf = new("ScrollingFrame", {
			Position = UDim2.fromOffset(0, 40), Size = UDim2.fromOffset(446, 270),
			BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2,
			ScrollBarImageColor3 = Color3.fromRGB(86, 82, 114), AutomaticCanvasSize = Enum.AutomaticSize.Y,
			CanvasSize = UDim2.fromOffset(0, 0), ScrollingDirection = Enum.ScrollingDirection.Y,
		}, pgP)
		new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 6) }, sf)
		new("UIPadding", { PaddingBottom = UDim.new(0, 6) }, sf)

		local PL = { fovOn = false, fov = 90, fullBright = false, wsOn = false, ws = 32, flyOn = false, flySpeed = 60, speedHack = false, autoJump = false, chOn = false, chRemove = false }
		local origFov = 70
		local origLight = nil

		local function section(order, key)
			-- Même style que les titres de l'ESP : texte 10 gras collé à gauche, séparateur 1 px juste dessous
			local top = (order == 1) and 0 or 4
			local box = new("Frame", { Size = UDim2.fromOffset(W, top + 18), BackgroundTransparency = 1, LayoutOrder = order }, sf)
			reg(label(box, "", 10, UDim2.fromOffset(0, top), UDim2.fromOffset(W, 16), C.muted, Enum.Font.GothamBold), key)
			Icons.fadeLine(box, 0, top + 17, W)
		end
		local function baseRow(order, h)
			local row = new("Frame", {
				Size = UDim2.fromOffset(W, h), BackgroundColor3 = Color3.fromRGB(33, 23, 67), BackgroundTransparency = 0.3,
				BorderSizePixel = 0, ClipsDescendants = true, LayoutOrder = order,
			}, sf)
			corner(row, 8)
			stroke(row, C.stroke, 1, 0.5)
			return row
		end

		local BOX_OFF = Color3.fromRGB(28, 19, 56)
		local function toggle(order, titleKey, descKey, stateKey, onChange, gearFn, rowH)
			local h = rowH or 52
			local row = baseRow(order, h)
			local titleLbl = reg(label(row, "", 13, UDim2.fromOffset(44, descKey and 8 or math.floor((h - 18) / 2)), UDim2.fromOffset(W - 56, 18), C.text, Enum.Font.GothamBold), titleKey)
			if descKey then
				local dl = reg(label(row, "", 10, UDim2.fromOffset(44, 28), UDim2.fromOffset(W - 56, 16), C.muted, Enum.Font.Gotham), descKey)
				dl.TextTruncate = Enum.TextTruncate.AtEnd
			end
			local accBar = new("Frame", {
				Position = UDim2.fromOffset(0, 7), Size = UDim2.fromOffset(3, h - 14),
				BackgroundColor3 = ACCENT, BackgroundTransparency = 1, BorderSizePixel = 0,
			}, row)
			corner(accBar, 2)
			local cbox = new("Frame", {
				AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 14, 0.5, 0),
				Size = UDim2.fromOffset(20, 20), BackgroundColor3 = BOX_OFF, BorderSizePixel = 0,
			}, row)
			corner(cbox, 6)
			local cboxSt = stroke(cbox, C.stroke, 1)
			local mark = new("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
				Size = UDim2.fromOffset(18, 18), BackgroundTransparency = 1,
			}, cbox)
			Icons.check(mark, C.bg)
			local markScale = new("UIScale", { Scale = 0 }, mark)
			local function paint(col)
				col = col or ACCENT
				local on = PL[stateKey]
				tween(cbox, 0.18, { BackgroundColor3 = on and col or BOX_OFF })
				tween(cboxSt, 0.18, { Color = on and col or C.stroke })
				tween(accBar, 0.18, { BackgroundTransparency = on and 0 or 1, BackgroundColor3 = col })
				tween(markScale, 0.22, { Scale = on and 1 or 0 }, on and Enum.EasingStyle.Back or Enum.EasingStyle.Quad)
			end
			paint()
			LivePainters[#LivePainters + 1] = function(col)
				if not row.Parent then return false end
				paint(col)
			end
			if gearFn then
				local gb = new("TextButton", {
					Size = UDim2.fromOffset(26, 26), AnchorPoint = Vector2.new(0, 0.5),
					Position = UDim2.new(0, 44 + 100, 0.5, 0), BackgroundTransparency = 1,
					Text = "", AutoButtonColor = false, ZIndex = 9,
				}, row)
				local gi = Icons.hubGear(gb, 4, 4, C.text, C.bg)
				gi.ZIndex = 9
				local function placeGear()
					local tw = titleLbl.TextBounds.X
					if tw <= 0 then tw = 90 end
					gb.Position = UDim2.new(0, 44 + tw + 8, 0.5, 0)
				end
				placeGear()
				titleLbl:GetPropertyChangedSignal("TextBounds"):Connect(placeGear)
				gb.MouseButton1Click:Connect(gearFn)
			end
			local btn = new("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 5 }, row)
			btn.MouseEnter:Connect(function() tween(row, 0.15, { BackgroundTransparency = 0.12 }) end)
			btn.MouseLeave:Connect(function() tween(row, 0.15, { BackgroundTransparency = 0.3 }) end)
			btn.MouseButton1Click:Connect(debounced(function()
				PL[stateKey] = not PL[stateKey]
				paint()
				showOptionToast(S(titleKey), PL[stateKey])
				if onChange then onChange(PL[stateKey]) end
			end))
		end

		local function slider(order, titleKey, minV, maxV, step, stateKey, onChange)
			local row = baseRow(order, 44)
			barSlider(row, 10, 7, W - 20, 30, titleKey, minV, maxV, step,
				function(v) return tostring(math.floor(v)) end,
				function() return PL[stateKey] end,
				function(v) PL[stateKey] = v; if onChange then onChange(v) end end,
				function(on) sf.ScrollingEnabled = not on end)
		end

		-- Moteur : FOV + Full Bright (réappliqués à chaque frame car beaucoup de jeux les réinitialisent)
		local LIGHT_PROPS = { "Brightness", "ClockTime", "FogEnd", "FogStart", "GlobalShadows", "Ambient", "OutdoorAmbient" }
		local function saveLight()
			origLight = {}
			for _, k in ipairs(LIGHT_PROPS) do origLight[k] = Lighting[k] end
		end
		local function restoreLight()
			if not origLight then return end
			for k, v in pairs(origLight) do pcall(function() Lighting[k] = v end) end
			origLight = nil
		end
		local function applyFullBright()
			Lighting.Brightness = 2
			Lighting.ClockTime = 14
			Lighting.FogStart = 0
			Lighting.FogEnd = 1e6
			Lighting.GlobalShadows = false
			Lighting.Ambient = Color3.fromRGB(164, 157, 211)
			Lighting.OutdoorAmbient = Color3.fromRGB(164, 157, 211)
			for _, e in ipairs(Lighting:GetChildren()) do
				if e:IsA("Atmosphere") then e.Density = 0 end
			end
		end
		-- WalkSpeed
		local origWs = nil
		local SPEED_HACK_VALUE = 28
		local function stepWalk(hum)
			local off = Settings.Misc.disableCheat
			local on, spd = PL.wsOn and not off, PL.ws
			if Config.Feature("speedHack") then on, spd = PL.speedHack and not off, SPEED_HACK_VALUE end
			if on then
				if origWs == nil then origWs = hum.WalkSpeed end
				hum.WalkSpeed = spd
			elseif origWs ~= nil then
				hum.WalkSpeed = origWs
				origWs = nil
			end
		end
		-- Auto-Jump (spam de saut : redéclenche un saut à chaque frame, donc à chaque atterrissage)
		local function stepAutoJump(hum)
			if PL.autoJump and not Settings.Misc.disableCheat then
				hum.Jump = true
			end
		end
		-- Fly
		local flyBV, flyBG, flyHum = nil, nil, nil
		local function stopFly()
			if flyBV then flyBV:Destroy() flyBV = nil end
			if flyBG then flyBG:Destroy() flyBG = nil end
			if flyHum and flyHum.Parent then pcall(function() flyHum.PlatformStand = false end) end
			flyHum = nil
		end
		local function stepFly(hum, root, cam)
			if not PL.flyOn or Settings.Misc.disableCheat then
				if flyBV or flyBG then stopFly() end
				return
			end
			if not (flyBV and flyBV.Parent == root) then
				stopFly()
				flyBV = Instance.new("BodyVelocity")
				flyBV.MaxForce = Vector3.new(1e9, 1e9, 1e9)
				flyBV.Velocity = Vector3.zero
				flyBV.Parent = root
				flyBG = Instance.new("BodyGyro")
				flyBG.MaxTorque = Vector3.new(1e9, 1e9, 1e9)
				flyBG.P = 9e4
				flyBG.CFrame = root.CFrame
				flyBG.Parent = root
			end
			flyHum = hum
			hum.PlatformStand = true
			local md = hum.MoveDirection
			local vel = Vector3.zero
			if md.Magnitude > 0.01 and cam then
				local rel = cam.CFrame:VectorToObjectSpace(md)
				vel = cam.CFrame.LookVector * (-rel.Z) + cam.CFrame.RightVector * rel.X
			end
			local up = 0
			if UserInputService:IsKeyDown(Enum.KeyCode.Space) or hum.Jump then up = up + 1 end
			if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then up = up - 1 end
			vel = vel + Vector3.new(0, up, 0)
			flyBV.Velocity = vel * PL.flySpeed
			if cam then flyBG.CFrame = CFrame.new(root.Position, root.Position + cam.CFrame.LookVector) end
		end
		pcall(function() RunService:UnbindFromRenderStep("KryptonPlayer") end)
		RunService:BindToRenderStep("KryptonPlayer", Enum.RenderPriority.Last.Value + 1, function()
			local cam = workspace.CurrentCamera
			local char = Players.LocalPlayer and Players.LocalPlayer.Character
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			local root = char and char:FindFirstChild("HumanoidRootPart")
			if hum then
				stepWalk(hum)
				stepAutoJump(hum)
				if root then stepFly(hum, root, cam) end
			end
			local killed = Settings.Misc.disableCheat
			if PL.fovOn and not killed and cam then cam.FieldOfView = PL.fov end
			if PL.fullBright and not killed then
				if not origLight then saveLight() end
				applyFullBright()
			elseif origLight and not PL.fullBright or (killed and origLight) then
				restoreLight()
			end
		end)

		---------------------------------------------------------------
		-- VISEUR CENTRAL (crosshair personnalisable)
		---------------------------------------------------------------
		local CH = { on = false, remove = false, style = 3, len = 22, thick = 13, color = Color3.fromRGB(122, 24, 20) }
		do
			local root = Config.GuiRoot
			local old = root and root:FindFirstChild("KryptonCrosshair")
			if old then old:Destroy() end
		end
		local chGui = new("ScreenGui", {
			Name = "KryptonCrosshair", ResetOnSpawn = false, IgnoreGuiInset = true,
			ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 90,
		}, Config.GuiRoot)
		pcall(function() Config.ProtectGui(chGui) end)
		local chHolder = new("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(0, 0), BackgroundTransparency = 1, Visible = false,
		}, chGui)
		local function chPiece(cx, cy, w, hh, round)
			local f = new("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(cx, cy),
				Size = UDim2.fromOffset(w, hh), BackgroundColor3 = CH.color, BorderSizePixel = 0,
			}, chHolder)
			if round then new("UICorner", { CornerRadius = UDim.new(0.5, 0) }, f) end
			return f
		end
		local function chRing(d, th)
			local f = new("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(0, 0),
				Size = UDim2.fromOffset(d, d), BackgroundTransparency = 1, BorderSizePixel = 0,
			}, chHolder)
			new("UICorner", { CornerRadius = UDim.new(0.5, 0) }, f)
			new("UIStroke", { Color = CH.color, Thickness = th, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, f)
		end
		-- Styles : 1 croix avec vide, 2 croix + point, 3 point, 4 cercle + croix, 5 cercle + point
		-- Longueur (1-40) = taille / rayon ; Épaisseur (1-20) = épaisseur des traits
		local function drawCrosshair()
			for _, c in ipairs(chHolder:GetChildren()) do c:Destroy() end
			local L = math.max(2, CH.len)
			local T = math.max(1, math.floor(CH.thick / 3 + 0.5))
			local s = CH.style
			local function cross(gap)
				chPiece(0, -(gap + L / 2), T, L)
				chPiece(0, (gap + L / 2), T, L)
				chPiece(-(gap + L / 2), 0, L, T)
				chPiece((gap + L / 2), 0, L, T)
			end
			if s == 1 then cross(math.max(3, math.floor(L * 0.3)))
			elseif s == 2 then cross(math.max(4, math.floor(L * 0.3))); chPiece(0, 0, T + 1, T + 1, true)
			elseif s == 3 then local d = math.max(2, math.floor(L / 3)); chPiece(0, 0, d, d, true)
			elseif s == 4 then chRing(L * 2, T); cross(0)
			elseif s == 5 then chRing(L * 2, T); chPiece(0, 0, T + 2, T + 2, true)
			end
		end
		-- Retire le crosshair du jeu (curseur + éléments d'interface nommés crosshair/reticle)
		local hiddenCross = {}
		local function applyRemoveCrosshair()
			local lp = Players.LocalPlayer
			local pg = lp and lp:FindFirstChildOfClass("PlayerGui")
			if CH.remove then
				pcall(function() UserInputService.MouseIconEnabled = false end)
				if pg then
					for _, d in ipairs(pg:GetDescendants()) do
						if d:IsA("GuiObject") and not d:IsDescendantOf(gui) and not d:IsDescendantOf(chGui) then
							local n = string.lower(d.Name)
							if (string.find(n, "crosshair") or string.find(n, "reticle") or string.find(n, "viseur")) and d.Visible then
								hiddenCross[d] = true
								d.Visible = false
							end
						end
					end
				end
			else
				pcall(function() UserInputService.MouseIconEnabled = true end)
				for d in pairs(hiddenCross) do
					if d and d.Parent then d.Visible = true end
				end
				hiddenCross = {}
			end
		end
		task.spawn(function()
			while chGui and chGui.Parent do
				chHolder.Visible = CH.on and not Settings.Misc.disableCheat
				if CH.remove and not Settings.Misc.disableCheat then applyRemoveCrosshair() end
				task.wait(0.25)
			end
		end)

		-- Fenêtre de réglages (couleur, style, longueur, épaisseur)
		local chPop = new("Frame", {
			Size = UDim2.fromOffset(446, 296), Position = UDim2.fromOffset(0, 0),
			BackgroundColor3 = Color3.fromRGB(23, 15, 48), BorderSizePixel = 0, Visible = false, ZIndex = 30, Active = true,
		}, pgP)
		chPop:SetAttribute("NoTheme", true)
		corner(chPop, 10)
		stroke(chPop, Color3.fromRGB(52, 38, 103), 1)
		local cH, cS, cV = Color3.toHSV(CH.color)
		local origColor = Color3.fromRGB(235, 52, 36)
		local SVW, SVH = 262, 150
		local svBox = new("Frame", {
			Position = UDim2.fromOffset(12, 12), Size = UDim2.fromOffset(SVW, SVH),
			BackgroundColor3 = Color3.fromHSV(cH, 1, 1), BorderSizePixel = 0, ZIndex = 31,
		}, chPop)
		corner(svBox, 4)
		local svW = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 32 }, svBox)
		corner(svW, 4)
		new("UIGradient", { Transparency = NumberSequence.new(0, 1) }, svW)
		local svB = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0, ZIndex = 33 }, svBox)
		corner(svB, 4)
		new("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(1, 0) }, svB)
		local svCur = new("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(12, 12),
			BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 36,
		}, chPop)
		corner(svCur, 6)
		stroke(svCur, Color3.new(1, 1, 1), 2)
		local hueBar = new("Frame", {
			Position = UDim2.fromOffset(12 + SVW + 10, 12), Size = UDim2.fromOffset(18, SVH),
			BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 31,
		}, chPop)
		corner(hueBar, 3)
		do
			local keys = {}
			for i = 0, 6 do keys[#keys + 1] = ColorSequenceKeypoint.new(i / 6, Color3.fromHSV((i % 6) / 6, 1, 1)) end
			new("UIGradient", { Rotation = 90, Color = ColorSequence.new(keys) }, hueBar)
		end
		local hueCur = new("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(26, 4),
			BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 36,
		}, chPop)
		corner(hueCur, 2)
		-- Aperçu Current / Original
		label(chPop, "Current", 15, UDim2.fromOffset(12 + SVW + 44, 10), UDim2.fromOffset(120, 20), Color3.new(1, 1, 1), Enum.Font.GothamBold).ZIndex = 31
		local curSw = new("Frame", {
			Position = UDim2.fromOffset(12 + SVW + 44, 32), Size = UDim2.fromOffset(100, 22),
			BackgroundColor3 = CH.color, BorderSizePixel = 0, ZIndex = 31,
		}, chPop)
		corner(curSw, 4)
		label(chPop, "Original", 15, UDim2.fromOffset(12 + SVW + 44, 62), UDim2.fromOffset(120, 20), Color3.new(1, 1, 1), Enum.Font.GothamBold).ZIndex = 31
		local origSw = new("TextButton", {
			Position = UDim2.fromOffset(12 + SVW + 44, 84), Size = UDim2.fromOffset(100, 22),
			BackgroundColor3 = origColor, BorderSizePixel = 0, Text = "", AutoButtonColor = false, ZIndex = 31,
		}, chPop)
		corner(origSw, 4)
		-- Fermer
		local closeBtn = new("TextButton", {
			Position = UDim2.fromOffset(12 + SVW + 44, 120), Size = UDim2.fromOffset(100, 28),
			BackgroundColor3 = Color3.fromRGB(40, 29, 81), Text = "OK", Font = Enum.Font.GothamBold, TextSize = 13,
			TextColor3 = Color3.new(1, 1, 1), AutoButtonColor = false, ZIndex = 32,
		}, chPop)
		corner(closeBtn, 6)
		stroke(closeBtn, Color3.fromRGB(117, 111, 152), 1)

		local function refreshColor()
			CH.color = Color3.fromHSV(cH, cS, cV)
			svBox.BackgroundColor3 = Color3.fromHSV(cH, 1, 1)
			svCur.Position = UDim2.fromOffset(12 + cS * SVW, 12 + (1 - cV) * SVH)
			hueCur.Position = UDim2.fromOffset(12 + SVW + 10 + 9, 12 + cH * SVH)
			curSw.BackgroundColor3 = CH.color
			for _, c in ipairs(chHolder:GetChildren()) do
				if c:IsA("Frame") then
					if c.BackgroundTransparency < 1 then c.BackgroundColor3 = CH.color end
					local st = c:FindFirstChildOfClass("UIStroke")
					if st then st.Color = CH.color end
				end
			end
		end
		local function dragArea(btn, onPos)
			local dragging = false
			btn.InputBegan:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					dragging = true; sf.ScrollingEnabled = false; onPos(input)
				end
			end)
			UserInputService.InputChanged:Connect(function(input)
				if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then onPos(input) end
			end)
			UserInputService.InputEnded:Connect(function(input)
				if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
					dragging = false; sf.ScrollingEnabled = true
				end
			end)
		end
		local svBtn = new("TextButton", { Position = UDim2.fromOffset(12, 12), Size = UDim2.fromOffset(SVW, SVH), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 35 }, chPop)
		dragArea(svBtn, function(input)
			cS = math.clamp((input.Position.X - svBox.AbsolutePosition.X) / svBox.AbsoluteSize.X, 0, 1)
			cV = 1 - math.clamp((input.Position.Y - svBox.AbsolutePosition.Y) / svBox.AbsoluteSize.Y, 0, 1)
			refreshColor()
		end)
		local hueBtn = new("TextButton", { Position = UDim2.fromOffset(12 + SVW + 4, 12), Size = UDim2.fromOffset(30, SVH), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 35 }, chPop)
		dragArea(hueBtn, function(input)
			cH = math.min(math.clamp((input.Position.Y - hueBar.AbsolutePosition.Y) / hueBar.AbsoluteSize.Y, 0, 1), 0.999)
			refreshColor()
		end)
		origSw.MouseButton1Click:Connect(function()
			cH, cS, cV = Color3.toHSV(origColor)
			cH = math.min(cH, 0.999)
			refreshColor()
		end)

		-- Les 5 styles
		local styleBtns = {}
		local function paintStyles()
			for i, b in ipairs(styleBtns) do
				local st = b:FindFirstChildOfClass("UIStroke")
				if st then st.Color = (i == CH.style) and Color3.fromRGB(80, 220, 110) or Color3.fromRGB(40, 29, 81) end
			end
		end
		local SBW = 80
		for i = 1, 5 do
			local b = new("TextButton", {
				Position = UDim2.fromOffset(12 + (i - 1) * (SBW + 6), 170), Size = UDim2.fromOffset(SBW, 34),
				BackgroundColor3 = Color3.fromRGB(27, 18, 54), Text = "", AutoButtonColor = false, ZIndex = 31,
			}, chPop)
			corner(b, 6)
			stroke(b, Color3.fromRGB(40, 29, 81), 1.5)
			local red = Color3.fromRGB(140, 24, 20)
			local function p(cx, cy, w, hh, round)
				local f = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, cx, 0.5, cy), Size = UDim2.fromOffset(w, hh), BackgroundColor3 = red, BorderSizePixel = 0, ZIndex = 32 }, b)
				if round then new("UICorner", { CornerRadius = UDim.new(0.5, 0) }, f) end
			end
			local function r(d)
				local f = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(d, d), BackgroundTransparency = 1, ZIndex = 32 }, b)
				new("UICorner", { CornerRadius = UDim.new(0.5, 0) }, f)
				new("UIStroke", { Color = red, Thickness = 1.2 }, f)
			end
			if i == 1 or i == 2 then
				p(0, -9, 1, 8); p(0, 9, 1, 8); p(-9, 0, 8, 1); p(9, 0, 8, 1)
				if i == 2 then p(0, 0, 3, 3, true) end
			elseif i == 3 then p(0, 0, 3, 3, true)
			elseif i == 4 then r(22); p(0, 0, 1, 22); p(0, 0, 22, 1)
			else r(22); p(0, 0, 3, 3, true) end
			b.MouseButton1Click:Connect(function()
				CH.style = i
				paintStyles()
				drawCrosshair()
			end)
			styleBtns[i] = b
		end
		paintStyles()

		-- Sliders de la fenêtre : Longueur / Épaisseur (même style que tous les sliders)
		local function popScroll(on) sf.ScrollingEnabled = not on end
		barSlider(chPop, 12, 214, 422, 30, "chLength", 4, 40, 1,
			function(v) return tostring(math.floor(v)) end,
			function() return CH.len end,
			function(v) CH.len = v; drawCrosshair(); refreshColor() end, popScroll)
		barSlider(chPop, 12, 252, 422, 30, "chThick", 1, 20, 1,
			function(v) return tostring(math.floor(v)) end,
			function() return CH.thick end,
			function(v) CH.thick = v; drawCrosshair(); refreshColor() end, popScroll)

		local function closePop() chPop.Visible = false end
		closeBtn.MouseButton1Click:Connect(closePop)
		pgP:GetPropertyChangedSignal("Visible"):Connect(function() if not pgP.Visible then closePop() end end)
		refreshColor()
		drawCrosshair()
		refreshColor()

		section(1, "plSecCamera")
		toggle(2, "plFovToggle", "plFovToggleDesc", "fovOn", function(on)
			local cam = workspace.CurrentCamera
			if on then
				if cam then origFov = cam.FieldOfView end
			elseif cam then
				cam.FieldOfView = origFov
			end
		end)
		slider(3, "plFovSlider", 30, 120, 1, "fov")
		section(4, "plSecLight")
		toggle(5, "plFullBright", "plFullBrightDesc", "fullBright", function(on)
			if not on then restoreLight() end
		end)
		section(6, "plSecMove")
		if Config.Feature("speedHack") then
			-- Flick : pas de WalkSpeed ni de Fly, seulement Speed Hack (vitesse fixe 28)
			toggle(7, "plSpeedHack", nil, "speedHack")
			if Config.Feature("autoJump") then
				toggle(8, "plAutoJump", nil, "autoJump")
			end
		else
			toggle(7, "plWalk", "plWalkDesc", "wsOn")
			slider(8, "plWalkSlider", 16, 200, 1, "ws")
			toggle(9, "plFly", "plFlyDesc", "flyOn", function(on)
				if not on then stopFly() end
			end)
			slider(10, "plFlySlider", 10, 200, 1, "flySpeed")
		end
		section(11, "plSecCrosshair")
		toggle(12, "plCrosshair", nil, "chOn", function(on)
			CH.on = on
			chHolder.Visible = on
		end, function() chPop.Visible = not chPop.Visible end, 40)
		toggle(13, "plCrosshairRemove", nil, "chRemove", function(on)
			CH.remove = on
			applyRemoveCrosshair()
		end, nil, 40)

		---------------------------------------------------------------
		-- SKIN CHANGER (visuel local, mode Urban, rangs VIP+)
		-- Construit dans un pcall : une erreur ici ne casse jamais le reste du menu.
		---------------------------------------------------------------
		if Config.SkinChangerAllowed() then
		local okSk, errSk = pcall(function()
			local t0 = os.clock()
			local RS = game:GetService("ReplicatedStorage")
			local lpSk = Players.LocalPlayer

			-- Catalogue : id (SurfaceAppearance de ReplicatedStorage.Weapons), nom EN, nom FR
			local SKINS = {
				{ "GoldSA", "Gold", "Or" }, { "RubySA", "Ruby", "Rubis" }, { "ZebraSA", "Zebra", "Zèbre" },
				{ "LeopardSA", "Leopard", "Léopard" }, { "UrbanSA", "Urban", "Urbain" }, { "ForestSA", "Forest", "Forêt" },
				{ "SwampSA", "Swamp", "Marais" }, { "TartanSA", "Tartan", "Tartan" }, { "TagsSA", "Tags", "Tags" },
				{ "DamascusSA", "Damascus", "Damas" }, { "MidnightSA", "Midnight", "Minuit" },
				{ "GlossWhiteSA", "Gloss White", "Brillant blanc" }, { "GlossBlackSA", "Gloss Black", "Brillant noir" },
				{ "GlossBlueSA", "Gloss Blue", "Brillant bleu" }, { "GlossPurpleSA", "Gloss Purple", "Brillant violet" },
				{ "GlossGreenSA", "Gloss Green", "Brillant vert" },
				{ "VoidSA", "Void", "Void" }, { "DarkMatterSA", "Dark Matter", "Matière noire" },
				{ "AbyssSA", "Abyss", "Abysses" }, { "ToxicSA", "Toxic", "Toxique" }, { "EmberSA", "Ember", "Braise" },
				{ "HellspawnSA", "Hellspawn", "Hellspawn" }, { "DataSA", "Data", "Data" },
				{ "SolarWindSA", "Solar Wind", "Vent solaire" }, { "ShootingStarsSA", "Shooting Stars", "Étoiles filantes" },
				{ "RankChampionSA", "Champion", "Champion" }, { "RankDiamondSA", "Diamond", "Diamant" },
				{ "RankRubySA", "Rank Ruby", "Rang Rubis" }, { "RankGoldSA", "Rank Gold", "Rang Or" },
				{ "RankSilverSA", "Rank Silver", "Rang Argent" }, { "RankBronzeSA", "Rank Bronze", "Rang Bronze" },
				{ "RankTop1SA", "Top 1", "Top 1" }, { "RankTop100SA", "Top 100", "Top 100" },
				{ "ClanTop1SA", "Clan Top 1", "Clan Top 1" }, { "ClanTop2SA", "Clan Top 2", "Clan Top 2" },
				{ "ClanTop3SA", "Clan Top 3", "Clan Top 3" },
			}
			for _, sk in ipairs(SKINS) do
				Lang.EN["sk_" .. sk[1]] = sk[2]
				Lang.FR["sk_" .. sk[1]] = sk[3]
			end
			local DISPLAY = { AK = "AK-47" }
			local function dispName(w) return DISPLAY[w] or w end

			---------------------------------------------------------
			-- Module d'application visuelle (par arme)
			---------------------------------------------------------
			do
				local old = getgenv and getgenv().KryptonSkinFX
				if old then pcall(old.Stop or old.Clear) end
			end
			local SkinFX = { choice = {}, alive = true, orig = setmetatable({}, { __mode = "k" }) }
			pcall(function() if getgenv then getgenv().KryptonSkinFX = SkinFX end end)

			-- Arme réellement en main : FX[nom du Tool], uniquement si le modèle est près de nous
			local function activeModel()
				local char = lpSk.Character
				local root = char and char:FindFirstChild("HumanoidRootPart")
				local tool = char and char:FindFirstChildOfClass("Tool")
				local fx = workspace:FindFirstChild("FX")
				local m = tool and fx and fx:FindFirstChild(tool.Name)
				if m and root and m:IsA("Model") then
					local mp = m:FindFirstChildWhichIsA("MeshPart", true)
					if mp and (mp.Position - root.Position).Magnitude < 15 then return m, tool.Name end
				end
			end
			local function skRestore(mp)
				local mine = mp:FindFirstChild("SK5SA")
				if mine then mine:Destroy() end
				local o = SkinFX.orig[mp]
				if o then
					if o.sa and not o.sa.Parent then o.sa.Parent = mp end
					mp.TextureID, mp.Color, mp.Material = o.tex, o.col, o.mat
					SkinFX.orig[mp] = nil
				end
			end
			-- Un skin = { kind = "sa" (SurfaceAppearance) | "model" (modèle du jeu), ref, id }.
			-- SkinFX.game[id] : skins du jeu (ReplicatedStorage.WeaponSkins), remplis au chargement.
			SkinFX.game = {}
			local function recFor(id)
				local g = SkinFX.game[id]
				if g then return g end
				local wf = RS:FindFirstChild("Weapons")
				local sa = wf and wf:FindFirstChild(id)
				if sa and sa:IsA("SurfaceAppearance") then return { kind = "sa", ref = sa, id = id } end
			end
			-- Apparence à poser sur une pièce (partName) de l'arme : SurfaceAppearance, ou texture/couleur/matériau
			local function specFor(rec, partName)
				rec.specs = rec.specs or {}
				local cached = rec.specs[partName]
				if cached ~= nil then return cached or nil end
				local spec = false
				if rec.kind == "sa" then
					spec = { sa = rec.ref, key = rec.id }
				else
					local ref = rec.ref
					local part = ref:IsA("BasePart") and ref or ref:FindFirstChild(partName, true)
					if part and not part:IsA("BasePart") then part = nil end
					local sa = part and part:FindFirstChildOfClass("SurfaceAppearance")
					if not sa and not part then sa = ref:FindFirstChildWhichIsA("SurfaceAppearance", true) end
					if sa then
						spec = { sa = sa, key = rec.id .. "|" .. partName }
					elseif part and part:IsA("MeshPart") then
						spec = { tex = part.TextureID, col = part.Color, mat = part.Material, key = rec.id .. "|" .. partName }
					end
				end
				rec.specs[partName] = spec
				return spec or nil
			end
			local function applySpec(mp, spec, lite)
				if spec.sa then
					mp.TextureID = ""
					mp.Color = Color3.new(1, 1, 1)
					mp.Material = Enum.Material.Plastic
					local c = spec.sa:Clone()
					c.Name = "SK5SA"
					c:SetAttribute("skin", spec.key)
					if lite then
						pcall(function() c.NormalMap = "" c.MetalnessMap = "" c.RoughnessMap = "" end)
					end
					c.Parent = mp
				else
					mp.TextureID = spec.tex or ""
					mp.Color = spec.col or Color3.new(1, 1, 1)
					mp.Material = spec.mat or Enum.Material.Plastic
				end
			end
			local function skApply(mp, spec)
				if not SkinFX.orig[mp] then
					local sa = mp:FindFirstChildOfClass("SurfaceAppearance")
					SkinFX.orig[mp] = { tex = mp.TextureID, col = mp.Color, mat = mp.Material, sa = sa }
					if sa then sa.Parent = nil end
				end
				local mine = mp:FindFirstChild("SK5SA")
				if spec.sa then
					if mp.TextureID ~= "" then mp.TextureID = "" end
					if mine and mine:GetAttribute("skin") == spec.key then return end
					if mine then mine:Destroy() end
					applySpec(mp, spec)
				else
					if mine then mine:Destroy() end
					if mp.TextureID ~= (spec.tex or "") then mp.TextureID = spec.tex or "" end
					if mp.Color ~= spec.col then mp.Color = spec.col end
					if mp.Material ~= spec.mat then mp.Material = spec.mat end
				end
			end
			function SkinFX.SetChoice(weapon, id)
				SkinFX.choice[weapon] = id
				if not id then
					local fx = workspace:FindFirstChild("FX")
					local m = fx and fx:FindFirstChild(weapon)
					if m then
						for _, mp in ipairs(m:GetDescendants()) do
							if mp:IsA("MeshPart") then skRestore(mp) end
						end
					end
				end
			end
			function SkinFX.Stop()
				SkinFX.alive = false
				for mp in pairs(SkinFX.orig) do skRestore(mp) end
			end
			SkinFX.Clear = SkinFX.Stop
			task.spawn(function()
				while SkinFX.alive do
					local blocked = Settings.Misc.disableCheat or not Config.SkinChangerAllowed()
					if blocked then
						for mp in pairs(SkinFX.orig) do skRestore(mp) end
					elseif next(SkinFX.choice) or next(SkinFX.orig) then
						local m, name = activeModel()
						if m then
							local id = SkinFX.choice[name]
							local rec = id and recFor(id)
							for _, mp in ipairs(m:GetDescendants()) do
								if mp:IsA("MeshPart") then
									local spec = rec and specFor(rec, mp.Name)
									if spec then pcall(skApply, mp, spec) elseif SkinFX.orig[mp] then skRestore(mp) end
								end
							end
						end
					end
					task.wait(0.1)
				end
			end)

			---------------------------------------------------------
			-- Aperçus 3D réels (ViewportFrame) : modèle de ReplicatedStorage.WeaponVisuals + skin
			---------------------------------------------------------
			local function mk(class, props, parent)
				local o = Instance.new(class)
				for k, v in pairs(props) do o[k] = v end
				o.Parent = parent
				return o
			end
			local cleanCache = {}
			local WV = nil
			local function measure(mdl)
				local biggest, bv = nil, -1
				for _, d in ipairs(mdl:GetDescendants()) do
					if d:IsA("BasePart") then
						local v = d.Size.X * d.Size.Y * d.Size.Z
						if v > bv then bv, biggest = v, d end
					end
				end
				if not biggest then return nil end
				local rot = biggest.CFrame.Rotation
				local mn = Vector3.new(math.huge, math.huge, math.huge)
				local mx = Vector3.new(-math.huge, -math.huge, -math.huge)
				for _, d in ipairs(mdl:GetDescendants()) do
					if d:IsA("BasePart") then
						local hs = d.Size / 2
						for sx = -1, 1, 2 do
							for sy = -1, 1, 2 do
								for sz = -1, 1, 2 do
									local lp = rot:VectorToObjectSpace(d.CFrame:PointToWorldSpace(Vector3.new(sx * hs.X, sy * hs.Y, sz * hs.Z)))
									mn = Vector3.new(math.min(mn.X, lp.X), math.min(mn.Y, lp.Y), math.min(mn.Z, lp.Z))
									mx = Vector3.new(math.max(mx.X, lp.X), math.max(mx.Y, lp.Y), math.max(mx.Z, lp.Z))
								end
							end
						end
					end
				end
				local size = mx - mn
				local center = rot:VectorToWorldSpace((mn + mx) / 2)
				local axes = { rot.RightVector, rot.UpVector, rot.LookVector }
				local dims = { size.X, size.Y, size.Z }
				local idx = { 1, 2, 3 }
				table.sort(idx, function(a, b) return dims[a] < dims[b] end)
				local viewAxis, upAxis, longAxis = axes[idx[1]], axes[idx[2]], axes[idx[3]]
				if upAxis.Y < 0 then upAxis = -upAxis end
				local function findPart(names)
					for _, n in ipairs(names) do
						local pp = mdl:FindFirstChild(n, true)
						if pp and pp:IsA("BasePart") then return pp end
					end
				end
				-- canon à gauche de l'image (comme sur ta capture) quand on trouve la crosse et le canon
				local barrelDir = longAxis
				local stock = findPart({ "Stock", "Butt" })
				local front = findPart({ "Barrel", "Front Sight", "Handguard", "Muzzle" })
				if stock and front then
					barrelDir = ((front.Position - stock.Position):Dot(longAxis) >= 0) and longAxis or -longAxis
				end
				local sgn = 1
				if ((-viewAxis * sgn):Cross(upAxis)):Dot(barrelDir) > 0 then sgn = -1 end
				local dist = math.max(dims[idx[3]] * 1.45, dims[idx[2]] * 2.9) + dims[idx[1]] / 2
				return CFrame.lookAt(center + viewAxis * sgn * dist, center, upAxis)
			end
			local function getClean(weapon)
				local c = cleanCache[weapon]
				if c ~= nil then return c or nil end
				local src = WV and WV:FindFirstChild(weapon)
				if not src then cleanCache[weapon] = false return nil end
				local mdl = Instance.new("Model")
				if src:IsA("BasePart") then
					src:Clone().Parent = mdl
				else
					for _, ch in ipairs(src:GetChildren()) do ch:Clone().Parent = mdl end
				end
				for _, d in ipairs(mdl:GetDescendants()) do
					if d:IsA("LuaSourceContainer") or d:IsA("Sound") or d:IsA("ParticleEmitter") or d:IsA("Light")
						or d:IsA("Beam") or d:IsA("Trail") or d:IsA("Humanoid") then
						d:Destroy()
					end
				end
				for _, d in ipairs(mdl:GetDescendants()) do
					if d:IsA("SurfaceAppearance") then
						pcall(function() d.NormalMap = "" d.MetalnessMap = "" d.RoughnessMap = "" end)
					end
				end
				local n = 0
				for _, d in ipairs(mdl:GetDescendants()) do
					if d:IsA("BasePart") then
						if d.Transparency >= 0.95 then d:Destroy() else n = n + 1; d.Anchored = true end
					end
				end
				local cam = (n > 0) and measure(mdl) or nil
				if not cam then mdl:Destroy() cleanCache[weapon] = false return nil end
				c = { mdl = mdl, cam = cam }
				cleanCache[weapon] = c
				return c
			end

			---------------------------------------------------------
			-- Interface : Type (menu déroulant) + recherche + grille d'aperçus
			---------------------------------------------------------
			local cur = { weapon = nil }
			local tiles = {}
			local ready = false
			local closeDD = function() end

			local pSkin = new("Frame", {
				Position = UDim2.fromOffset(0, 68), Size = UDim2.fromOffset(446, 242),
				BackgroundTransparency = 1, Visible = false,
			}, pgP)

			local typeRow = new("Frame", { Size = UDim2.fromOffset(W, 34), BackgroundTransparency = 1 }, pSkin)
			reg(label(typeRow, "", 15, UDim2.fromOffset(4, 0), UDim2.fromOffset(100, 34), C.text, Enum.Font.GothamBold), "skType")
			local ddBtn = new("TextButton", {
				AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(170, 28),
				BackgroundColor3 = Color3.fromRGB(33, 23, 67), BackgroundTransparency = 0.3, Text = "", AutoButtonColor = false,
			}, typeRow)
			corner(ddBtn, 8)
			stroke(ddBtn, C.stroke, 1, 0.5)
			local ddLbl = label(ddBtn, "...", 13, UDim2.fromOffset(10, 0), UDim2.new(1, -34, 1, 0), C.text, Enum.Font.GothamBold)
			label(ddBtn, "▾", 13, UDim2.new(1, -24, 0, 0), UDim2.fromOffset(18, 28), C.muted, Enum.Font.GothamBold, Enum.TextXAlignment.Center)

			local searchBox = new("TextBox", {
				Position = UDim2.fromOffset(0, 38), Size = UDim2.fromOffset(W, 28), BackgroundColor3 = Color3.fromRGB(28, 19, 56),
				BorderSizePixel = 0, Text = "", PlaceholderText = S("skSearch"), PlaceholderColor3 = C.muted,
				TextColor3 = C.text, Font = Enum.Font.Gotham, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left,
				ClearTextOnFocus = false,
			}, pSkin)
			corner(searchBox, 8)
			stroke(searchBox, C.stroke, 1, 0.5)
			new("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }, searchBox)

			local grid = new("ScrollingFrame", {
				Position = UDim2.fromOffset(0, 72), Size = UDim2.fromOffset(446, 170), BackgroundTransparency = 1,
				BorderSizePixel = 0, ScrollBarThickness = 2, ScrollBarImageColor3 = Color3.fromRGB(86, 82, 114),
				AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.fromOffset(0, 0),
				ScrollingDirection = Enum.ScrollingDirection.Y,
			}, pSkin)
			mk("UIGridLayout", {
				CellSize = UDim2.fromOffset(140, 98), CellPadding = UDim2.fromOffset(9, 8), SortOrder = Enum.SortOrder.LayoutOrder,
			}, grid)
			mk("UIPadding", { PaddingBottom = UDim.new(0, 8) }, grid)
			local emptyLbl = reg(label(pSkin, "", 12, UDim2.fromOffset(0, 110), UDim2.fromOffset(W, 20), C.muted, Enum.Font.GothamMedium, Enum.TextXAlignment.Center), "skLoading")

			local ddPop = new("ScrollingFrame", {
				Position = UDim2.fromOffset(W - 170, 34), Size = UDim2.fromOffset(170, 150), BackgroundColor3 = Color3.fromRGB(23, 15, 48),
				BorderSizePixel = 0, Visible = false, ZIndex = 40, ScrollBarThickness = 2,
				AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.fromOffset(0, 0),
			}, pSkin)
			corner(ddPop, 8)
			stroke(ddPop, C.stroke, 1, 0.2)
			mk("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }, ddPop)
			closeDD = function() ddPop.Visible = false end
			ddBtn.MouseButton1Click:Connect(function() ddPop.Visible = not ddPop.Visible end)

			-- sélection
			local function chosen() return SkinFX.choice[cur.weapon] or "none" end
			local function refreshSelection()
				local c = chosen()
				for _, t in ipairs(tiles) do
					local on = (t.id == c)
					t.stroke.Color = on and ACCENT or C.stroke
					t.stroke.Thickness = on and 1.8 or 1
					t.stroke.Transparency = on and 0 or 0.5
				end
			end
			local function pick(id)
				local w = cur.weapon
				if not w then return end
				closeDD()
				if id == "none" then id = nil end
				if id and SkinFX.choice[w] == id then id = nil end
				SkinFX.SetChoice(w, id)
				refreshSelection()
				local status
				if Settings.Misc.disableCheat then status = S("skBlocked")
				elseif id then status = S("sk_" .. id)
				else status = S("skRemoved") end
				showOptionToast(S("skSkinChanger") .. " · " .. dispName(w), nil, status)
			end
			LivePainters[#LivePainters + 1] = function()
				if not pSkin.Parent then return false end
				refreshSelection()
			end

			-- aperçus : créés seulement pour les tuiles visibles (économise le GPU sur mobile)
			local function buildPreview(tile)
				if tile.vp or not tile.frame.Parent then return end
				local c = getClean(cur.weapon)
				if not c then return end
				local vp = mk("ViewportFrame", {
					Name = "VP", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1),
					Ambient = Color3.fromRGB(190, 190, 195), LightColor = Color3.new(1, 1, 1),
					LightDirection = Vector3.new(-0.4, -1, -0.6),
				}, tile.img)
				local cam = mk("Camera", { FieldOfView = 25, CFrame = c.cam }, vp)
				vp.CurrentCamera = cam
				local m = c.mdl:Clone()
				local rec = (tile.id ~= "none") and recFor(tile.id) or nil
				if rec then
					for _, d in ipairs(m:GetDescendants()) do
						if d:IsA("MeshPart") then
							local spec = specFor(rec, d.Name)
							if spec then
								for _, ch in ipairs(d:GetChildren()) do
									if ch:IsA("SurfaceAppearance") then ch:Destroy() end
								end
								applySpec(d, spec, true)
							end
						end
					end
				end
				m.Parent = vp
				tile.vp = vp
			end
			local function dropPreview(tile)
				if tile.vp then tile.vp:Destroy() tile.vp = nil end
			end
			local pending = false
			local function updateVisible()
				if pending then return end
				pending = true
				task.spawn(function()
					task.wait(0.05)
					pending = false
					local top = grid.AbsolutePosition.Y
					local bot = top + grid.AbsoluteSize.Y
					local shown = pgP.Visible and pSkin.Visible
					local built = 0
					for _, t in ipairs(tiles) do
						local y = t.frame.AbsolutePosition.Y
						if shown and y + 98 > top - 110 and y < bot + 110 then
							if not t.vp then
								buildPreview(t)
								built = built + 1
								if built % 3 == 0 then task.wait() end
							end
						else
							dropPreview(t)
						end
					end
				end)
			end
			grid:GetPropertyChangedSignal("CanvasPosition"):Connect(updateVisible)
			pSkin:GetPropertyChangedSignal("Visible"):Connect(updateVisible)
			pgP:GetPropertyChangedSignal("Visible"):Connect(function()
				if not pgP.Visible then closeDD() end
				updateVisible()
			end)

			local availSkins = {}
			local gameByWeapon = {} -- [arme] = { { id, nomEN, nomFR }, ... } (skins du jeu)
			local function rebuildTiles()
				for _, t in ipairs(tiles) do dropPreview(t) t.frame:Destroy() end
				tiles = {}
				grid.CanvasPosition = Vector2.zero
				if not cur.weapon then return end
				local q = string.lower(searchBox.Text or "")
				local order = 0
				local function add(id, key, isNew)
					local shownName = string.lower(S(key))
					if q ~= "" and not string.find(shownName, q, 1, true) and not string.find(string.lower(id), q, 1, true) then return end
					order = order + 1
					local f = mk("Frame", {
						BackgroundColor3 = Color3.fromRGB(33, 23, 67), BackgroundTransparency = 0.3, BorderSizePixel = 0,
						LayoutOrder = order, ClipsDescendants = true,
					}, grid)
					mk("UICorner", { CornerRadius = UDim.new(0, 8) }, f)
					local st = mk("UIStroke", { Color = C.stroke, Thickness = 1, Transparency = 0.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, f)
					local img = mk("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 70) }, f)
					local title = mk("TextLabel", {
						BackgroundTransparency = 1, Position = UDim2.fromOffset(4, 72), Size = UDim2.new(1, -8, 0, 22),
						Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = C.text, Text = S(key),
						TextTruncate = Enum.TextTruncate.AtEnd,
					}, f)
					local btn = mk("TextButton", { BackgroundTransparency = 1, Text = "", Size = UDim2.fromScale(1, 1), ZIndex = 5 }, f)
					btn.MouseButton1Click:Connect(function() pick(id) end)
					local badge = nil
					if isNew then
						badge = mk("TextLabel", {
							AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -5, 0, 5), Size = UDim2.fromOffset(52, 14),
							BackgroundColor3 = Color3.fromRGB(60, 200, 110), BorderSizePixel = 0, Font = Enum.Font.GothamBold,
							TextSize = 9, TextColor3 = Color3.fromRGB(21, 13, 43), Text = S("skNew"), ZIndex = 3,
						}, f)
						mk("UICorner", { CornerRadius = UDim.new(0, 7) }, badge)
					end
					btn.MouseButton1Down:Connect(function() f.BackgroundTransparency = 0.1 end)
					btn.MouseButton1Up:Connect(function() f.BackgroundTransparency = 0.3 end)
					btn.MouseLeave:Connect(function() f.BackgroundTransparency = 0.3 end)
					tiles[#tiles + 1] = { frame = f, img = img, title = title, stroke = st, id = id, key = key, badge = badge }
				end
				add("none", "skDefault")
				for _, sk in ipairs(gameByWeapon[cur.weapon] or {}) do add(sk[1], "sk_" .. sk[1], false) end
				for _, sk in ipairs(availSkins) do add(sk[1], "sk_" .. sk[1], sk.isNew) end
				emptyLbl.Visible = (#tiles == 0)
				if #tiles == 0 then emptyLbl.Text = S("skEmpty") end
				refreshSelection()
				updateVisible()
			end
			searchBox.Focused:Connect(function() closeDD() end)
			local tok = 0
			searchBox:GetPropertyChangedSignal("Text"):Connect(function()
				tok = tok + 1
				local my = tok
				task.delay(0.3, function() if my == tok and ready then rebuildTiles() end end)
			end)
			onLang[#onLang + 1] = function()
				searchBox.PlaceholderText = S("skSearch")
				for _, t in ipairs(tiles) do
					t.title.Text = S(t.key)
					if t.badge then t.badge.Text = S("skNew") end
				end
				if #tiles == 0 and ready then emptyLbl.Text = S("skEmpty") end
			end

			-- sous-onglets : le contenu actuel devient « General »
			sf.Position = UDim2.fromOffset(0, 68)
			sf.Size = UDim2.fromOffset(446, 242)
			makeSubTabs(pgP, { "subGeneral", "subSkin" }, function(idx)
				closePop()
				closeDD()
				sf.Visible = (idx == 1)
				pSkin.Visible = (idx == 2)
			end)

			-- chargement asynchrone (ne bloque jamais la construction du menu)
			local weaponSet, ddItems = {}, {}
			local function setWeapon(w)
				cur.weapon = w
				ddLbl.Text = dispName(w)
				for w2, b2 in pairs(ddItems) do b2.TextColor3 = (w2 == w) and ACCENT or C.text end
				closeDD()
				rebuildTiles()
			end
			-- ouvrir l'onglet : se place sur l'arme actuellement en main
			pSkin:GetPropertyChangedSignal("Visible"):Connect(function()
				if not (pSkin.Visible and ready) then return end
				local char = lpSk.Character
				local tool = char and char:FindFirstChildOfClass("Tool")
				if tool and tool.Name ~= cur.weapon and weaponSet[tool.Name] then setWeapon(tool.Name) end
			end)
			task.spawn(function()
				local lastTool
				while SkinFX.alive do
					task.wait(0.4)
					local char = lpSk.Character
					local tool = char and char:FindFirstChildOfClass("Tool")
					local tn = tool and tool.Name
					if tn ~= lastTool then
						lastTool = tn
						if ready and pSkin.Visible and tn and weaponSet[tn] and tn ~= cur.weapon then setWeapon(tn) end
					end
				end
			end)
			local function prettify(n)
				local r = n:gsub("SA%d*$", "")
				r = r:gsub("_", " ")
				r = r:gsub("(%l)(%u)", "%1 %2")
				r = r:gsub("(%a)(%d)", "%1 %2")
				if r == "" then r = n end
				return r
			end
			local FRW = {
				Skeleton = "Squelette", Bone = "Os", Bones = "Os", Red = "Rouge", Green = "Vert", Blue = "Bleu",
				Yellow = "Jaune", Orange = "Orange", Purple = "Violet", Pink = "Rose", White = "Blanc", Black = "Noir",
				Gold = "Or", Golden = "Doré", Silver = "Argent", Ghost = "Fantôme", Pumpkin = "Citrouille",
				Christmas = "Noël", Winter = "Hiver", Snow = "Neige", Ice = "Glace", Fire = "Feu", Dark = "Sombre",
				Light = "Lumière", Rainbow = "Arc-en-ciel", Camo = "Camouflage", Neon = "Néon", Candy = "Bonbon",
			}
			local function frName(en)
				local words = {}
				for word in en:gmatch("%S+") do words[#words + 1] = FRW[word] or word end
				return table.concat(words, " ")
			end

			-- Skins du jeu : ReplicatedStorage.WeaponSkins, rangés automatiquement par arme.
			-- Reconnaît <Arme>/<Skin>, <Arme>_<Skin>, <Skin>_<Arme> (dossiers, modèles ou SurfaceAppearance).
			local function loadGameSkins(wsk, weapons)
				local byLen = {}
				for _, w in ipairs(weapons) do byLen[#byLen + 1] = w end
				table.sort(byLen, function(a, b) return #a > #b end)
				local function matchWeapon(name)
					local nl = string.lower(name)
					for _, w in ipairs(byLen) do
						if nl == string.lower(w) then return w end
					end
					for _, w in ipairs(byLen) do
						local wl = string.lower(w)
						if #nl > #wl then
							if string.sub(nl, 1, #wl) == wl and not string.sub(name, #wl + 1, #wl + 1):match("%l") then return w end
							if string.sub(nl, -#wl) == wl and not string.sub(name, -#wl - 1, -#wl - 1):match("%w") then return w end
						end
					end
				end
				local function hasParts(x) return x:IsA("MeshPart") or x:FindFirstChildWhichIsA("MeshPart", true) ~= nil end
				local prefix = RS:GetFullName() .. "."
				local total, orphan = 0, 0
				local function addSkin(inst, w, label)
					if not w then orphan = orphan + 1 return end
					local id = "gs:" .. string.sub(inst:GetFullName(), #prefix + 1)
					if SkinFX.game[id] then return end
					local base = label
					local wl = string.lower(w)
					local bl = string.lower(base)
					if string.sub(bl, 1, #wl + 1) == wl .. "_" or string.sub(bl, 1, #wl + 1) == wl .. " " then base = string.sub(base, #wl + 2)
					elseif string.sub(bl, -#wl - 1) == "_" .. wl or string.sub(bl, -#wl - 1) == " " .. wl then base = string.sub(base, 1, -#wl - 2) end
					local en = prettify(base)
					if en == "" then en = base end
					local fr = frName(en)
					Lang.EN["sk_" .. id] = en
					Lang.FR["sk_" .. id] = fr
					SkinFX.game[id] = { kind = inst:IsA("SurfaceAppearance") and "sa" or "model", ref = inst, id = id, weapon = w }
					local list = gameByWeapon[w]
					if not list then list = {} gameByWeapon[w] = list end
					list[#list + 1] = { id, en, fr }
					total = total + 1
				end
				local function scan(parent, ctx)
					for _, c in ipairs(parent:GetChildren()) do
						local w = matchWeapon(c.Name) or ctx
						local lname = string.lower(c.Name)
						if lname == "mods" or lname == "attachments" or lname == "mod" then
							-- accessoires (chargeurs, lasers, viseurs...) : pas des skins
						elseif c:IsA("SurfaceAppearance") then
							addSkin(c, w, (w and string.lower(c.Name) == string.lower(w)) and parent.Name or c.Name)
						elseif c:IsA("Folder") or c:IsA("Configuration") then
							scan(c, w)
						elseif c:IsA("Model") or c:IsA("BasePart") then
							local container = c:IsA("Model") and not c:FindFirstChildWhichIsA("BasePart")
								and (c:FindFirstChildWhichIsA("Model") or c:FindFirstChildWhichIsA("Folder"))
							if container then
								scan(c, w)
							elseif c:IsA("BasePart") or c:FindFirstChildWhichIsA("BasePart", true) or c:FindFirstChildWhichIsA("SurfaceAppearance", true) then
								addSkin(c, w, (w and string.lower(c.Name) == string.lower(w)) and parent.Name or c.Name)
							end
						end
					end
				end
				scan(wsk, nil)
				for _, list in pairs(gameByWeapon) do
					table.sort(list, function(x, y) return x[2] < y[2] end)
				end
				-- diagnostic (console) : arborescence + nombre de skins par arme, pour ajuster si la structure diffère
				local tree = {}
				local function dump(inst, depth)
					if depth > 3 then return end
					for _, ch in ipairs(inst:GetChildren()) do
						if #tree >= 80 then return end
						tree[#tree + 1] = string.rep("  ", depth) .. ch.Name .. " [" .. ch.ClassName .. "]"
						dump(ch, depth + 1)
					end
				end
				dump(wsk, 0)
				warn("SK5> WeaponSkins (arborescence):\n" .. table.concat(tree, "\n"))
				pcall(function() if setclipboard then setclipboard(table.concat(tree, "\n")) end end)
				local cnt = {}
				for w, list in pairs(gameByWeapon) do cnt[#cnt + 1] = w .. "=" .. #list end
				table.sort(cnt)
				warn(("SK5> skins du jeu: %d rattachés à une arme (%s), %d non rattachés"):format(total, table.concat(cnt, ", "), orphan))
			end

			task.spawn(function()
				local okI, errI = pcall(function()
					local wf = RS:WaitForChild("Weapons", 20)
					WV = RS:WaitForChild("WeaponVisuals", 10)
					if not wf then error("ReplicatedStorage.Weapons introuvable") end

					-- nouveaux skins : tout SurfaceAppearance de Weapons absent du catalogue (détection automatique)
					local known = {}
					for _, sk in ipairs(SKINS) do known[sk[1]] = true end
					local newList = {}
					for _, d in ipairs(wf:GetChildren()) do
						if d:IsA("SurfaceAppearance") and not known[d.Name] then
							local en = prettify(d.Name)
							local fr = frName(en)
							Lang.EN["sk_" .. d.Name] = en
							Lang.FR["sk_" .. d.Name] = fr
							newList[#newList + 1] = { d.Name, en, fr, isNew = true }
						end
					end
					table.sort(newList, function(x, y) return x[1] < y[1] end)
					for _, sk in ipairs(newList) do availSkins[#availSkins + 1] = sk end
					for _, sk in ipairs(SKINS) do
						if wf:FindFirstChild(sk[1]) then availSkins[#availSkins + 1] = sk end
					end
					if #newList > 0 then
						local nm = {}
						for _, sk in ipairs(newList) do nm[#nm + 1] = sk[1] end
						warn("SK5> nouveaux skins (" .. #newList .. "): " .. table.concat(nm, ", "))
					else
						warn("SK5> aucun nouveau skin détecté dans Weapons")
					end
					local weapons = {}
					if WV then
						for _, ch in ipairs(WV:GetChildren()) do
							if ch:IsA("MeshPart") or ch:FindFirstChildWhichIsA("MeshPart", true) then weapons[#weapons + 1] = ch.Name end
						end
					end
					table.sort(weapons)
					if #weapons == 0 then error("ReplicatedStorage.WeaponVisuals vide") end
					for i, w in ipairs(weapons) do
						weaponSet[w] = true
						local b = mk("TextButton", {
							Size = UDim2.new(1, 0, 0, 28), BackgroundTransparency = 1, Text = dispName(w), Font = Enum.Font.GothamMedium,
							TextSize = 13, TextColor3 = C.text, AutoButtonColor = true, ZIndex = 41, LayoutOrder = i,
						}, ddPop)
						ddItems[w] = b
						b.MouseButton1Click:Connect(function() setWeapon(w) end)
					end
					warn(("SK5> Weapons/WeaponVisuals trouvés à %.1fs"):format(os.clock() - t0))
					local wsk = RS:FindFirstChild("WeaponSkins") or RS:WaitForChild("WeaponSkins", 3)
					if wsk then
						local tG = os.clock()
						local okG, errG = pcall(loadGameSkins, wsk, weapons)
						warn(("SK5> skins du jeu analysés en %.2fs"):format(os.clock() - tG))
						if not okG then warn("SK5> erreur skins du jeu: " .. tostring(errG)) end
					else
						warn("SK5> ReplicatedStorage.WeaponSkins introuvable")
					end
					ready = true
					emptyLbl.Visible = false
					local char = lpSk.Character
					local tool = char and char:FindFirstChildOfClass("Tool")
					local start = (tool and weaponSet[tool.Name] and tool.Name) or (weaponSet.AK and "AK") or weapons[1]
					setWeapon(start)
					warn(("SK5> Skin Changer prêt en %.1fs : %d skins (%d nouveaux), %d armes"):format(os.clock() - t0, #availSkins, #newList, #weapons))
				end)
				if not okI then
					emptyLbl.Text = tostring(errI)
					warn("SK5> erreur chargement Skin Changer: " .. tostring(errI))
				end
			end)
		end)
		if not okSk then warn("SK5> erreur Skin Changer: " .. tostring(errSk)) end
		end
	end
	visualsPage()
	assistPage()
	playerPage()
	comingSoon("catFarm")
	miscPage()
	customPage()
	local current
	local tabBtns, tabPads, tabIcons, tabScales = {}, {}, {}, {}
	local function showTab(k)
		if current == k then return end
		local dir = (current and k < current) and -1 or 1
		pill.Visible = true
		for i, pgT in ipairs(pages) do
			if i == k then
				local isCG = pgT:IsA("CanvasGroup")
				pgT.Visible = true
				if isCG then pgT.GroupTransparency = 1 end
				pgT.Position = UDim2.fromOffset(180, 72 + 16 * dir)
				tween(pgT, 0.4, isCG and { GroupTransparency = 0, Position = UDim2.fromOffset(180, 72) } or { Position = UDim2.fromOffset(180, 72) }, Enum.EasingStyle.Quint)
			else
				pgT.Visible = false
			end
		end
		tween(pill, 0.35, { Position = UDim2.fromOffset(0, (k - 1) * 36) }, Enum.EasingStyle.Back)
		do
			local top, viewH = (k - 1) * 36, side.AbsoluteWindowSize.Y
			local cy = side.CanvasPosition.Y
			if viewH > 0 then
				if top < cy then tween(side, 0.25, { CanvasPosition = Vector2.new(0, top) })
				elseif top + 36 > cy + viewH then tween(side, 0.25, { CanvasPosition = Vector2.new(0, top + 36 - viewH) }) end
			end
		end
		for j, b in ipairs(tabBtns) do
			local sel = (j == k)
			tween(b, 0.2, { TextColor3 = sel and C.text or TXT_OFF })
			tween(tabPads[j], 0.35, { PaddingLeft = UDim.new(0, sel and 46 or 16) }, Enum.EasingStyle.Back)
			if sel then
				tabIcons[j].Rotation = -70
				tabScales[j].Scale = 0
				tween(tabScales[j], 0.45, { Scale = 1 }, Enum.EasingStyle.Back)
				tween(tabIcons[j], 0.45, { Rotation = 0 }, Enum.EasingStyle.Back)
			elseif tabScales[j].Scale > 0 then
				tween(tabScales[j], 0.2, { Scale = 0 })
			end
		end
		current = k
	end
	for i, cat in ipairs(cats) do
		local rowY = (i - 1) * 36
		local ico = cat.icon(side, 0, 0, ACCENT, C.panel)
		ico.AnchorPoint = Vector2.new(0.5, 0.5)
		ico.Position = UDim2.fromOffset(25, rowY + 18)
		ico.ZIndex = 3
		for _, d in ipairs(ico:GetDescendants()) do if d:IsA("GuiObject") then d.ZIndex = 3 end end
		tabScales[i] = new("UIScale", { Scale = 0 }, ico)
		tabIcons[i] = ico
		local b = new("TextButton", {
			Position = UDim2.fromOffset(-24, rowY), Size = UDim2.fromOffset(150, 36), BackgroundTransparency = 1,
			Text = "", Font = CAT_FONT, TextSize = 14, TextColor3 = TXT_OFF,
			TextXAlignment = Enum.TextXAlignment.Left, AutoButtonColor = false, ZIndex = 2,
			TextTransparency = 1,
		}, side)
		reg(b, cat.key)
		tabPads[i] = new("UIPadding", { PaddingLeft = UDim.new(0, 16) }, b)
		tabBtns[i] = b
		task.delay(0.35 + i * 0.07, function()
			tween(b, 0.5, { Position = UDim2.fromOffset(0, rowY), TextTransparency = 0 }, Enum.EasingStyle.Back)
		end)
		b.MouseEnter:Connect(function()
			if current ~= i then
				tween(b, 0.15, { TextColor3 = TXT_HOVER })
				tween(tabPads[i], 0.2, { PaddingLeft = UDim.new(0, 22) })
			end
		end)
		b.MouseLeave:Connect(function()
			if current ~= i then
				tween(b, 0.15, { TextColor3 = TXT_OFF })
				tween(tabPads[i], 0.2, { PaddingLeft = UDim.new(0, 16) })
			end
		end)
		b.MouseButton1Click:Connect(debounced(function() showTab(i) end, 0.15))
	end
	local rankText = tostring(rank or "Standard")
	rankText = string.upper(string.sub(rankText, 1, 1)) .. string.sub(rankText, 2)
	local rk = string.lower(rankText)
	local theme = rankTheme(rk)
	-- CARTE "ACCÈS" : avatar, pseudo, rang et expiration dans un bloc arrondi
	local accCard = new("Frame", {
		Position = UDim2.fromOffset(12, 322), Size = UDim2.fromOffset(156, 82),
		BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ClipsDescendants = true,
	}, hub)
	corner(accCard, 12)
	new("UIGradient", { Rotation = 90, Color = ColorSequence.new(Color3.fromRGB(40, 28, 79), Color3.fromRGB(26, 17, 53)) }, accCard)
	stroke(accCard, C.stroke, 1)
	local accGlow = new("Frame", {
		Position = UDim2.fromOffset(0, 0), Size = UDim2.fromOffset(156, 2),
		BackgroundColor3 = theme.c0, BorderSizePixel = 0,
	}, accCard)
	accGlow:SetAttribute("NoTheme", true)
	regExtra(accGlow, "BackgroundColor3", theme.c0, 1)
	new("UIGradient", {
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.25), NumberSequenceKeypoint.new(1, 1),
		}),
	}, accGlow)
	local avFrame = new("Frame", {
		Position = UDim2.fromOffset(10, 11), Size = UDim2.fromOffset(36, 36),
		BackgroundColor3 = C.field, BorderSizePixel = 0,
	}, accCard)
	avFrame:SetAttribute("NoTheme", true)
	corner(avFrame, 18)
	local avRing = stroke(avFrame, theme.c0, 1.5)
	regExtra(avRing, "Color", theme.c0, 1)
	local avImg = new("ImageLabel", {
		Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Image = "", ScaleType = Enum.ScaleType.Crop,
	}, avFrame)
	corner(avImg, 18)
	task.spawn(function()
		local ok, img = pcall(function()
			return (Players:GetUserThumbnailAsync(player.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100))
		end)
		if ok and img and avImg.Parent then avImg.Image = img end
	end)
	local stDot = new("Frame", {
		Position = UDim2.fromOffset(37, 38), Size = UDim2.fromOffset(10, 10),
		BackgroundColor3 = C.good, BorderSizePixel = 0, ZIndex = 3,
	}, accCard)
	corner(stDot, 5)
	stroke(stDot, Color3.fromRGB(28, 19, 57), 2)
	task.spawn(function()
		while stDot and stDot.Parent do
			tween(stDot, 1, { BackgroundTransparency = 0.35 }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
			task.wait(1)
			tween(stDot, 1, { BackgroundTransparency = 0 }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
			task.wait(1)
		end
	end)
	local nameLbl = new("TextLabel", {
		BackgroundTransparency = 1, Position = UDim2.fromOffset(54, 10), Size = UDim2.fromOffset(94, 18),
		Text = username, Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = C.text,
		TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, TextTransparency = 1,
	}, accCard)
	local rankLbl = new("TextLabel", {
		BackgroundTransparency = 1, Position = UDim2.fromOffset(54, 28), Size = UDim2.fromOffset(0, 18),
		AutomaticSize = Enum.AutomaticSize.X, Text = rankText, Font = rankFontFor(rk), TextSize = 12,
		TextColor3 = Color3.new(1, 1, 1), TextXAlignment = Enum.TextXAlignment.Left, TextTransparency = 1,
	}, accCard)
	applyRankShine(rankLbl, theme)
	new("Frame", { Position = UDim2.fromOffset(10, 54), Size = UDim2.fromOffset(136, 1), BackgroundColor3 = C.stroke, BorderSizePixel = 0 }, accCard)

	local exp = makeExpiry(accCard, UDim2.fromOffset(10, 60), 136, 16, 11, rankFontFor(rk))
	exp.root.Visible = false

	task.delay(0.6, function()
		tween(accCard, 0.6, { Position = UDim2.fromOffset(12, 306) }, Enum.EasingStyle.Back)
	end)
	for n, lbl in ipairs({ nameLbl, rankLbl }) do
		local final = lbl.Position
		lbl.Position = UDim2.new(final.X.Scale, final.X.Offset - 10, final.Y.Scale, final.Y.Offset)
		task.delay(0.85 + n * 0.12, function()
			tween(lbl, 0.55, { Position = final, TextTransparency = 0 }, Enum.EasingStyle.Back)
		end)
	end
	task.delay(1.2, function()
		if exp.root and exp.root.Parent then
			exp.root.Position = UDim2.fromOffset(0, 60)
			exp.root.Visible = true
			tween(exp.root, 0.55, { Position = UDim2.fromOffset(10, 60) }, Enum.EasingStyle.Back)
		end
	end)

	applyLang = function()
		for _, r in ipairs(trList) do r.lbl.Text = S(r.key) end
		for _, f in ipairs(onLang) do f() end
		if adminTitleLenLbl then
			adminTitleLenLbl.Text = S("adminAlertTitle")
		end
		local life = isLifetimeVal(expires)
		local prefixKey = (not life) and "expiresOn" or "expiresAt"
		exp.set(S(prefixKey), expires)
	end
	applyLang()
	local hubOpen = true
	local kWrap = new("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 64, 0.5, -40),
		Size = UDim2.fromOffset(64, 64), BackgroundTransparency = 1, ZIndex = 80,
	}, gui)
	-- Le K flottant ne suit ni la palette "Apply Changes" ni "Rainbow Menu" : seul "Change Logo" le modifie
	kWrap:SetAttribute("NoTheme", true)
	local kScale = new("UIScale", { Scale = 0 }, kWrap)
	local kFloat = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 81 }, kWrap)
	local kMain -- K principal (jamais l'ombre) : cible du style "Change Logo"
	if IconAssets.k then
		new("ImageLabel", {
			AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 3), Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1, Image = IconAssets.k, ImageColor3 = Color3.new(0, 0, 0),
			ImageTransparency = 0.55, ScaleType = Enum.ScaleType.Fit, ZIndex = 80,
		}, kFloat)
		kMain = new("ImageLabel", {
			AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1, Image = IconAssets.k, ScaleType = Enum.ScaleType.Fit, ZIndex = 82,
		}, kFloat)
	else
		kMain = new("TextLabel", {
			BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Text = "Z", Font = Enum.Font.GothamBlack,
			TextScaled = true, TextColor3 = Color3.fromRGB(240, 240, 245), ZIndex = 82,
		}, kFloat)
	end
	-- Même dégradé brillant animé que le logo de l'en-tête (logoSequence + shine), appliqué uniquement au K principal
	do
		local kGrad
		local function kSequence(st)
			local W = Color3.new(1, 1, 1)
			return ColorSequence.new({
				ColorSequenceKeypoint.new(0, st.base),
				ColorSequenceKeypoint.new(0.3, st.light),
				ColorSequenceKeypoint.new(0.45, W),
				ColorSequenceKeypoint.new(0.55, W),
				ColorSequenceKeypoint.new(0.7, st.light),
				ColorSequenceKeypoint.new(1, st.base),
			})
		end
		applyKLogoStyle = function(st)
			if not kMain or not kMain.Parent then return end
			if st and st.base then
				if not kGrad or not kGrad.Parent then
					kGrad = new("UIGradient", {}, kMain)
					kGrad.Name = "KLogoGrad"
				end
				kGrad.Color = kSequence(st)
				kGrad.Rotation = 20
			else
				if kGrad then
					kGrad:Destroy()
					kGrad = nil
				end
			end
		end
		task.spawn(function()
			while kWrap and kWrap.Parent do
				if kGrad and kGrad.Parent then
					kGrad.Offset = Vector2.new(-1, 0)
					tween(kGrad, 1.2, { Offset = Vector2.new(1, 0) }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
				end
				task.wait(2.6)
			end
		end)
	end
	local kBtn = new("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 90 }, kWrap)
	task.spawn(function()
		local t = 0
		while kWrap and kWrap.Parent do
			t = t + (task.wait())
			kFloat.Position = UDim2.fromOffset(0, math.sin(t * 2) * 3)
			kFloat.Rotation = math.sin(t * 1.3) * 3
		end
	end)
	setHub = function(open)
		if open == hubOpen then return end
		hubOpen = open
		kScale.Scale = 0.8
		tween(kScale, 0.4, { Scale = 1 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
		if open then
			hub.Visible = true
			hub.Size = UDim2.fromOffset(0, 0)
			tween(hub, 0.55, { Size = UDim2.fromOffset(640, 400) }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
		else
			tween(hub, 0.35, { Size = UDim2.fromOffset(0, 0) }, Enum.EasingStyle.Back, Enum.EasingDirection.In)
			task.delay(0.38, function() if not hubOpen then hub.Visible = false end end)
		end
	end
	kBtn.MouseEnter:Connect(function() tween(kScale, 0.2, { Scale = 1.12 }, Enum.EasingStyle.Back) end)
	kBtn.MouseLeave:Connect(function() tween(kScale, 0.2, { Scale = 1 }, Enum.EasingStyle.Back) end)
	do
		local dragging, moved, startMouse, startPos = false, false, nil, nil
		kBtn.InputBegan:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
				dragging, moved, startMouse, startPos = true, false, i.Position, kWrap.Position
				tween(kScale, 0.1, { Scale = 0.9 })
			end
		end)
		UserInputService.InputChanged:Connect(function(i)
			if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
				local d = i.Position - startMouse
				if d.Magnitude > 6 then moved = true end
				if moved then kWrap.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y) end
			end
		end)
		UserInputService.InputEnded:Connect(function(i)
			if dragging and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then
				dragging = false
				tween(kScale, 0.2, { Scale = 1 }, Enum.EasingStyle.Back)
				if not moved then setHub(not hubOpen) end
			end
		end)
	end
	task.delay(0.9, function() tween(kScale, 0.7, { Scale = 1 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out) end)
	showTab(1)
	tween(hub, 0.6, { Size = UDim2.fromOffset(640, 400) }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
end

---------------------------------------------------------------------
-- ÉCRAN DE CHARGEMENT ET LANCEMENT DU HUB
---------------------------------------------------------------------
local function openMainDashboard(username, rank, expires, expiresAt)
	if gui:FindFirstChild("KryptonDashboard") then return end
	local W, H = 560, 392
	local CX, CY = W / 2, 120
	local mainWin = new("Frame", {
		Name = "KryptonDashboard",
		Size = UDim2.fromOffset(0, 0), AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0), BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 50,
	}, gui)
	corner(mainWin, 14)
	stroke(mainWin, C.stroke, 1, 0.2)
	-- Fond dégradé + liseré lumineux animé en haut
	new("UIGradient", { Rotation = 90, Color = ColorSequence.new(Color3.fromRGB(31, 22, 63), Color3.fromRGB(16, 9, 34)) }, mainWin)
	local topLine = new("Frame", { Size = UDim2.fromOffset(W, 2), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 5 }, mainWin)
	local topLineGrad = new("UIGradient", {
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.2), NumberSequenceKeypoint.new(1, 1),
		}),
		Offset = Vector2.new(-1, 0),
	}, topLine)
	task.spawn(function()
		while mainWin and mainWin.Parent do
			topLineGrad.Offset = Vector2.new(-1, 0)
			tween(topLineGrad, 1.8, { Offset = Vector2.new(1, 0) }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
			task.wait(2.6)
		end
	end)
	local sc = new("UIScale", {}, mainWin)
	local function us()
		local v = gui.AbsoluteSize
		sc.Scale = math.clamp(math.min(v.X / 640, v.Y / 520), 0.4, 1)
	end
	us()
	gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(us)
	makeParticles(mainWin, W, H, 12)
	local topDrag = new("Frame", { Size = UDim2.fromOffset(W, 56), BackgroundTransparency = 1 }, mainWin)
	makeDraggable(mainWin, topDrag)
	local rankText = tostring(rank or "Standard")
	rankText = string.upper(string.sub(rankText, 1, 1)) .. string.sub(rankText, 2)
	local rk = string.lower(rankText)
	local rankCol = Color3.fromRGB(255, 235, 130)
	if rk == "free" then rankCol = Color3.fromRGB(135, 210, 255)
	elseif rk == "standard" then rankCol = Color3.fromRGB(140, 240, 165) end
	local card = new("Frame", {
		Position = UDim2.fromOffset(16, -110), Size = UDim2.fromOffset(200, 96),
		BackgroundColor3 = C.panel, BorderSizePixel = 0, ZIndex = 3,
	}, mainWin)
	corner(card, 10)
	stroke(card, C.stroke, 1)
	label(card, S("license"), 10, UDim2.fromOffset(14, 9), UDim2.fromOffset(80, 14), C.muted, Enum.Font.Gotham)
	applyRankShine(label(card, rankText, (#rankText > 9) and 9 or 14, UDim2.fromOffset(14, 23), UDim2.fromOffset(80, 20), rankCol, rankFontFor(rk)), rankTheme(rk))
	label(card, S("expires"), 10, UDim2.fromOffset(104, 9), UDim2.fromOffset(84, 14), C.muted, Enum.Font.Gotham)
	makeExpiry(card, UDim2.fromOffset(104, 23), 84, 20, 13, rankFontFor(rk)).set("", expires)
	new("Frame", { Position = UDim2.fromOffset(14, 49), Size = UDim2.fromOffset(172, 1), BackgroundColor3 = C.stroke, BorderSizePixel = 0 }, card)
	local gDot = new("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(18, 71),
		Size = UDim2.fromOffset(8, 8), BackgroundColor3 = C.muted, BorderSizePixel = 0,
	}, card)
	new("UICorner", { CornerRadius = UDim.new(0.5, 0) }, gDot)
	local gLbl = label(card, "...", 12, UDim2.fromOffset(30, 62), UDim2.fromOffset(160, 18), C.text, Enum.Font.GothamMedium)
	gLbl.TextTruncate = Enum.TextTruncate.AtEnd
	task.spawn(function()
		local supported = isGameSupported()
		if supported then
			-- Jeu supporté : pastille verte + nom du jeu
			local name = getGameName()
			if gLbl and gLbl.Parent then gLbl.Text = name end
			if gDot and gDot.Parent then tween(gDot, 0.3, { BackgroundColor3 = C.good }) end
		else
			-- Jeu non supporté : version universelle -> "Universal" en gras, sans pastille, + notification
			if gDot and gDot.Parent then gDot.Visible = false end
			if gLbl and gLbl.Parent then
				gLbl.Position = UDim2.fromOffset(14, 62)
				gLbl.Size = UDim2.fromOffset(172, 18)
				gLbl.Font = Enum.Font.GothamBold
				gLbl.Text = S("universal")
			end
			showNotification(S("unsupportedNotif"))
		end
	end)
	task.delay(0.4, function() tween(card, 0.6, { Position = UDim2.fromOffset(16, 26) }, Enum.EasingStyle.Back, Enum.EasingDirection.Out) end)
	local glowD = new("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(CX, CY),
		Size = UDim2.fromOffset(150, 150), BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = 0.94, BorderSizePixel = 0,
	}, mainWin)
	new("UICorner", { CornerRadius = UDim.new(0.5, 0) }, glowD)
	task.spawn(function()
		while mainWin and mainWin.Parent do
			tween(glowD, 1.5, { BackgroundTransparency = 0.88, Size = UDim2.fromOffset(172, 172) }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
			task.wait(1.5)
			tween(glowD, 1.5, { BackgroundTransparency = 0.96, Size = UDim2.fromOffset(146, 146) }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
			task.wait(1.5)
		end
	end)
	local logo = makeLogo(mainWin, 116, UDim2.fromOffset(CX, CY), Vector2.new(0.5, 0.5))
	local logoScale = new("UIScale", { Scale = 0 }, logo)
	task.delay(0.3, function() tween(logoScale, 0.7, { Scale = 1 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out) end)
	task.spawn(function()
		local t = 0
		while mainWin and mainWin.Parent do
			t = t + (task.wait())
			logo.Position = UDim2.fromOffset(CX, CY + math.sin(t * 2) * 4)
			logo.Rotation = math.sin(t * 1.5) * 2
		end
	end)
	local ringBase = new("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(CX, CY),
		Size = UDim2.fromOffset(152, 152), BackgroundTransparency = 1,
	}, mainWin)
	corner(ringBase, 76)
	stroke(ringBase, C.stroke, 1, 0.2)
	local spin = new("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(CX, CY),
		Size = UDim2.fromOffset(152, 152), BackgroundTransparency = 1,
	}, mainWin)
	corner(spin, 76)
	local spinStroke = stroke(spin, Color3.new(1, 1, 1), 2.5, 0)
	local spinGrad = new("UIGradient", {
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.45, 1),
			NumberSequenceKeypoint.new(0.8, 0.4), NumberSequenceKeypoint.new(1, 0),
		}),
	}, spinStroke)
	task.spawn(function()
		while mainWin and mainWin.Parent do
			local dt = task.wait()
			spinGrad.Rotation = (spinGrad.Rotation + dt * 300) % 360
		end
	end)
	-- Message de bienvenue + deux points en orbite autour de l'anneau
	label(mainWin, string.format(S("dashWelcome"), tostring(username)), 12, UDim2.fromOffset(0, 204), UDim2.fromOffset(W, 18), C.muted, Enum.Font.GothamMedium, Enum.TextXAlignment.Center)
	for oi = 1, 2 do
		local od = new("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(oi == 1 and 7 or 5, oi == 1 and 7 or 5),
			BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 4,
		}, mainWin)
		corner(od, 4)
		stroke(od, Color3.new(1, 1, 1), 3, 0.7)
		task.spawn(function()
			local ot = (oi == 1) and 0 or math.pi
			local rad = (oi == 1) and 76 or 92
			local spd = (oi == 1) and 1.6 or -1.1
			while mainWin and mainWin.Parent do
				ot = ot + (task.wait() * spd)
				od.Position = UDim2.fromOffset(CX + math.cos(ot) * rad, CY + math.sin(ot) * rad)
			end
		end)
	end
	local pLbl = label(mainWin, S("dashLoading"), 12, UDim2.fromOffset(60, 232), UDim2.fromOffset(W - 180, 18), C.text, Enum.Font.GothamMedium)
	local pctLbl = label(mainWin, "0%", 12, UDim2.fromOffset(W - 120, 232), UDim2.fromOffset(60, 18), C.muted, Enum.Font.GothamBold, Enum.TextXAlignment.Right)
	local track = new("Frame", {
		Position = UDim2.fromOffset(60, 254), Size = UDim2.fromOffset(W - 120, 8),
		BackgroundColor3 = C.field, BorderSizePixel = 0, ZIndex = 2, ClipsDescendants = true,
	}, mainWin)
	corner(track, 4)
	local fill = new("Frame", {
		Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0,
		ZIndex = 3, ClipsDescendants = true,
	}, track)
	corner(fill, 4)
	new("UIGradient", { Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(190, 190, 205)) }, fill)
	local fillShine = new("Frame", {
		Position = UDim2.new(-0.4, 0, 0, 0), Size = UDim2.new(0.4, 0, 1, 0),
		BackgroundColor3 = Color3.fromRGB(152, 145, 196), BackgroundTransparency = 0.3, BorderSizePixel = 0, ZIndex = 4,
	}, fill)
	new("UIGradient", {
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1),
		}),
	}, fillShine)
	task.spawn(function()
		while mainWin and mainWin.Parent do
			fillShine.Position = UDim2.new(-0.4, 0, 0, 0)
			tween(fillShine, 0.9, { Position = UDim2.new(1, 0, 0, 0) }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
			task.wait(1.3)
		end
	end)
	local loaderConn
	loaderConn = RunService.RenderStepped:Connect(function()
		if not mainWin or not mainWin.Parent then if loaderConn then loaderConn:Disconnect() end return end
		local trackW = track.AbsoluteSize.X
		local fillW = fill.AbsoluteSize.X
		if trackW > 0 then
			local ratio = math.clamp(fillW / trackW, 0, 1)
			pctLbl.Text = math.floor(ratio * 100 + 0.5) .. "%"
		end
	end)
	local steps = { S("stepLicense"), S("stepGame"), S("stepMenu") }
	local stepItems = {}
	local sw = (W - 120) / #steps
	for i, name in ipairs(steps) do
		local x = 60 + (i - 1) * sw
		local dotF = new("Frame", {
			Position = UDim2.fromOffset(x, 276), Size = UDim2.fromOffset(18, 18),
			BackgroundColor3 = C.field, BorderSizePixel = 0, ZIndex = 3,
		}, mainWin)
		corner(dotF, 9)
		local dst = stroke(dotF, C.stroke, 1)
		local markF = new("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(18, 18), BackgroundTransparency = 1, ZIndex = 4,
		}, dotF)
		Icons.check(markF, C.bg)
		local markS = new("UIScale", { Scale = 0 }, markF)
		local lbl = label(mainWin, name, 11, UDim2.fromOffset(x + 26, 275), UDim2.fromOffset(sw - 30, 20), C.muted, Enum.Font.GothamMedium)
		lbl.TextTruncate = Enum.TextTruncate.AtEnd
		stepItems[i] = { dot = dotF, st = dst, lbl = lbl, mark = markS }
	end
	local function stepState(i, done)
		local it = stepItems[i]
		tween(it.dot, 0.25, { BackgroundColor3 = done and C.good or C.field })
		tween(it.st, 0.25, { Color = done and C.good or Color3.new(1, 1, 1) })
		tween(it.lbl, 0.25, { TextColor3 = C.text })
		tween(it.mark, 0.3, { Scale = done and 1 or 0 }, done and Enum.EasingStyle.Back or Enum.EasingStyle.Quad)
	end
	local chips = {
		{ S("lblUser"), tostring(username) },
		{ S("expires"), expiresText(expires) },
		{ S("lblDEVICE"), deviceId() },
	}
	local GAP = 8
	local cw = (W - 32 - GAP * (#chips - 1)) / #chips
	local chipY = H - 66
	for i, c in ipairs(chips) do
		local x = 16 + (i - 1) * (cw + GAP)
		local chip = new("Frame", {
			Position = UDim2.fromOffset(x, H + 10), Size = UDim2.fromOffset(cw, 50),
			BackgroundColor3 = C.panel, BorderSizePixel = 0, ZIndex = 3,
		}, mainWin)
		corner(chip, 8)
		stroke(chip, C.stroke, 1)
		label(chip, c[1], 9, UDim2.fromOffset(10, 8), UDim2.fromOffset(cw - 20, 12), C.muted, Enum.Font.Gotham)
		local v = label(chip, c[2], 12, UDim2.fromOffset(10, 23), UDim2.fromOffset(cw - 20, 20), C.text, Enum.Font.GothamBold)
		if i == 2 then
			v.Visible = false
			makeExpiry(chip, UDim2.fromOffset(10, 23), cw - 20, 20, 12).set("", expires)
		else
			v.TextTruncate = Enum.TextTruncate.AtEnd
		end
		task.delay(0.8 + i * 0.1, function()
			if chip and chip.Parent then
				tween(chip, 0.55, { Position = UDim2.fromOffset(x, chipY) }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
			end
		end)
	end
	task.delay(0.9, function()
		for i, name in ipairs(steps) do
			if not mainWin or not mainWin.Parent then return end
			pLbl.Text = name
			stepState(i, false)
			tween(fill, 0.7, { Size = UDim2.new(i / #steps, 0, 1, 0) }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
			task.wait(0.85)
			stepState(i, true)
		end
		if not mainWin or not mainWin.Parent then return end
		pLbl.Text = S("dashReady")
		pLbl.TextColor3 = C.good
		pctLbl.Text = "100%"
		pctLbl.TextColor3 = C.good
		tween(fill, 0.4, { BackgroundColor3 = C.good })
		if loaderConn then loaderConn:Disconnect() end
		local burst = new("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(CX, CY),
			Size = UDim2.fromOffset(152, 152), BackgroundTransparency = 1,
		}, mainWin)
		corner(burst, 300)
		local bs = stroke(burst, C.good, 2, 0.1)
		tween(burst, 0.8, { Size = UDim2.fromOffset(460, 460) })
		tween(bs, 0.8, { Transparency = 1 })
		task.wait(0.8)
		tween(mainWin, 0.4, { Size = UDim2.fromOffset(W, 0) }, Enum.EasingStyle.Back, Enum.EasingDirection.In)
		task.wait(0.45)
		mainWin:Destroy()
		openHub(username, rank, expires, expiresAt)
	end)
	tween(mainWin, 0.6, { Size = UDim2.fromOffset(W, H) }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
end

---------------------------------------------------------------------
-- AUTHENTIFICATION API
---------------------------------------------------------------------
local ERROR_MAP = {
	taken = "userTaken", user_taken = "userTaken", exists = "userTaken", username_taken = "userTaken",
	no_account = "noAccount", not_found = "noAccount", unknown_user = "noAccount",
	bad_credentials = "badCreds", wrong_password = "badCreds", invalid_credentials = "badCreds",
	account_expired = "expired",
	hwid_mismatch = "hwid", hwid_locked = "hwid",
	rate_limited = "rate", too_many_requests = "rate",
}

local function mapError(code, signup)
	code = tostring(code or "invalid")
	if ERROR_MAP[code] then return ERROR_MAP[code] end
	if code == "invalid" then return "badCreds" end
	if Lang.EN[code] then return code end
	return "errServer"
end

local function authRequest(mode, username, password)
	if not globalRequest then return { valid = false, error = "noRequest" } end
	local path = (mode == "signup") and Config.RegisterPath or Config.LoginPath
	local response = httpJson(path, { username = username, password = password, hwid = deviceId() }, 8, 5)
	if not response then return { valid = false, error = "errServer" } end
	local data = response
	if type(response) == "table" and #response > 0 then data = response[1] end
	if type(data) ~= "table" then return { valid = false, error = "errServer" } end
	if data.valid == true or data.ok == true or data.success == true then
		local exp = data.expires
		if exp == nil then exp = "Lifetime" end
		local expAt = (type(data.expiresAt) == "number") and data.expiresAt or nil
		return { valid = true, rank = data.rank or "Standard", expires = exp, expiresAt = expAt }
	end
	return { valid = false, error = mapError(data.error, mode == "signup") }
end

local function checkSavedKey()
	local success, content = pcall(function()
		if isfile and isfile(Config.KeyFile) and readfile then return readfile(Config.KeyFile) end
	end)
	if success and content then
		local ok, data = pcall(function() return HttpService:JSONDecode(content) end)
		if ok and type(data) == "table" then
			if data.Remember == false then setRemember(false, true)
			else
				if data.Username then userBox.Text = data.Username end
				if data.Password then passBox.Text = data.Password end
			end
		end
	end
end

---------------------------------------------------------------------
-- LOGIQUE INTERFACE & LANGUES
---------------------------------------------------------------------
local statusKey
local function setStatus(key, good)
	statusKey = key
	status.TextColor3 = good and C.good or C.err
	status.Text = key and S(key) or ""
	if key then
		status.Position = UDim2.fromOffset(0, Y_STATUS + 4)
		status.TextTransparency = 1
		tween(status, 0.3, { Position = UDim2.fromOffset(0, Y_STATUS), TextTransparency = 0 }, Enum.EasingStyle.Back)
	end
end

discordBtn.MouseButton1Click:Connect(function() openDiscord(); setStatus("copied", true) end)
getKeyBtn.MouseButton1Click:Connect(function() openDiscord(); setStatus("copied", true) end)

local firstRefresh = true
local function refresh()
	if firstRefresh then
		typeText(title, isSignup and S("signup") or S("welcome"))
		typeText(subtitle, isSignup and S("subSignup") or S("sub"))
		firstRefresh = false
	else
		title.Text = isSignup and S("signup") or S("welcome")
		subtitle.Text = isSignup and S("subSignup") or S("sub")
	end
	submitText.Text = isSignup and S("signup") or S("signin")
	getKeyText.Text = S("getKeyBtn")
	userBox.PlaceholderText = S("userPh")
	for _, f in ipairs(maskUpdaters) do f() end
	rememberLbl.Text = S("remember")
	updateGameBadge()
	tabSignin.Text = S("signin")
	tabSignup.Text = S("signup")
	if statusKey then status.Text = S(statusKey) end
	tween(tabPill, 0.35, { Position = UDim2.fromOffset(isSignup and 153 or 3, 3) }, Enum.EasingStyle.Back)
	tabSignin.TextColor3 = not isSignup and C.text or C.muted
	tabSignup.TextColor3 = isSignup and C.text or C.muted
	if isSignup and not getKeyBtn.Visible then
		getKeyBtn.Position = UDim2.fromOffset(0, Y_GETKEY + 20)
		getKeyBtn.Visible = true
		tween(getKeyBtn, 0.45, { Position = UDim2.fromOffset(0, Y_GETKEY) }, Enum.EasingStyle.Back)
	elseif not isSignup then
		getKeyBtn.Visible = false
	end
	for code, b in pairs(langBtns) do
		local on = code == currentLang
		b.TextColor3 = on and C.text or C.muted
		tween(langStrokes[code], 0.2, { Color = on and C.text or C.stroke })
	end
end

tabSignin.MouseButton1Click:Connect(function() isSignup = false; setStatus(nil); refresh() end)
tabSignup.MouseButton1Click:Connect(function() isSignup = true; setStatus(nil); refresh() end)

for code, b in pairs(langBtns) do
	b.MouseButton1Click:Connect(function() currentLang = code; saveLang(); refresh() end)
end

local function flashError(...)
	local sts = { ... }
	if #sts == 0 then sts = { userStroke, passStroke } end
	for _, st in ipairs(sts) do
		tween(st, 0.15, { Color = C.err })
		task.delay(0.8, function() tween(st, 0.3, { Color = C.stroke }) end)
	end
end

-- Sécurité connexion : rafale de clics ou trop d'échecs => blocage de 15 min (conservé après réexécution)
Config.Lock = { SECONDS = 900, MAX_FAILS = 5, SPAM_CLICKS = 6, SPAM_WINDOW = 5, fails = 0, untilT = 0, clicks = {}, loop = false, devs = {} }
do
	local L = Config.Lock
	if isfile and readfile and isfile(Config.LockFile) then
		local okL, d = pcall(function() return HttpService:JSONDecode(readfile(Config.LockFile)) end)
		if okL and type(d) == "table" then
			L.untilT = tonumber(d.lockUntil) or 0
			L.fails = tonumber(d.fails) or 0
			if type(d.devs) == "table" then L.devs = d.devs end
			if L.untilT - os.time() > L.SECONDS then L.untilT = os.time() + L.SECONDS end
		end
	end
end
function Config.Lock.save()
	local L = Config.Lock
	if writefile then pcall(function() writefile(Config.LockFile, HttpService:JSONEncode({ lockUntil = L.untilT, fails = L.fails, devs = L.devs })) end) end
end
function Config.Lock.remaining() return math.max(0, Config.Lock.untilT - os.time()) end
function Config.Lock.start()
	local L = Config.Lock
	L.untilT = os.time() + L.SECONDS
	L.fails = 0
	L.save()
end
function Config.Lock.show()
	local L = Config.Lock
	flashError()
	if L.loop then return end
	L.loop = true
	task.spawn(function()
		while L.remaining() > 0 and status.Parent do
			local r = L.remaining()
			statusKey = "locked"
			status.TextColor3 = C.err
			status.Text = string.format("%s %02d:%02d", S("locked"), math.floor(r / 60), r % 60)
			status.TextTransparency = 0
			task.wait(1)
		end
		L.loop = false
		if statusKey == "locked" then setStatus(nil) end
	end)
end

local working = false
local function doSubmit()
	local L = Config.Lock
	-- Les comptes Developper (déjà validés par le serveur une première fois) ne sont jamais bloqués
	local isDev = L.devs[string.lower((userBox.Text:gsub("^%s+", ""):gsub("%s+$", "")))] == true
	local nowC = os.clock()
	L.clicks[#L.clicks + 1] = nowC
	for i = #L.clicks, 1, -1 do
		if nowC - L.clicks[i] > L.SPAM_WINDOW then table.remove(L.clicks, i) end
	end
	if not isDev and L.remaining() > 0 then return L.show() end
	if not isDev and #L.clicks >= L.SPAM_CLICKS then
		L.clicks = {}
		L.start()
		return L.show()
	end
	if working then return end
	if not globalRequest then flashError(); return setStatus("noRequest") end
	local enteredUser = userBox.Text:gsub("^%s+", ""):gsub("%s+$", "")
	local enteredPass = passBox.Text
	if enteredUser == "" then flashError(userStroke); return setStatus("emptyUser") end
	if enteredPass == "" then flashError(passStroke); return setStatus("emptyPass") end
	if isSignup and #enteredPass < 4 then flashError(passStroke); return setStatus("shortPass") end
	working = true
	setStatus(nil)
	submitText.Text = S("verifying")
	task.spawn(function()
		local base = S("verifying"):gsub("%.+$", "")
		local d = 0
		while working do
			submitText.Text = base .. string.rep(".", d)
			d = (d + 1) % 4
			task.wait(0.3)
		end
	end)
	task.spawn(function()
		local res = authRequest(isSignup and "signup" or "signin", enteredUser, enteredPass)
		working = false
		if res.valid then
			Config.Lock.fails = 0
			do
				local uk = string.lower(enteredUser)
				if string.find(string.lower(tostring(res.rank or "")), "dev", 1, true) then
					Config.Lock.devs[uk] = true
				else
					Config.Lock.devs[uk] = nil
				end
			end
			Config.Lock.save()
			Session.password = enteredPass
			if writefile then
				pcall(function()
					if remember then
						writefile(Config.KeyFile, HttpService:JSONEncode({ Username = enteredUser, Password = enteredPass, Remember = true }))
					else
						writefile(Config.KeyFile, HttpService:JSONEncode({ Remember = false }))
					end
				end)
			end
			submitText.Text = S("granted") .. " ✓"
			tween(submit, 0.3, { BackgroundColor3 = C.good })
			setStatus("granted", true)
			task.wait(0.7)
			tween(window, 0.35, { Size = UDim2.fromOffset(744, 0) }, Enum.EasingStyle.Back, Enum.EasingDirection.In)
			task.wait(0.4)
			window:Destroy()
			openMainDashboard(enteredUser, res.rank, res.expires, res.expiresAt)
		else
			task.wait(0.35)
			submitText.Text = isSignup and S("signup") or S("signin")
			local L = Config.Lock
			if L.devs[string.lower(enteredUser)] then
				-- compte Developper : pas de blocage
			elseif res.error == "rate" then
				L.start()
			else
				L.fails = L.fails + 1
				L.save()
				if L.fails >= L.MAX_FAILS then L.start() end
			end
			if L.remaining() > 0 then L.show() else setStatus(res.error or "badCreds") end
			flashError()
			local p = window.Position
			for _, dx in ipairs({ 8, -8, 6, -6, 3, -3, 0 }) do
				window.Position = UDim2.new(p.X.Scale, p.X.Offset + dx, p.Y.Scale, p.Y.Offset)
				task.wait(0.02)
			end
		end
	end)
end

submit.MouseButton1Click:Connect(doSubmit)
passBox.FocusLost:Connect(function(enter) if enter then doSubmit() end end)
userBox.FocusLost:Connect(function(enter) if enter then passBox:CaptureFocus() end end)

---------------------------------------------------------------------
-- INTRO
---------------------------------------------------------------------
local function slideIn(obj, delay)
	local final = obj.Position
	obj.Position = UDim2.new(final.X.Scale, final.X.Offset - 36, final.Y.Scale, final.Y.Offset)
	task.delay(delay, function() tween(obj, 0.5, { Position = final }, Enum.EasingStyle.Back, Enum.EasingDirection.Out) end)
end

checkSavedKey()
refresh()
window.Size = UDim2.fromOffset(744, 0)
tween(window, 0.6, { Size = UDim2.fromOffset(744, 466) }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

slideIn(title, 0.35)
slideIn(subtitle, 0.42)
slideIn(tabContainer, 0.5)
slideIn(userField, 0.58)
slideIn(passField, 0.66)
slideIn(rememberBtn, 0.74)
slideIn(submit, 0.82)
