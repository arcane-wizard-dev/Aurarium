local addonName, AUR = ...

if AUR.State and AUR.State.libraryIncompatible then return end

-- Library
local AWL = ArcaneWizardLibrary
local Addon = AWL:GetAddon(addonName)

-- Localization
local L = AUR.Localization

-- Current module
local Utils = AUR.Modules.Utils

-----------------------
--- Local Functions ---
-----------------------

local function PrintChatMessage(color, prefix, msg)
	DEFAULT_CHAT_FRAME:AddMessage(color:WrapTextInColorCode(prefix .. ": ") .. tostring(msg))
end

local function GetForeverRuleset()
	local rules = Enum.GameRule ---@type AurariumForeverGameRules

	if not C_GameRules or not C_GameRules.IsGameRuleActive or not rules
		or not rules.HardcoreRuleset or not rules.RPRuleset or not rules.PvPRuleset then
		return nil
	end

	local isHardcore = C_GameRules.IsGameRuleActive(rules.HardcoreRuleset)
	local isRP = C_GameRules.IsGameRuleActive(rules.RPRuleset)
	local isPvP = C_GameRules.IsGameRuleActive(rules.PvPRuleset)

	if isHardcore == nil or isRP == nil or isPvP == nil then
		return nil
	end

	if isHardcore then
		return "Hardcore"
	end

	if isRP then
		return isPvP and "RP-PvP" or "RP"
	end

	return isPvP and "PvP" or "PvE"
end

local function GetCurrencyBalanceInfo(info)
	return {
		quantity = info.quantity,
		maxQuantity = not info.useTotalEarnedForMaxQty and info.maxQuantity or nil
	}
end

local function AddAvailableCurrencies(definitions, categories, keyPrefix)
	for _, definition in ipairs(definitions) do
		local currencyID = definition.id
		local info = C_CurrencyInfo.GetCurrencyInfo(currencyID)

		if info and info.name and info.name ~= "" then
			local category = definition.category
			categories[category] = categories[category] or {}
			local isNew = definition.isNew

			if isNew == nil then
				isNew = definition.patch ~= nil and definition.patch == AWL.GAME_VERSION
			end

			local entry = {
				id = currencyID,
				key = keyPrefix .. currencyID,
				name = info.name,
				iconFileID = info.iconFileID,
				info = GetCurrencyBalanceInfo(info),
				patch = definition.patch,
				isNew = isNew
			}
			table.insert(categories[category], entry)
			AUR.State.currencyByID[currencyID] = entry
		end
	end
end

local function GetPatchOrder(patch)
	if not patch then
		return 0
	end

	local major, minor, revision = patch:match("^(%d+)%.(%d+)%.(%d+)$")

	return tonumber(major) * 10000 + tonumber(minor) * 100 + tonumber(revision)
end

------------------------
--- Module Functions ---
------------------------

function Utils:GetToday()
	return date("%Y-%m-%d")
end

function Utils:GetDateFormat()
	local selected = AUR.Settings.general["date-format"]

	for _, format in ipairs(AUR.DATE_FORMATS) do
		if selected == format then
			return format
		end
	end

	return AUR.OPTIONS_DEFAULTS.general["date-format"]
end

function Utils:GetDateFormatHint()
	return L["date-format." .. self:GetDateFormat()]
end

function Utils:FormatDate(value, short)
	local format = self:GetDateFormat()

	if format == "dmy" then
		local formatted = value:sub(9, 10) .. "." .. value:sub(6, 7) .. "."

		if short then
			return formatted
		end

		return formatted .. value:sub(1, 4)
	end

	if format == "mdy" then
		local formatted = value:sub(6, 7) .. "/" .. value:sub(9, 10)

		if short then
			return formatted
		end

		return formatted .. "/" .. value:sub(1, 4)
	end

	if short then
		return value:sub(6)
	end

	return value
end

function Utils:GetGold()
	return GetMoney()
end

function Utils:InitializeCurrencies()
	local currencies = {character = {}, warband = {}}
	AUR.State.currencies = currencies
	AUR.State.currencyByID = {}

	if not C_CurrencyInfo or not C_CurrencyInfo.GetCurrencyInfo then return end

	local gameType = nil

	if AWL.GAME_TYPE_FOREVER then
		gameType = "FOREVER"
	elseif AWL.GAME_TYPE_RETAIL then
		gameType = "RETAIL"
	elseif AWL.GAME_TYPE_MISTS then
		gameType = "MISTS"
	elseif AWL.GAME_TYPE_TBC then
		gameType = "TBC"
	elseif AWL.GAME_TYPE_CLASSIC then
		gameType = "CLASSIC"
	end

	AddAvailableCurrencies(AUR.CURRENCIES[gameType] or {}, currencies.character, "c-")

	if gameType == "RETAIL" then
		AddAvailableCurrencies(AUR.WARBAND_CURRENCIES, currencies.warband, "w-")
	end

	for _, categories in pairs(currencies) do
		for category, entries in pairs(categories) do
			table.sort(entries, function(a, b)
				if AUR.CURRENCY_PATCH_CATEGORIES[category] and a.patch ~= b.patch then
					return GetPatchOrder(a.patch) < GetPatchOrder(b.patch)
				end

				return a.name < b.name
			end)
		end
	end
end

function Utils:RefreshCurrency(currencyID)
	local entry = AUR.State.currencyByID[currencyID]

	if not entry or not C_CurrencyInfo or not C_CurrencyInfo.GetCurrencyInfo then return end

	local info = C_CurrencyInfo.GetCurrencyInfo(currencyID)

	if not info or info.quantity == nil then return end

	entry.info = GetCurrencyBalanceInfo(info)

	return entry
end

function Utils:GetLatestBalances(ownerKey)
	AUR.State.latestBalances = AUR.State.latestBalances or {}

	if AUR.State.latestBalances[ownerKey] then
		return AUR.State.latestBalances[ownerKey]
	end

	local balances, latestDates = {}, {}

	for day, values in pairs(AUR.Data.balance[ownerKey] or {}) do
		for key, value in pairs(values) do
			if not latestDates[key] or day > latestDates[key] then
				balances[key], latestDates[key] = value, day
			end
		end
	end

	AUR.State.latestBalances[ownerKey] = balances

	return balances
end

function Utils:GetPreviousBalance(ownerKey, key, today)
	local cache = AUR.State.previousBalances

	if not cache or cache.day ~= today then
		cache = {day = today, owners = {}}
		AUR.State.previousBalances = cache
	end

	local previous = cache.owners[ownerKey]

	if not previous then
		local history = AUR.Data.balance and AUR.Data.balance[ownerKey]

		if not history then
			return nil
		end

		local latestDates = {}
		previous = {}

		for day, values in pairs(history) do
			if day < today then
				for valueKey, value in pairs(values) do
					if not latestDates[valueKey] or day > latestDates[valueKey] then
						previous[valueKey], latestDates[valueKey] = value, day
					end
				end
			end
		end

		cache.owners[ownerKey] = previous
	end

	return previous[key]
end

function Utils:ResetPreviousBalances()
	AUR.State.previousBalances = nil
end

function Utils:PrintMessage(msg)
	PrintChatMessage(NORMAL_FONT_COLOR, addonName, msg)
end

function Utils:PrintDebug(msg, ...)
	if not AUR.Settings.general["debug-mode"] then return end

	Addon:PrintDebug(msg, ...)
end

function Utils:PrintDebugAdvanced(msg, ...)
	if not AUR.Settings.general["debug-mode"] or AUR.Settings.general["debug-level"] ~= "advanced" then return end

	Addon:PrintDebug(msg, ...)
end

function Utils.OpenHelp()
	AWL.Frames:OpenSlashHelp(addonName, {SLASH_Aurarium1, SLASH_Aurarium2}, {
		{name = "overview", description = L["help.overview"]},
		{name = "chart", description = L["help.chart"]},
		{name = "log"},
		{name = "version"},
		{name = "profile"}
	}, {
		{id = "AUR-001", question = L["help.faq.character.question"], answer = L["help.faq.character.answer"]},
		{
			id = "AUR-002",
			question = L["help.faq.warband.question"],
			answer = L["help.faq.warband.answer"],
			available = AWL.GAME_TYPE_RETAIL
		},
		{id = "AUR-003", question = L["help.faq.daily-change.question"], answer = L["help.faq.daily-change.answer"]},
		{id = "AUR-004", question = L["help.faq.chart-history.question"], answer = L["help.faq.chart-history.answer"]},
		{
			id = "AUR-005",
			question = L["help.faq.token-history.question"],
			answer = L["help.faq.token-history.answer"],
			available = AWL.GAME_TYPE_RETAIL
		},
		{id = "AUR-006", question = L["help.faq.delete-character.question"], answer = L["help.faq.delete-character.answer"]}
	})
end

function Utils:OpenSettings()
	if not Addon:OpenCategory() then
		self:PrintDebug("In combat. The options menu cannot be opened.")

		return false
	end

	return true
end

function Utils:UpdateCharacterData(characterGUID, refreshMetadata, ruleset)
	if refreshMetadata then
		local name, realm = AWL.Utils:GetCharacterAndRealm()
		local metadata = AUR.Data.character[characterGUID]
		metadata.name = name

		if AWL.GAME_TYPE_FOREVER then
			local GetUnitName = _G["GetUnitName"] ---@type fun(unit: UnitToken, showSurname: boolean): string|nil
			local fullName = GetUnitName("player", true)

			if fullName and fullName ~= "" then
				metadata.name = fullName
			end
		end

		metadata.realm = ruleset or realm
		metadata.class = UnitClassBase("player")
		metadata.faction = UnitFactionGroup("player")
	end

	local entries = {}

	for guid, history in pairs(AUR.Data.balance) do
		if guid ~= "Warband" then
			local character = AUR.Data.character[guid] or {}
			entries[guid] = {
				key = guid,
				name = character.name or guid,
				realm = character.realm or "",
				metadata = character,
				history = history
			}
		end
	end

	AUR.State.characterEntries = entries
	AUR.State.sortedCharacters = nil
end

function Utils:GetCharacterEntry(characterKey)
	return AUR.State.characterEntries[characterKey]
end

function Utils:GetSortedCharacters()
	local characters = AUR.State.sortedCharacters

	if characters then
		return characters
	end

	characters = {}

	for _, entry in pairs(AUR.State.characterEntries) do
		table.insert(characters, entry)
	end

	table.sort(characters, function(a, b)
		if a.realm ~= b.realm then
			return a.realm < b.realm
		end

		if a.name ~= b.name then
			return a.name < b.name
		end

		return a.key < b.key
	end)

	AUR.State.sortedCharacters = characters

	return characters
end

function Utils:DeleteCharacterData(characterKey)
	if characterKey == AWL.Utils:GetCharacterGUID() then
		return false, "current-character"
	end

	local entry = self:GetCharacterEntry(characterKey)

	if not entry then
		return false, "not-found"
	end

	AUR.Data.balance[characterKey] = nil
	AUR.Data.character[characterKey] = nil
	AUR.State.characterEntries[characterKey] = nil
	AUR.State.sortedCharacters = nil

	if AUR.State.latestBalances then
		AUR.State.latestBalances[characterKey] = nil
	end

	if AUR.State.previousBalances then
		AUR.State.previousBalances.owners[characterKey] = nil
	end

	return true
end

function Utils:InitializeDatabase(isLogin)
	local ruleset

	if AWL.GAME_TYPE_FOREVER then
		ruleset = GetForeverRuleset()

		if not ruleset then
			return nil, "Startup aborted because the player's Forever ruleset is unavailable."
		end

		local name = UnitName("player")

		if not name or name == "" then
			return nil
		end
	end

	local dbInit = Addon:InitializeOptions({
		databaseName = "Aurarium_Options_v5",
		defaults = AUR.OPTIONS_DEFAULTS,
		requireCharacterRealmKey = not AWL.GAME_TYPE_FOREVER,
		onOpenSettings = function() return self:OpenSettings() end
	})

	if not dbInit then
		return nil
	end

	local characterGUID = dbInit.characterGUID

	AUR.Settings.global = dbInit.global
	AUR.Settings.general = dbInit.settings["general"]
	AUR.Settings.currencyOverview = dbInit.settings["currency-overview"]
	AUR.Settings.goldDisplay = dbInit.settings["gold-display"]
	AWL.Utils:MergeMissingTableEntries(AUR.Settings.currencyOverview, AUR.OPTIONS_DEFAULTS["currency-overview"])

	if not Aurarium_DataDates then
		Aurarium_DataDates = {}
	end

	if not Aurarium_DataCharacter_v2 then
		Aurarium_DataCharacter_v2 = {}
	end

	if not Aurarium_DataBalance_v2 then
		Aurarium_DataBalance_v2 = {}
	end

	AUR.Data.dates = Aurarium_DataDates
	AUR.Data.character = Aurarium_DataCharacter_v2
	AUR.Data.balance = Aurarium_DataBalance_v2
	AUR.State.latestBalances = {}
	self:ResetPreviousBalances()

	local createdCharacter = not AUR.Data.character[characterGUID]
	AUR.Data.character[characterGUID] = AUR.Data.character[characterGUID] or {}
	AUR.Data.balance[characterGUID] = AUR.Data.balance[characterGUID] or {}

	if AWL.GAME_TYPE_RETAIL then
		AUR.Data.balance.Warband = AUR.Data.balance.Warband or {}
	end

	self:UpdateCharacterData(characterGUID, isLogin or createdCharacter, ruleset)

	return dbInit
end

function Utils:InitializeMinimapButton()
	self.minimapButton = Addon:RegisterMinimapButton({
		db = AUR.Settings.general["minimap-button"],
		tooltip = L["minimap-button.tooltip"],
		onLeftClick = function()
			if AUR.Modules.Overview:IsShown() then
				AUR.Modules.Overview:Hide()
			else
				AUR.Modules.Overview:Show()
			end
		end
	})
end
