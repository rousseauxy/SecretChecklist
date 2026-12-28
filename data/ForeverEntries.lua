-- SecretChecklist Data File -- WoW: Forever
-- Loaded instead of data/SecretEntries.lua by SecretChecklist_Camelot.toc.
--
-- Forever has its own item, quest and map ids. The ids below come from
-- Wowhead's Forever database (wowhead.com/forever); the steps and coordinates
-- from the pinned posts of the community's forever-secrets channel and the
-- Wowhead guides linked on each entry. Map ids are the "/way #NNNN" numbers
-- those posts use. Run /secrets validate in the Forever client after editing:
-- it reports any map that refuses a waypoint.
--
-- The Manual Scavenger Hunt is unsolved, so it uses kind "mystery": the entry
-- only shows as collected once every step is done, and a step that the
-- community has not worked out yet is written as a note with no id. The
-- Scarlet Banner and Dawn Waker are solved but use the same kind, because
-- nothing else tracks a plain item or a chain like theirs; solved = true makes
-- them read as "Not collected" until done, instead of unknown.
--
-- sequential = true marks a chain that can only be done in order: a done step
-- then counts every step before it as done, and the entry completes on its
-- last step. Use it where earlier steps leave nothing to detect. The furthest
-- step is remembered per character, so it holds even after the item that
-- marked it is used up.
--
-- onQuestID on a step: done once that quest is in the quest log (or handed in),
-- for a step whose result is being offered a quest.

local SC = _G.SecretChecklist
if not SC then return end

SC.entries = {
	-- ------------------------------------------------
	-- TOYS
	-- ------------------------------------------------
	{ name = "Alcaz Operative Insignia", kind = "toy", itemID = 279471,
	  source = "Alcaz Prison, then a hidden treasure in Westfall and a faction contact.",
	  guideURL = "https://www.wowhead.com/forever/guide/alcaz-operative-disguise-toy-secret-walkthrough",
	  steps = {
		{ label = "Alcaz Prison — skip The Questioner, free Mason Connery", questID = 96335, note = "Do NOT kill the first boss, The Questioner, on the way in. At the end of the dungeon the prisoner Mason Connery asks you to kill The Questioner and bring back his key. Kill him, return the key to Mason." },
		{ label = "More Valuable Than Gold — Moonbrook inn, Westfall", questID = 96337, note = "Mason gives this quest and a note reading 'WF, 43.4, 67.8'. It leads to the second floor of the Moonbrook inn: interact with the floorboards by the box, then turn the quest in for a Document Box. It vendors for 25g — do NOT sell it.", waypoint = { mapID = 1436, x = 0.434, y = 0.678 } },
		{ label = "State Secrets — hand in the Document Box", itemID = 274041, questIDs = { 96376, 96377, 96379 }, note = "Horde: Nazgrel in Grommash Hold, Orgrimmar, next to Thrall. Alliance: Renzik \"The Shiv\" in the SI:7 building, Old Town, Stormwind. Either faction: Rix Xizzix in Booty Bay, near the auction house @ 28.4, 75.8. Rewards a Fractured Insignia, gold and experience. Handing in one version completes all three, so it is one insignia per character.",
		  factionWaypoint = { horde = { mapID = 1454, x = 0.326, y = 0.366 }, alliance = { mapID = 1453, x = 0.788, y = 0.708 } } },
		{ label = "Collect 6 Fractured Insignia and combine them", itemID = 279450, count = 6, note = "The Fractured Insignia is tradeable: buy the other five or trade with friends. Combining all six teaches the Alcaz Operative Insignia toy (a Defias disguise)." },
	  },
	},
	-- Found by SeventeenUncles where Season of Discovery hid the Rainbow
	-- Generator quest. No waypoints: the steps are all inside the dungeon.
	{ name = "Traveler's Symbols", kind = "toy", itemID = 221315,
	  source = "Blackrock Depths: a parkour route over the lava east of the Ring of Law.",
	  guideURL = "https://www.wowhead.com/forever/guide/travelers-symbols-toy-secret-walkthrough",
	  steps = {
		{ label = "Blackrock Depths — the bridge north of the Ring of Law", note = "Find the platform just east of the Ring of Law. A bridge leads north over the lava from there. A level 60 dungeon: bring a group." },
		{ label = "Clear the bridge", note = "While on the bridge, clear the Blazing Fireguards and Shadowforge Dwarves in front of you before you start jumping." },
		{ label = "Parkour to the hidden spot — Traveler's Symbols", itemID = 221315, note = "The route the Rainbow Generator quest used in Season of Discovery. The Wowhead guide and SeventeenUncles' video show the jumps." },
		{ label = "Optional: Premo's Poise-Demanding Uniform", itemID = 221316, note = "A shirt found in the same place. Using it turns you to face your target; it was key to the Seventeen & the Secret Agents secret in Season of Discovery, so keep it." },
		{ label = "Optional: Student Fodder", itemID = 216619, note = "Also found there. Food, so this step goes back to not done once you have eaten it all." },
	  },
	},

	-- ------------------------------------------------
	-- PETS
	-- ------------------------------------------------
	-- Species ids read in game with C_PetJournal.GetPetInfoByItemID (2026-12-22).
	{ name = "Musical Gustjumper", kind = "pet", speciesID = 5005, itemID = 268109,
	  source = "Sing to a frog at a waterfall on Zephras Isle and it joins you.",
	  guideURL = "https://www.wowhead.com/forever/news/how-to-get-the-new-musical-gustjumper-pet-in-wow-forever-383087",
	  steps = {
		{ label = "/sing to a Musical Gustjumper — Zephras Isle", itemID = 268109, speciesID = 5005, note = "Take the road south from Thendal Village, then cross the field to the top of the waterfall; the path below it is too far. The frogs sit on a rock there, and the log gets you close. Target one and /sing: it sings back and the group vanishes. Click the single frog that appears on the log to get the pet. Doable at any level.", waypoint = { mapID = 2521, x = 0.515, y = 0.723 } },
	  },
	},

	-- ------------------------------------------------
	-- QUESTS
	-- ------------------------------------------------
	-- The Cozy Sleeping Bag is an ordinary item here, not a toy, so the entry
	-- completes on the chain's last quest. itemID makes it show under the
	-- item's name rather than that quest's title.
	{ name = "Cozy Sleeping Bag", kind = "quest", questID = 79976, itemID = 211527,
	  source = "Quest chain across Azeroth from level 14; also rewards 5 Student Fodder along the way.",
	  guideURL = "https://www.wowhead.com/forever/guide/cozy-sleeping-bag-locations-rewards",
	  steps = {
		{ label = "Burned-Out Remains — start the chain", questIDs = { 79008, 79007 }, note = "Requires level 14. Alliance and Horde visit the same two sites in the opposite order.",
		  factionSubsteps = {
			alliance = {
				{ label = "Westfall, Alexston Farmstead — click the Burned-Out Remains by the wrecked cart and accept the quest", questIDs = { 79008, 79007 }, waypoint = { mapID = 1436, x = 0.370, y = 0.500 } },
				{ label = "The Barrens, burnt tower south of Camp Taurajo — click the remains, turn in and take Stepping Stones from the board", questIDs = { 79008, 79007 }, waypoint = { mapID = 1413, x = 0.460, y = 0.740 } },
			},
			horde = {
				{ label = "The Barrens, burnt tower south of Camp Taurajo — click the Burned-Out Remains and accept the quest", questIDs = { 79008, 79007 }, waypoint = { mapID = 1413, x = 0.460, y = 0.740 } },
				{ label = "Westfall, Alexston Farmstead — click the remains by the wrecked cart, turn in and take Stepping Stones", questIDs = { 79008, 79007 }, waypoint = { mapID = 1436, x = 0.370, y = 0.500 } },
			},
		  },
		},
		{ label = "Stepping Stones — abandoned camp, Stonetalon Mountains", questID = 79192, note = "Take the path northeast of Sun Rock Retreat @ 50.9, 52.3 up to the camp and click the Pocket Litter on top of a box.", waypoint = { mapID = 1442, x = 0.406, y = 0.524 } },
		{ label = "Optional: Rekindle — the camp's fire pit", questID = 80001, note = "Light the fire pit in the middle of the camp with the Simple Wood and Flint and Tinder from the previous quest. Not needed for the bag." },
		{ label = "Scramble — Mound of Dirt", questID = 79980, note = "From the camp, climb the hill straight north and jump across to the Mound of Dirt.", waypoint = { mapID = 1442, x = 0.396, y = 0.498 } },
		{ label = "Wet Job — Eagle Figurine, Loch Modan dam", questID = 79974, note = "Jump onto the carved heads facing the Wetlands to reach the figurine. Tricky to reach safely as Horde.", waypoint = { mapID = 1432, x = 0.494, y = 0.129 } },
		{ label = "Eagle's Fist — Messenger Bag, Thoradin's Wall", questID = 79975, note = "Use the cart on the Hillsbrad side to climb into the wall, go through the room and look outside to the right for the hanging bag. The climb: at the cart, jump on the cylinder first, then to the higher beam on the right, then over to the ladder. On the next wall, start on the lower-left cluster of rocks and work up the bigger ones. For the last section, start on the beam on the left. Turn off speed boosts such as Aspect of the Cheetah.", waypoint = { mapID = 1424, x = 0.873, y = 0.496 } },
		{ label = "This Must Be The Place — Hastily Rolled-Up Satchel", questID = 79976, itemID = 211527, note = "Click the satchel below the Messenger Bag to finish the chain and receive the Cozy Sleeping Bag." },
	  },
	},
	-- The torch is an ordinary item; An Unfortunate End is the instant turn-in
	-- that hands it out, so the quest is the record that survives losing it.
	{ name = "Night Watchman's Torch", kind = "quest", questID = 98372, itemID = 280612,
	  source = "An instant turn-in from a slain Night Watch Guard in Duskwood. Both factions, any level. Also needed for Dawn Waker and the scavenger hunt.",
	  guideURL = "https://www.wowhead.com/forever/guide/night-watchmans-torch-guide-quest-location",
	  steps = {
		{ label = "Find the slain Night Watch Guard — Duskwood", note = "First found at the top of Raven Hill Cemetery among level 25 ghouls, but the guard moves between ten reported spots in Duskwood: check each pin until you find him.",
		  waypoints = {
			{ mapID = 1431, x = 0.210, y = 0.320, label = "Raven Hill Cemetery (top)" },
			{ mapID = 1431, x = 0.209, y = 0.344, label = "Raven Hill Cemetery" },
			{ mapID = 1431, x = 0.237, y = 0.334, label = "Raven Hill Cemetery" },
			{ mapID = 1431, x = 0.170, y = 0.540, label = "Raven Hill" },
			{ mapID = 1431, x = 0.218, y = 0.726, label = "Inside a house" },
			{ mapID = 1431, x = 0.300, y = 0.674, label = "Vul'Gol Ogre Mound" },
			{ mapID = 1431, x = 0.459, y = 0.783, label = "Southern Duskwood" },
			{ mapID = 1431, x = 0.478, y = 0.594, label = "Central Duskwood" },
			{ mapID = 1431, x = 0.661, y = 0.341, label = "Northeastern Duskwood" },
			{ mapID = 1431, x = 0.688, y = 0.697, label = "Tranquil Gardens Cemetery" },
		  },
		},
		{ label = "An Unfortunate End — accept and hand straight back", questID = 98372, itemID = 280612, note = "The dead guard still offers the quest. It is an instant turn-in: accept it and return it to him for the torch. It lights up dark places anywhere except inns and capital cities." },
	  },
	},
	-- The banner is an ordinary item with no quest behind it and no kind that
	-- tracks a plain item, so it is a sequential mystery that completes when
	-- the banner is in your bags.
	{ name = "Scarlet Banner", kind = "mystery", sequential = true, solved = true,
	  source = "A four-zone puzzle ending in the Scarlet Monastery Library (the Season of Discovery Pain Suppression rune). A cosmetic campsite banner. Level 33+ for the Library.",
	  guideURL = "https://www.wowhead.com/forever/guide/collections/scarlet-banner-puzzle-locations",
	  steps = {
		{ label = "Collect the four Echoes from graves",
		  substeps = {
			{ label = "Graveyard Echo — Scarlet Monastery Graveyard", itemID = 215426, note = "About halfway down the grave area of the Graveyard wing, on the left inside a fenced area." },
			{ label = "Arathi Echo — Go'shek Farm, Arathi Highlands", itemID = 215427, waypoint = { mapID = 1417, x = 0.620, y = 0.540 } },
			{ label = "Theramore Echo — Grave, Dustwallow Marsh", itemID = 215428, waypoint = { mapID = 1445, x = 0.637, y = 0.425 } },
			{ label = "Swamp Echo — Swamp of Sorrows", itemID = 215425, waypoint = { mapID = 1435, x = 0.168, y = 0.538 } },
		  },
		},
		{ label = "Scarlet Monastery Library — activate the Echoes at the statues", note = "With all four Echoes in your bags, use each at its statue in this order: Warrior Statue: Swamp Echo. Mage Statue: Arathi Echo. Paladin Statue: Theramore Echo. Priest Statue: Graveyard Echo." },
		{ label = "Loot the glowing object — Scarlet Banner", itemID = 278030, note = "Appears in the middle of the room once every statue is done. Needs a Campfire nearby to raise it." },
	  },
	},
	-- The Chicken Egg teaches a companion. CLUCK! is repeatable, so its quest
	-- flag does not stay set: owning the pet (petItemID) is what marks it
	-- done. Its Forever species id is not published, so it is resolved from
	-- the item.
	{ name = "Chicken Egg", kind = "quest", questID = 3861, itemID = 11110, petItemID = 11110,
	  source = "Alliance only. Befriend a farm chicken with /chicken and feed it for the CLUCK! quest; the reward is the Chicken Egg companion.",
	  guideURL = "https://www.wowhead.com/forever/quest=3861/cluck",
	  steps = {
		{ label = "/chicken at a farm chicken until it offers CLUCK!", onQuestID = 3861, note = "Alliance only. Target a chicken and /chicken at it, repeatedly (a macro helps): it can take many tries before the chicken offers the quest. There are chickens right next to Farmer Saldean in Westfall @ 56.2, 31.8, where you buy the feed.", waypoint = { mapID = 1436, x = 0.562, y = 0.318 } },
		{ label = "Buy Special Chicken Feed from Farmer Saldean", itemID = 11109, note = "Westfall, Saldean's Farm @ 56.0, 31.2.", waypoint = { mapID = 1436, x = 0.560, y = 0.312 } },
		{ label = "CLUCK! — /chicken again, then hand over the feed", questID = 3861, itemID = 11110, petItemID = 11110, note = "Return to the same chicken that gave you the quest, target it and /chicken (not /cheer, whatever the quest text says). Wait a few seconds for the question mark, then give it the feed. It lays the Chicken Egg and runs off: pick up the egg." },
	  },
	},

	{ name = "Excitable Slime", kind = "quest", questID = 97583, itemID = 275682, petItemID = 275682,
	  source = "Horde only. Dance with a slime in the Undercity canal and feed it sludge for the WRIGGLE. quest; the reward is the Excitable Slime companion.",
	  guideURL = "https://warcraft-secrets.com/guides/excitable-slime",
	  steps = {
		{ label = "Buy Nutritious Slime Sludge from Boyle — Undercity", itemID = 278265, note = "Horde only. Boyle @ 55.5, 64.1.", waypoint = { mapID = 1458, x = 0.555, y = 0.641 } },
		{ label = "/dance at an Excitable Slime in the canal", onQuestID = 97583, note = "Target a slime in the canal sludge and /dance at it, repeatedly, until chat says it wriggles in place while facing you. Stand on the edge, not in the sludge: you can't dance while swimming." },
		{ label = "WRIGGLE. — inspect the slime and hand it straight back", questID = 97583, itemID = 275682, petItemID = 275682, note = "Click the slime to accept WRIGGLE., then turn it in to receive the Excitable Slime pet." },
	  },
	},

	-- Library books: one turn-in quest per book, and the two reward tiers are
	-- quests of their own. Greater Friend of the Library has three quest ids
	-- (questIDs), any of which counts as collected.
	{ name = "Library Books", kind = "quest", questIDs = { 79536, 82208, 84394 }, icon = "Interface\\Icons\\INV_Misc_Book_09",
	  source = "Find books across Azeroth and donate them to the library. 10 books: Friend of the Library. 20 books: Greater Friend of the Library.",
	  guideURL = "https://www.wowhead.com/forever/guide/library-book-locations-and-rewards",
	  steps = {
		{ label = "Where to donate", note = "Hand each book in as its own quest. If the librarian will not take a level 60 book, try the mage trainer next to them. Alliance: Garion Wendell, top of the mage tower in Stormwind. Horde: Owen Thadd in Undercity. All 40 in one route: https://www.youtube.com/watch?v=reF3hqSufkA",
		  factionWaypoint = {
			alliance = { mapID = 1453, x = 0.378, y = 0.802 },
			horde    = { mapID = 1458, x = 0.734, y = 0.330 },
		  },
		},
		{ label = "Friend of the Library — 10 books", questID = 78150, note = "Reward: Scholarly Pendant or Erudite's Amulet." },
		{ label = "Greater Friend of the Library — 20 books", questID = 79536, note = "Level 20+. Reward: Field Researcher's Loop or Philanthropist's Ring." },
		{ label = "Greater Friend of the Library — 25 books", questID = 82208, note = "Level 35+. A second Greater Friend quest with its own choice of three rewards." },
		{ label = "Greater Friend of the Library — 35 books", questID = 84394, note = "Level 50+. A third Greater Friend quest with its own choice of three rewards." },
		{ label = "Everyday Etiquette — Azshara", questID = 81952, itemID = 220348, note = "Solo. @ 20.7, 62.0.", waypoint = { mapID = 1447, x = 0.207, y = 0.620 } },
		{ label = "Nar'thalas Almanac, Vol. 74 — Darkshore", questID = 78124, itemID = 209843, note = "Solo. @ 59.6, 22.2.", waypoint = { mapID = 1439, x = 0.596, y = 0.222 } },
		{ label = "Demons and You — Desolace", questID = 79950, itemID = 215817, note = "Group. @ 55.1, 26.2.", waypoint = { mapID = 1443, x = 0.551, y = 0.262 } },
		{ label = "RwlRwlRwlRwl! — Dustwallow Marsh", questID = 79952, itemID = 215822, note = "Group. @ 57.2, 20.8.", waypoint = { mapID = 1445, x = 0.572, y = 0.208 } },
		{ label = "Northern Kalimdor - A Comprehensive Guide — Felwood", questID = 84397, itemID = 228134, note = "Solo, hard. @ 65.2, 3.3.", waypoint = { mapID = 1448, x = 0.652, y = 0.033 } },
		{ label = "The Liminal and the Arcane — not obtainable in Forever", itemID = 220347, note = "Skip it. In Season of Discovery this book needed the Emerald Dream phase, which Forever does not have, and its turn-in quest has been removed. The book is in the game data, but nobody has found it. The old location was Feralas @ 50.6, 15.7." },
		{ label = "The Lessons of Ta'zo — Orgrimmar", questID = 79094, itemID = 207972, note = "Solo. @ 38.7, 78.4.", waypoint = { mapID = 1454, x = 0.387, y = 0.784 } },
		{ label = "Fury of the Land — Stonetalon Mountains", questID = 78149, itemID = 209851, note = "Solo. @ 74.4, 85.7.", waypoint = { mapID = 1442, x = 0.744, y = 0.857 } },
		{ label = "Legends of the Tidesages — Tanaris", questID = 81949, itemID = 220346, note = "Group, hard. @ 72.7, 47.8.", waypoint = { mapID = 1446, x = 0.727, y = 0.478 } },
		{ label = "Arcanic Systems Manual — The Barrens", questID = 78145, itemID = 209847, note = "Solo. @ 56.3, 8.8.", waypoint = { mapID = 1413, x = 0.563, y = 0.088 } },
		{ label = "Baxtan: On Destructive Magics — The Barrens", questID = 79097, itemID = 208800, note = "Solo. @ 62.7, 36.3.", waypoint = { mapID = 1413, x = 0.627, y = 0.363 } },
		{ label = "Secrets of the Dreamers — The Barrens", questID = 78143, itemID = 209846, note = "Solo. The pin is the entrance of the Cavern of Mists @ 46.0, 36.5; the scrolls are inside, around 52.8, 54.7 on the cave map.", waypoint = { mapID = 1413, x = 0.460, y = 0.365 } },
		{ label = "Geomancy: The Stone-Cold Truth — Thousand Needles", questID = 79947, itemID = 215683, note = "Group, level 28. @ 34.4, 40.1.", waypoint = { mapID = 1441, x = 0.344, y = 0.401 } },
		{ label = "Ka-Boom! — Winterspring", questID = 84399, itemID = 228136, note = "Solo, hard, long run. @ 60.7, 37.7.", waypoint = { mapID = 1452, x = 0.607, y = 0.377 } },
		{ label = "Defensive Magics 101 — Alterac Mountains", questID = 79948, itemID = 215815, note = "Solo. @ 48.4, 57.6.", waypoint = { mapID = 1416, x = 0.484, y = 0.576 } },
		{ label = "A Web of Lies: Debunking Myths and Legends — Arathi Highlands", questID = 79949, itemID = 215816, note = "Depends. @ 73.6, 65.2.", waypoint = { mapID = 1417, x = 0.736, y = 0.652 } },
		{ label = "Mummies: A Guide to the Unsavory Undead — Badlands", questID = 79951, itemID = 215820, note = "Solo. @ 56.7, 39.9.", waypoint = { mapID = 1418, x = 0.567, y = 0.399 } },
		{ label = "Conjurer's Codex — Blasted Lands", questID = 81956, itemID = 220353, note = "Solo, may need a wait. @ 55.4, 32.2.", waypoint = { mapID = 1419, x = 0.554, y = 0.322 } },
		{ label = "Stonewrought Design — Burning Steppes", questID = 81953, itemID = 220349, note = "Solo. @ 29.0, 28.9.", waypoint = { mapID = 1428, x = 0.290, y = 0.289 } },
		{ label = "Magma or Lava? — Burning Steppes", questID = 84396, itemID = 228133, note = "Solo. @ 29.6, 28.2.", waypoint = { mapID = 1428, x = 0.296, y = 0.282 } },
		{ label = "Crimes Against Anatomy — Duskwood", questID = 78147, itemID = 209849, note = "Solo. @ 16.6, 28.5.", waypoint = { mapID = 1431, x = 0.166, y = 0.285 } },
		{ label = "A Study of the Light — Eastern Plaguelands", questID = 84398, itemID = 228135, note = "Solo. @ 71.8, 48.2.", waypoint = { mapID = 1423, x = 0.718, y = 0.482 } },
		{ label = "Scourge: Undead Menace or Misunderstood? — Eastern Plaguelands", questID = 84401, itemID = 228140, note = "Solo. @ 31.3, 21.0.", waypoint = { mapID = 1423, x = 0.313, y = 0.210 } },
		{ label = "The Knight and the Lady — Eastern Plaguelands", questID = 84400, itemID = 228138, note = "Solo. @ 47.3, 42.3.", waypoint = { mapID = 1423, x = 0.473, y = 0.423 } },
		{ label = "Archmage Theocritus' Research Journal — Elwynn Forest", questID = 79092, itemID = 203755, note = "Solo. @ 65.4, 70.1.", waypoint = { mapID = 1429, x = 0.654, y = 0.701 } },
		{ label = "Venomous Journeys — The Hinterlands", questID = 81954, itemID = 220350, note = "Solo. @ 36.0, 72.8.", waypoint = { mapID = 1425, x = 0.360, y = 0.728 } },
		{ label = "Archmage Antonidas: The Unabridged Autobiography — Ironforge", questID = 79091, itemID = 203754, note = "Depends, easy for Alliance. @ 75.7, 10.5.", waypoint = { mapID = 1455, x = 0.757, y = 0.105 } },
		{ label = "Rumi of Gnomeregan: The Collected Works — Westfall or Loch Modan", questID = 79093, itemID = 208860, note = "Solo. On a table in the Sentinel Hill inn, Westfall @ 52.7, 53.8 (the inn, not the tower). Also on the table in front of Drac Roughcut in the Thelsamar inn, Loch Modan @ 35.6, 48.9, but Horde cannot enter that one. Horde: stand behind the Westfall inn and loot it through the wall, or zoom out and look through the hole in the roof; the interact key helps.",
		  waypoints = {
			{ mapID = 1436, x = 0.527, y = 0.538, label = "Sentinel Hill inn, Westfall" },
			{ mapID = 1432, x = 0.356, y = 0.489, label = "Thelsamar inn, Loch Modan (Alliance)" },
		  },
		},
		{ label = "Runes of the Sorcerer-Kings — Loch Modan", questID = 78148, itemID = 209850, note = "Solo. @ 77.4, 14.0.", waypoint = { mapID = 1432, x = 0.774, y = 0.140 } },
		{ label = "A Mind of Metal — Searing Gorge", questID = 81955, itemID = 220352, note = "Group, hard. @ 37.8, 49.3.", waypoint = { mapID = 1427, x = 0.378, y = 0.493 } },
		{ label = "Ataeric: On Arcane Curiosities — Silverpine Forest", questID = 79096, itemID = 210177, note = "Solo. @ 43.4, 41.2.", waypoint = { mapID = 1421, x = 0.434, y = 0.412 } },
		{ label = "The Dalaran Digest, Vol. 23 — Silverpine Forest", questID = 78127, itemID = 209844, note = "Solo. @ 63.5, 63.1.", waypoint = { mapID = 1421, x = 0.635, y = 0.631 } },
		{ label = "Basilisks: Should Petrification be Feared? — Stranglethorn Vale", questID = 79535, itemID = 213165, note = "Group, or a pet. @ 41.4, 50.9.", waypoint = { mapID = 1434, x = 0.414, y = 0.509 } },
		{ label = "A Luddite's Guide to Caring for Your Demonic Pet — Swamp of Sorrows", itemID = 215824, note = "Possibly not obtainable yet. The book is inside the Rusted Cage, west of the goblin enclave @ 61.4, 22.4. It can no longer be looted through the bars: you need the Rusted Cage Key, said to drop from the Lost One mobs, but players report hours of farming with no drop. Its turn-in quest has also been removed, so this step only shows done while the book is in your bags.", waypoint = { mapID = 1435, x = 0.614, y = 0.224 } },
		{ label = "Sanguine Sorcery — Swamp of Sorrows", questID = 81947, itemID = 220345, note = "Solo. On top of the Sunken Temple, outside the dungeon @ 70.0, 51.0.", waypoint = { mapID = 1435, x = 0.700, y = 0.510 } },
		{ label = "The Apothecary's Metaphysical Primer — Tirisfal Glades", questID = 79095, itemID = 208185, note = "Depends, easy for Horde. @ 59.4, 52.3.", waypoint = { mapID = 1420, x = 0.594, y = 0.523 } },
		{ label = "Necromancy 101 — Western Plaguelands", questID = 84402, itemID = 228141, note = "Solo. @ 69.4, 72.8.", waypoint = { mapID = 1422, x = 0.694, y = 0.728 } },
		{ label = "Undead Potatoes — Western Plaguelands", questID = 84395, itemID = 228132, note = "Solo. @ 38.3, 54.6.", waypoint = { mapID = 1422, x = 0.383, y = 0.546 } },
		{ label = "Bewitchments and Glamours — Westfall", questID = 78142, itemID = 209845, note = "Solo. @ 45.4, 70.5.", waypoint = { mapID = 1436, x = 0.454, y = 0.705 } },
		{ label = "Goaz Scrolls — Wetlands", questID = 78146, itemID = 209848, note = "Solo. Whelgar's Excavation Site @ 33.6, 47.8 (not the new dungeon with a similar name). From the entrance head south past the second wooden bridge: the scrolls are inside a large half-buried vase lying on its side.", waypoint = { mapID = 1437, x = 0.336, y = 0.478 } },
	  },
	},

	-- ------------------------------------------------
	-- MYSTERIES (chains tracked step by step)
	-- ------------------------------------------------
	-- sequential: talking to NPCs leaves no trace and the globe, the cleansing
	-- items and the Arcanum are used up later, so a done step vouches for
	-- every step before it.
	{ name = "Dawn Waker", kind = "mystery", sequential = true, solved = true, requiredFor = { "Shen'dorei Wisp — Ancient Wisdom" },
	  source = "Solved: restoring Eluvi'tor, a one-handed sword, also gives the Shen'dorei Wisp pet; Eluvi'ana comes earlier in the chain. The final step needs a larger group with a tank. The wisp gains Ancient Wisdom at night elf sites across Azeroth, so there may be more to find.",
	  guideURL = "https://www.wowhead.com/forever/guide/dawn-waker-secret-walkthrough",
	  steps = {
		-- No questID: Coming of Age is only offered to players with Skyborne
		-- access, and everyone else takes the ring from the top floor, so
		-- holding the ring is what marks this step done.
		{ label = "Ancient Heirloom ring — Thendal Village, Zephras Isle", itemID = 264908, note = "With Skyborne access: accept Coming of Age from Ailee Farheart and turn it in to Rorian the Dayseeker nearby for the ring. Without it: take the ring from the top floor of a nearby building @ 41.7, 23.4. Wear it: several later steps only appear with the ring equipped.",
		  waypoints = {
			{ mapID = 2521, x = 0.4283, y = 0.2345, label = "Ailee Farheart (Skyborne only)" },
			{ mapID = 2521, x = 0.417, y = 0.234, label = "Heirloom Ring (top floor)" },
		  },
		},
		{ label = "Get the Night Watchman's Torch", questID = 98372, itemID = 280612, note = "From the slain Night Watch Guard in Duskwood (see the Night Watchman's Torch entry). Needed to reveal the Ancient Hilt (and several scavenger-hunt objects)." },
		{ label = "The Ancient Hilt — Ruins of Ban'aethal", questID = 93161, note = "Use the Night Watchman's Torch at the Ruins of Ban'aethal on Zephras Isle to uncover the Ancient Hilt. Altairus roams nearby: wait until he is asleep before you go in. Then take it to Ealaane Nimbuswalker @ 65.94, 74.37.", waypoint = { mapID = 2521, x = 0.5813, y = 0.2406 } },
		{ label = "Eluvi'ana — find the Ancient Skyborne Blade", questID = 97029, itemID = 276188, note = "The blade (item 264501) is in a small blue Ancient Sword somewhere on Zephras Isle; five spawn points are known. Bring it to Ealaane Nimbuswalker for Eluvi'ana.",
		  waypoints = {
			{ mapID = 2521, x = 0.476, y = 0.719, label = "Skyborne Blade (mountainside)" },
			{ mapID = 2521, x = 0.4894, y = 0.7268, label = "Skyborne Blade 1" },
			{ mapID = 2521, x = 0.5040, y = 0.4430, label = "Skyborne Blade 2" },
			{ mapID = 2521, x = 0.6625, y = 0.4315, label = "Skyborne Blade 3" },
			{ mapID = 2521, x = 0.5990, y = 0.8220, label = "Skyborne Blade 4" },
			{ mapID = 2521, x = 0.6594, y = 0.7437, label = "Ealaane Nimbuswalker" },
		  },
		},
		{ label = "Befouled Water Globe", itemID = 282337, note = "Around level 22. Horde: kill Baron Aquanis in Blackfathom Deeps for the Strange Water Globe, turn it in to Je'neu at Zoram'gar Outpost, then talk to him again to get the globe back. Alliance: combine 20 Mathystra Amulet Fragments from the naga at the Ruins of Mathystra, use the amulet at the water structure @ 58.9, 22.6 in Darkshore, kill Baron Marinous, turn his globe in to Onu at the Grove of the Ancients and talk to him again.",
		  factionWaypoint = { horde = { mapID = 1440, x = 0.116, y = 0.342 }, alliance = { mapID = 1439, x = 0.436, y = 0.764 } } },
		{ label = "Zoram Strand — speak with the Highborne Spirit", note = "With the ring equipped and the globe in your bags, a Highborne Spirit appears and sends you to the Tower of Althalaxx in Darkshore.", waypoint = { mapID = 1440, x = 0.1568, y = 0.1933 } },
		{ label = "Narassin's Tome — Tower of Althalaxx", itemID = 282404, note = "Kill Narassin at the top of the tower for the Azsharan Key, open the strongbox behind him for the tome, then return to the Highborne Spirit.", waypoint = { mapID = 1439, x = 0.564, y = 0.265 } },
		{ label = "Show the Hilt, Eluvi'ana and the Tome to Mordent Evenshade", questID = 98642, note = "Shen'dralas. Speak with the Highborne Spirit first. If Mordent has no option to show him something, check that the Ancient Heirloom, Ancient Hilt, Eluvi'ana, Befouled Water Globe and Narassin's Tome are all in your bags. He names the three cleansing items below.", waypoint = { mapID = 2652, x = 0.3505, y = 0.4649 } },
		{ label = "Gather the three cleansing items",
		  substeps = {
			{ label = "Star of Elune — Shen'dralar Vault, Feralas (4 players)", itemID = 282548, note = "Vault in the middle of the ground floor of the ogre temple in southern Feralas; ring buff needed to see it. Four players stand on the switches at 58.5, 71.0 (second floor), 57.3, 71.7, 59.7, 72.0 and 61.1, 73.6 and toggle them together; the chat says something unlocks and the vault can be opened. The switches have a cooldown before they can be used again (switching layers skips it). Recommended at level 50+.", waypoint = { mapID = 1444, x = 0.585, y = 0.716 } },
			{ label = "Abyssal Mote — Abyssal Chest underwater, Azshara", itemID = 282547, note = "Do the quest chain from Petty Squabbles (Alliance) or Fall From Grace (Horde) through Kirith and Loramus up to The Name of the Beast, then speak with Lord Arkkoroc, who tells you where the mote lies. The chest is deep underwater: bring a Draught of Water Breathing unless you are a Druid, Shaman, Warlock or Undead.", waypoint = { mapID = 1447, x = 0.660, y = 0.541 } },
			{ label = "Tears of Anguish — Lake Kel'theril, Winterspring", itemID = 282431, count = 20, note = "You need 20. They drop from Anguished and Suffering Highborne after you have talked to Mordent. Ring not required; not a guaranteed drop.", waypoint = { mapID = 1452, x = 0.536, y = 0.432 } },
		  },
		},
		{ label = "Cleanse the globe at the Shrine of Coalescence, Hyjal", itemID = 282699, note = "Bring the three items and the globe; use the globe from your bags at the shrine for the Cleansed Water Globe. Show it to Mordent, who sends you to Prince Tortheldrin in Dire Maul.", waypoint = { mapID = 2482, x = 0.727, y = 0.372 } },
		{ label = "Optional: Prince Tortheldrin and the Royal Seal of Eldre'Thalas", note = "Not needed to progress; it only gives a clue. Dire Maul West (Capital Gardens). Without the seal he refuses to say more about Eluvi'ana and Eluvi'tor. Wear the Royal Seal of Eldre'Thalas (a trinket from your class book quest in Dire Maul) while you speak with him, then speak with Lorekeeper Lydros." },
		{ label = "Craft the Arcanum of Binding", questID = 98685, itemID = 282707, note = "First complete Elven Legends (level 54+; quest 7482 Alliance, 7481 Horde) to unlock the librams; the library in Dire Maul North needs the Crescent Key from Pusillin in Dire Maul East. Then bring the Libram of Binding (drops in Dire Maul), 1 Pristine Black Diamond, 2 Large Brilliant Shard and 1 Arcane Crystal to Lorekeeper Lydros." },
		{ label = "Use the Arcanum on the Ancient Hilt — Scrawled Note", itemID = 283387, note = "Speak with Prince Tortheldrin again for the Scrawled Note: \"As night dances on, so must day wake / To rejoin one, its pair must await / So only pure of heart may wield / Blade high or perfect dark must yield // In flames born of air it must be cast / Only then will the spirit bind at last\" (signed: L)" },
		-- No questID: a group member may have forged Quel'Serrar long before the
		-- rest of the chain, and in a sequential chain that would mark every
		-- earlier step done.
		{ label = "Quel'Serrar — one Paladin or Warrior in the group", note = "One group member needs Quel'Serrar, from The Forging of Quel'Serrar in Dire Maul; a friend who already has it can come along instead. Quel'Shalla, the Perfect Darkness, from the Barrow Deeps raid works too (see its own entry)." },
		{ label = "Forge Eluvi'tor — Altairus, Zephras Isle (group with a tank)", itemID = 284042, petItemID = 282291, note = "Altairus hits hard: bring a larger group with a tank. Do not pull him yet. One player places the bound Ancient Hilt in front of him; then pull. He melees for a few seconds, breathes once and flies away. While the breath hits the hilt, the player with Eluvi'ana and the player with Quel'Serrar each click the hilt to channel (about 10 seconds). Everyone who did every earlier step can then loot Eluvi'tor, but only with the enchanted Ancient Hilt and the items from the earlier steps in their bags; then the Shen'dorei Wisp lands in your bags.", waypoint = { mapID = 2521, x = 0.582, y = 0.246 } },
	  },
	},

	-- Tracked by the last of four quests that are all named The Darkened Glaive
	-- (97269, 96769, 97272, 97273). The glaive is swapped for Quel'Shalla at the
	-- end, so the chain is sequential to keep the earlier steps done.
	{ name = "Quel'Shalla, the Perfect Darkness", kind = "quest", questID = 97273, itemID = 276786, sequential = true,
	  source = "Level 60 raid secret: a one-handed sword that looks like a glaive. Sonya's Darkened Glaive from the Barrow Deeps raid starts a hidden quest chain, which ends at the raid's secret last boss. It can take the place of Quel'Serrar in Dawn Waker.",
	  guideURL = "https://www.wowhead.com/forever/guide/quel-shalla-secret-walkthrough",
	  steps = {
		{ label = "Sonya's Darkened Glaive — Sonya Darkhallow, Barrow Deeps", itemID = 269027, note = "Raid drop, probably not guaranteed. Sonya is behind a locked door: someone in the raid needs the Brooch of the Wardens from The Watchers." },
		{ label = "Show the glaive to Maerion Thaelemaches — Hyjal", note = "Equip the glaive before you talk to him: he only has something new to say while you wield it. He sends you to Lorekeeper Lydros.", waypoint = { mapID = 2482, x = 0.536, y = 0.334 } },
		{ label = "Let Lorekeeper Lydros study the glaive — Dire Maul library", questID = 97269, note = "He breaks off his study and sends you straight back to Maerion." },
		{ label = "Return to Maerion Thaelemaches", questID = 97272, note = "Two short quests in a row: tell him what Lydros found, then hear what needs to be done.", waypoint = { mapID = 2482, x = 0.536, y = 0.334 } },
		{ label = "Empower the glaive and kill Umbrinoth — Barrow Deeps", questID = 97273, itemID = 276786, note = "Umbrinoth is the raid's secret last boss: after defeating Sonya Darkhallow, cast a resurrection spell on her and she opens the way. Keep the glaive equipped and use it against Umbrinoth's minions to charge it, then kill Umbrinoth. Whether one fight is enough to charge it is not confirmed." },
	  },
	},

	-- Unsolved: the wisp from Dawn Waker gains Ancient Wisdom at old night elf
	-- sites, and what that leads to is unknown. No quest flag is known, so the
	-- second step never completes; with Wisp Watch installed it shows the
	-- player's visited places (step.wispWatch).
	{ name = "Shen'dorei Wisp — Ancient Wisdom", kind = "mystery", requires = { "Dawn Waker" },
	  source = "Unsolved. The Shen'dorei Wisp from Dawn Waker gains Ancient Wisdom at old night elf sites across Azeroth; what happens once it has visited them all is unknown.",
	  guideURL = "https://www.wowhead.com/forever/guide/dawn-waker-secret-walkthrough",
	  steps = {
		{ label = "Get the Shen'dorei Wisp", itemID = 282291, petItemID = 282291, note = "The reward for restoring Eluvi'tor at the end of Dawn Waker." },
		{ label = "Gather Ancient Wisdom — night elf sites (in progress)", wispWatch = true, note = "With the wisp summoned, visit old night elf sites: places in Ashenvale, Azshara, Darkshore, Desolace, Dire Maul, the Hinterlands, Hyjal, the Eastern Plaguelands, Felwood, Feralas, Teldrassil, Winterspring and Zephras Isle are known so far. The community is still mapping them and the reward is unknown. The Wisp Watch addon tracks which places you have visited." },
	  },
	},

	{ name = "Manual Scavenger Hunt", kind = "mystery",
	  source = "Unsolved. Hidden objects that seem based on the old printed game manuals; the end goal is unknown.",
	  guideURL = "https://www.wowhead.com/forever/item=280612/night-watchmans-torch",
	  steps = {
		{ label = "Night Watchman's Torch (tool)", questID = 98372, itemID = 280612, note = "Found in Duskwood. Must be out and lit to see several of the stashes below." },
		{ label = "Keystone Fragment — Torn Pages, Undercity sewers", itemIDs = { 281350, 284092, 284093 }, note = "Back entrance of the Undercity sewers, barrel with a Torn Page and a knife. Page reads: 'The furrowed gaze of the orcish warrior lays upon the map, and reveals the key. Page 155'. Reported missing or moved on 06/11.", waypoint = { mapID = 1458, x = 0.2286, y = 0.3619 } },
		{ label = "Stone Key — small pack, Riverglades", itemID = 281358, note = "Behind a sleeping Twilight Peon; jump off at 26.72, 47.74. Formerly in Blackrock Mountain. Reported missing or moved on 06/11.", waypoint = { mapID = 2548, x = 0.2656, y = 0.4558 } },
		{ label = "Burnt Page — Dreadmaul Hold, Blasted Lands", itemID = 281356, note = "Needs the Stone Key. 'Behind three places of mystery is a map. The top of the key is within the first body...' Reported missing or moved on 06/11.", waypoint = { mapID = 1419, x = 0.4519, y = 0.1647 } },
		{ label = "Burnt Page — Thoradin's Wall, Arathi", note = "Barrel next to the Sleeping Bag at Thoradin's Wall; climb starts in Hillsbrad @ 87.61, 47.91. 'Living death on this page you will see... Sewer's trail, a toxic tail.' Visibility unclear since 06/11.", waypoint = { mapID = 1417, x = 0.2269, y = 0.2417 } },
		{ label = "Brittle Key — Hidden Stash, Stonetalon", itemID = 221324, note = "Reported missing or moved on 06/11.", waypoint = { mapID = 1442, x = 0.4071, y = 0.5275 } },
		{ label = "Torn Page — Traveler's Cache, Stranglethorn", itemID = 281347, note = "'The calm comes before the storm.' Since 06/11 a standing torch is there instead of the chest.", waypoint = { mapID = 1434, x = 0.1443, y = 0.2715 } },
		{ label = "Ancient Runestone — Hidden Stash, Alterac Mountains", itemID = 281352, note = "Torch out and lit; near a crashed wooden cart and a shield. Reported missing or moved on 06/11.", waypoint = { mapID = 1416, x = 0.556, y = 0.483 } },
		{ label = "Hidden Stash — Un'Goro, Ringo's cave", note = "Torch out and lit. Cave entrance @ 52.48, 51.10. Contents unknown.", waypoint = { mapID = 1449, x = 0.5216, y = 0.4964 } },
		{ label = "Skeletal Chest — Western Plaguelands (underwater)", note = "Needs a Keystone Fragment nobody has yet. Reported missing or moved on 06/11.", waypoint = { mapID = 1422, x = 0.616, y = 0.728 } },
		{ label = "Other finds — Stormwind note, Redridge orc, Deadmines snake", note = "A new note in Stormwind @ 67.20, 82.53, a dead 'parkour' orc in Redridge and a snake corpse at the Deadmines gate. Purpose unknown.", waypoint = { mapID = 1453, x = 0.6720, y = 0.8253 } },
	  },
	},
}
