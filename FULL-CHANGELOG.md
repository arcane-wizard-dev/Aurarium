**v2.58 (2026-12-29)**
- Added: Chat commands to open the debug history (log), show version information (version), and check the active profile (profile)
- Requires Arcane Wizard: Library revision 11 or later

**v2.57 (2026-12-23)**
- Added: TOC version for patch 1.60.2 [forever]

**v2.56 (2026-12-17)**
- Added: TOC version for patch 12.2.0 [retail]

**v2.55 (2026-12-13)**
- Added: More questions and answers in the in-game help window
- Updated: deDE, enUS, ruRU localizations

**v2.54 (2026-12-07)**
- Changed: Chat commands now ignore capitalization

**v2.53 (2026-12-02)**
- Changed: The addon no longer loads in Talebound
- Removed: TOC version for patch 12.1.5 [retail]

**v2.52 (2026-11-28)**
- Added: View and copy the last 250 debug messages from the addon settings, even after a reload or logout
- Requires Arcane Wizard: Library revision 9 or later

**v2.51 (2026-11-25)**
- Added: In-game help answers common questions and explains each chat command. Open it from the addon settings or type the addon's slash command followed by 'help'
- Updated: deDE, enUS, ruRU localizations
- Requires Arcane Wizard: Library revision 8 or later

**v2.50 (2026-11-20)**
- Changed: Each character appears under its ruleset after its next login [forever]
- Removed: Automatic import of gold and currency history from the old data format
- Fixed: A missing realm name no longer prevents startup when the character's ruleset is available [forever]
- Requires Arcane Wizard: Library revision 7 or later

**v2.49 (2026-11-17)**
- Added: A help command lists available slash commands, and unknown commands show a hint in chat
- Added: Alliance and Horde balance views in the overview and chart
- Added: Optional markers for the highest and lowest chart values
- Changed: The Gold & Currencies tab uses one menu to select a character, a faction, or the total
- Changed: Character names now include first and last names [forever]
- Changed: The chart's Category dropdown is disabled when Gold & Currencies is the only option [forever]
- Requires Arcane Wizard: Library revision 6 or later

**v2.48 (2026-11-14)**
- Changed: Reduced repeated calculations when tracking gold and currencies and updating the gold display
- Changed: Reduced repeated sorting, calculations, and layout queries in character lists, currency overviews, charts, and WoW Token price history, and reused table rows when refreshing the overview
- Minor code adjustments

**v2.47 (2026-11-10)**
- Changed: Reworked the options menu to prevent errors in Blizzard's settings and added a button to restore default values
- Removed: Addon options from Blizzard's settings search
- Requires Arcane Wizard: Library revision 5 or later

**v2.46 (2026-11-08)**
- Fixed: Characters with an unknown class now appear in white in the character menu
- Fixed: The Character and Account tabs now return to the current month after a character is deleted
- Minor code adjustments

**v2.45 (2026-11-06)**
- Changed: The Basic debug level now shows important messages, while Advanced also includes technical details
- Updated: deDE, enUS, ruRU localizations

**v2.44 (2026-11-05)**
- Changed: Debug messages are now converted and formatted only when debug mode is enabled
- Requires Arcane Wizard: Library revision 4 or later

**v2.43 (2026-11-03)**
- Changed: The debug mode option now combines an enable checkbox with a Basic or Advanced level selector
- Updated: deDE, enUS, ruRU localizations
- Minor code adjustments

**v2.42 (2026-11-01)**
- Changed: The TOC no longer restricts loading by game type
- Requires Arcane Wizard: Library revision 3 or later
- Minor code adjustments

**v2.41 (2026-11-01)**
- Added: Currency 'Bound Silver' [retail]
- Changed: Clarified labels in the options menu
- Changed: Limited loading to Retail, Forever, Classic, and Talebound
- Updated: deDE, enUS, ruRU localizations
- Minor code adjustments

**v2.40 (2026-10-29)**
- Added: TOC version for patch 12.1.7 [retail]
- Removed: TOC version for patch 12.1.0 [retail]

**v2.39 (2026-10-28)**
- Added: Startup check for the minimum required Library revision
- Updated: deDE, enUS, ruRU localizations
- Updated: Addon description
- Adapted to the latest version of Arcane Wizard: Library to ensure full compatibility
- Minor code adjustments

**v2.38 (2026-10-21)**
- Added: Table menu in the overview to hide unchanged entries
- Changed: Improved chart rendering and tooltips
- Adapted to the latest version of Arcane Wizard: Library to ensure full compatibility

**v2.37 (2026-10-16)**
- Added: Daily WoW Token price history in the overview and chart [retail]
- Adapted to the latest version of Arcane Wizard: Library to ensure full compatibility
- Minor code adjustments

**v2.36 (2026-10-14)**
- Fixed: Repeated error messages for missing translations

**v2.35 (2026-10-12)**
- Refactoring of the addon structure and source code

**v2.34 (2026-10-09)**
- Added: Chart - Visualize gold and currency balances over selectable date ranges
- Added: Configurable date format
- Minor code adjustments

**v2.33 (2026-10-05)**
- Changed: Overview and Gold Display now use the native Blizzard UI appearance, with an optional border for the Gold Display
- Changed: Character data can now be deleted from the character selection menu
- Adapted to the latest version of Arcane Wizard: Library to ensure full compatibility

**v2.32 (2026-10-03)**
- Updated: Logo

**v2.31 (2026-09-27)**
- Added: Explicit New badge control per currency
- Changed: Mark currencies added in v2.30 as New
- Fixed: Show today's balance immediately after login or reload
- Minor code adjustments

**v2.30 (2026-09-24)**
- Added: Currency 'Arena Points' [burning crusade - classic anniversary edition]
- Added: Currency 'Honor Points' [burning crusade - classic anniversary edition] [mists of pandaria - classic]
- Added: Currency 'Conquest Points' [mists of pandaria - classic]
- Added: Currency 'Justice Points' [mists of pandaria - classic]
- Added: Currency 'Valor Points' [mists of pandaria - classic]
- Added: Currency 'Epicurean's Award' [retail]
- Added: Currency 'Ironpaw Token' [retail]
- Added: Currency 'Bronze Celebration Token' [retail]
- Added: Currency 'Spirit Shard' [retail]
- Added: Currency 'Restored Coffer Key' [retail]
- Added: Currency 'Untainted Mana-Crystals' [retail]
- Added: Currencies for the expansion 'Forever' [forever]
- Added: New badge after the names of currencies introduced in the current WoW patch
- Added: Currency balances and holding limits in dropdown menus
- Changed: Separate currency lists per game version; only the active list is checked at startup
- Changed: Display initial zero balances
- Changed: Group currencies from Legion onward by introduction patch in lists and dropdown menus [retail]
- Changed: Move delve currencies from Season to Delves [retail]
- Changed: Move Brawler's Gold from Battle for Azeroth to Legion [retail]
- Changed: Match currency categories to game data [mists of pandaria - classic]
- Updated: Compatibility with the beta client [forever]
- Updated: deDE localizations
- Removed: Currency 'Bronze' [retail]
- Removed: Currency 'Infinite Power' [retail]
- Removed: Currency 'Infinite Knowledge' [retail]
- Removed: Currency 'Luminous Dust' [retail]
- Adapted to the latest version of Arcane Wizard: Library to ensure full compatibility

**v2.29 (2026-09-22)**
- Adapted to the latest version of Arcane Wizard: Library to ensure full compatibility
- Minor code adjustments

**v2.28 (2026-09-18)**
- Added: Support for 'Forever'
- Changed: Character profiles and data are initialized centrally using GUIDs; existing gold and currency histories are migrated at login
- Changed: Addon initialization stops if the player identity is unavailable

**v2.27 (2026-09-13)**
- Updated: GitHub links following the organization rename to 'arcane-wizard-dev'

**v2.26 (2026-09-06)**
- Added: TOC version for patch 12.1.5 [retail]

**v2.25 (2026-08-30)**
- Minor code adjustments

**v2.24 (2026-08-21)**
- Added: Gold Display - A small movable display with a gold border shows the current gold and today's change with selectable coin detail, adaptive width, and a clickable translucent Aurarium logo

**v2.23 (2026-08-18)**
- Added: Changelog window available from the options menu
- Added: Changelog window available through the 'changelog' slash command
- Removed: Version notice chat messages
- Adapted to the latest version of Arcane Wizard: Library to ensure full compatibility

**v2.22 (2026-08-14)**
- Added: Currencies for the patch 'Midnight - The Curse of Ula’tek' [retail]
- Removed: TOC version for patch 12.0.7 [retail]

**v2.21 (2026-08-04)**
- Minor code adjustments

**v2.20 (2026-07-28)**
- Added: TOC version for patch 1.15.9 [classic]
- Removed: TOC version for patch 1.15.8 [classic]
- Adapted to the latest version of Arcane Wizard: Library to ensure full compatibility

**v2.19 (2026-07-18)**
- Minor code adjustments

**v2.18 (2026-07-12)**
- Added: Wago project page buttona
- Removed: TOC version for patch 5.5.3 [mists of pandaria - classic]
- Removed: TOC version for patch 2.5.5 [burning crusade - classic anniversary edition]

**v2.17 (2026-07-09)**
- Minor code adjustments

**v2.16 (2026-07-06)**
- Adapted to the latest version of Arcane Wizard: Library to ensure full compatibility

**v2.15 (2026-07-04)**
- Added: TOC version for patch 12.1.0 [retail]
- Added: TOC version for patch 2.5.6 [burning crusade - classic anniversary edition]
- Removed: TOC version for patch 12.0.5 [retail]
- Minor code adjustments

**v2.14 (2026-06-26)**
- Minor code adjustments

**v2.13 (2026-06-19)**
- Minor code adjustments

**v2.12 (2026-06-16)**
- Minor code adjustments

**v2.11 (2026-06-14)**
- Adapted to the latest version of Arcane Wizard: Library to ensure full compatibility

**v2.10 (2026-06-07)**
- Adapted to the latest version of Arcane Wizard: Library to ensure full compatibility

**v2.9 (2026-06-01)**
- Added: The ability to delete characters (with a confirmation dialog)
- Fixed: The buttons for navigating between months were disabled when entries were hidden, even though adjacent months still contained relevant data
- Adapted to the latest version of Arcane Wizard: Library to ensure full compatibility

**v2.8 (2026-05-30)**
- Added: Option to hide overview entries without balance changes
- Added: Profile settings with account profile and character profile selection
- Updated: deDE, enUS, ruRU localization
- Minor code adjustments

**v2.7 (2026-05-26)**
- Minor code adjustments

**v2.6 (2026-05-24)**
- Added: TOC version for patch 12.0.7 [retail]

**v2.5 (2026-05-10)**
- Added: TOC version for patch 5.5.4 [mists of pandaria - classic]
- Removed: TOC version for patch 12.0.1 [retail]

**v2.4 (2026-05-01)**
- Minor code adjustments

**v2.3 (2026-04-28)**
- Adapted to the latest version of Arcane Wizard: Library to ensure full compatibility

**v2.2 (2026-04-26)**
- Added: Currencies for the expansion 'Midnight' [retail]

**v2.1 (2026-04-21)**
- Updated: ruRU localization

**v2.0 (2026-04-20)**
- Added: Required dependency 'Arcane Wizard: Library'
- Changed: License
- Updated: Addon description
- Refactoring of the addon structure and source code

**v2.0-alpha.2 (2026-04-19)**
- Added: Required dependency 'Arcane Wizard: Library'
- Changed: License
- Updated: Addon description
- Refactoring of the addon structure and source code

**v2.0-alpha.1 (2026-04-19)**
- Added: Required dependency 'Arcane Wizard: Library'
- Changed: License
- Updated: Addon description
- Refactoring of the addon structure and source code

**v1.62 (2026-03-15)**
- Added: TOC version for patch 12.0.5 [retail]

**v1.61 (2026-02-27)**
- Added: Currencies for the category 'Profession' [retail]
- Updated: License

**v1.60 (2026-02-17)**
- Removed: TOC version for patch 12.0.0 [retail]

**v1.59 (2026-02-10)**
- Added: Currencies for the expansion 'Midnight' [retail]
- Removed: Currency 'Infinite Power' [retail]

**v1.58 (2026-01-29)**
- Added: Currency 'Twilight's Blade Insignia' [retail]
- Removed: Currency 'Infinite Power' [retail]
- Removed: Currency 'Infinite Knowledge' [retail]
- Fixed: Currencies are recorded correctly again [retail]

**v1.57 (2026-01-24)**
- Added: Currency 'Community Coupons' [retail]
- Removed: TOC version for patch 11.2.7 [retail]

**v1.56 (2026-01-21)**
- Fixed: Removed currencies no longer result in an error message [retail]

**v1.55 (2026-01-15)**
- Minor code adjustments

**v1.54 (2026-01-12)**
- Fixed: The option window can be opened again via the command line in patch 12.0.0 and higher [retail]

**v1.53 (2026-01-11)**
- Added: Support for 'Burning Crusade - Classic Anniversary Edition'
- Minor code adjustments

**v1.52 (2026-01-04)**
- Updated: ruRU localization (#5 - Thanks to Hollicsh)

**v1.51 (2025-12-22)**
- Added: Category 'Season' [retail]
- Added: Currency 'Undercoin' [retail]
- Added: Currencies for the expansion 'Midnight' [retail]

**v1.50 (2025-12-18)**
- Added: TOC version for patch 12.0.1 [retail]
- Removed: TOC version for patch 11.2.5 [retail]
- Removed: TOC version for patch 5.5.2 [mists of pandaria - classic]

**v1.49 (2025-11-23)**
- Added: TOC version for patch 12.0.0 [retail]
- Added: TOC version for patch 5.5.3 [mists of pandaria - classic]
- Removed: TOC version for patch 5.5.1 [mists of pandaria - classic]

**v1.48 (2025-10-28)**
- Added: TOC version for patch 1.15.8 [classic]
- Added: TOC version for patch 5.5.2 [mists of pandaria - classic]
- Added: TOC version for patch 11.2.7 [retail]
- Removed: TOC version for patch 1.15.7 [classic]

**v1.47 (2025-10-10)**
- Removed: TOC version for patch 11.2.0 [retail]

**v1.46 (2025-10-04)**
- Removed: TOC version for patch 5.5.0 [mists of pandaria - classic]

**v1.45 (2025-09-21)**
- Updated: Currencies for the event 'Legion Remix' [retail]

**v1.44 (2025-09-07)**
- Added: Currencies for the event 'Legion Remix' [retail]
- Changed: Output of debug messages

**v1.43 (2025-09-02)**
- Added: TOC version for patch 5.5.1 [mists of pandaria - classic]

**v1.42 (2025-08-26)**
- Minor code adjustments

**v1.41 (2025-08-17)**
- Added: TOC version for patch 11.2.5 [retail]

**v1.40 (2025-08-09)**
- Added: Currency 'Untethered Coin' [retail]
- Removed: TOC version for patch 11.1.7 [retail]

**v1.39 (2025-08-02)**
- Minor code adjustments

**v1.38 (2025-07-23)**
- Fixed: Compatibility with realm names that contain hyphens (#4 - Thanks to tflo)

**v1.37 (2025-07-22)**
- Minor code adjustments

**v1.36 (2025-07-15)**
- Added: Currencies for the expansion 'Wrath of the Lich King' [retail]
- Added: Currencies for the expansion 'Cataclysm' [retail]

**v1.35 (2025-07-10)**
- Added: TOC version for patch 11.2.0 [retail]

**v1.34 (2025-07-08)**
- Added: Currencies for the expansion 'Mists of Pandaria' [mists of pandaraia - classic]
- Updated: ruRU localization (#3 - Thanks to Hollicsh)

**v1.33 (2025-07-06)**
- Added: Support for 'Classic'
- Added: Support for 'Mists of Pandaria - Classic'
- Minor code adjustments

**v1.32 (2025-07-03)**
- Added: Currency 'Hellstone Shard'

**v1.31 (2025-07-01)**
- Added: Currencies for the expansion 'Mists of Pandaria'

**v1.30 (2025-06-29)**
- Added: Currencies for the expansion 'Warlord of Draenor'

**v1.29 (2025-06-26)**
- Minor code adjustments

**v1.28 (2025-06-24)**
- Added: Currencies for the expansion 'Legion'
- Minor code adjustments

**v1.27 (2025-06-22)**
- Added: Currencies for the expansion 'Battle for Azeroth'
- Updated: ruRU localization (#2 - Thanks to Hollicsh)

**v1.26 (2025-06-18)**
- Updated: deDE, enUS, ruRU localization
- Removed: TOC version for patch 11.1.5 (Retail)
- Minor code adjustments

**v1.25 (2025-06-12)**
- Minor code adjustments

**v1.24 (2025-06-07)**
- Added: Line background for better legibility of the values in the gold and currency overview

**v1.23 (2025-06-05)**
- Added: Currencies for the expansion 'Shadowlands'

**v1.22 (2025-06-02)**
- Added: TOC version for patch 11.1.7 (Retail)
- Removed: The automatic migration of data from the old data structure
- Minor code adjustments

**v1.21 (2025-05-30)**
- Deprecated: The automatic migration of data from the old data structure will be removed with the next release
- Minor code adjustments

**v1.20 (2025-05-28)**
- Updated: ruRU localization (#1 - Thanks to Hollicsh)

**v1.19 (2025-05-25)**
- Changed: New addon name
- Changed: New addon logo
- Changed: The version number scheme has been changed
- Changed: New database structure, the previous data is migrated
- Updated: deDE, enUS, ruRU localization

**v1.19-alpha.2 (2025-05-25)**
- Changed: New addon name
- Changed: New addon logo
- Changed: The version number scheme has been changed
- Changed: New database structure, the previous data is migrated
- Updated: deDE, enUS, ruRU localization

**v1.19-alpha.1 (2025-05-25)**
- Changed: New addon name
- Changed: New addon logo
- Changed: The version number scheme has been changed
- Changed: New database structure, the previous data is migrated

**v18 (2025-05-11)**
- Added: Access to the addon and the options via the addon compartment
- Minor code adjustments

**v17 (2025-05-07)**
- Updated: ruRU localization (Thanks to Hollicsh)

**v16 (2025-05-06)**
- Fixed: Incorrect addon versions were displayed
- Minor code adjustments

**v15 (2025-05-04)**
- Added: Currencies for the expansion 'Dragonflight'
- Added: New subpage in the options menu with information about the addon
- Changed: The classes and factions are now displayed in the character dropdown
- Updated: ruRU localization (Thanks to Hollicsh)
- Refactoring of the addon structure and source code

**v14 (2025-05-02)**
- Minor code adjustments

**v13 (2025-04-30)**
- Updated: ruRU localization (Thanks to Hollicsh)
- Minor code adjustments

**v12 (2025-04-29)**
- Minor code adjustments

**v11 (2025-04-29)**
- Added: The sum of all currencies across all characters is now displayed in a new tab
- Added: In the character tab, it is possible to switch between the different characters
- Changed: The design of the overview window has been adapted to the new WoW interface since patch 11.0
- Changed: The character and warband currencies are now displayed in separate tabs
- Minor code adjustments

**v10 (2025-04-27)**
- Changed: The version number scheme has been changed
- Refactoring of the addon structure and source code

**1.3.3 (2025-04-24)**
- Minor code adjustments

**1.3.2 (2025-04-23)**
- Updated: ruRU localization (Thanks to Hollicsh)
- Removed: TOC version for patch 11.1.0 (Retail)
- Minor code adjustments

**1.3.1 (2025-04-21)**
- Fixed: Gold changes were no longer recorded

**1.3.0 (2025-04-21)**
- Added: Minimap Button
- Updated: deDE, enUS, ruRU localization (Thanks to Hollicsh)
- Minor code adjustments

**1.2.0 (2025-04-19)**
- Changed: Separation of character and warband currencies in the selection dropdown
- Changed: New database structure, the previous data is migrated

**1.1.1 (2025-04-18)**
- Fixed: The overview window also opened automatically after a zone change

**1.1.0 (2025-04-17)**
- Added: ruRU localization (Thanks to Hollicsh)

**1.0.1 (2025-04-15)**
- Added: The overview window can now be closed with the ESC key

**1.0.0 (2025-04-14)**
- Initial release
