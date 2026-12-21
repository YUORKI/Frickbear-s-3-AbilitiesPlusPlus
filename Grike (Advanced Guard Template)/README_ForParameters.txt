---------------------------------------- PARAMETERS ----------------------------------------

"description": - For some reason it wasn't in the original .txt file
	Adds an custom description for your guard, recomended to use this in pair with "show_parameters" to keep description box clean

"lives_amount": - W.I.P Lives aren't getting changed yet
	The amount of lives you want your guard to have.

"animatronics":
	Your starting roster of animatronics. Defaults to [ 16 ] (the Marionette). Every extra animatronic added will lower the round 1 quota by 1, so be sure to modify "starting_quota_increase" if you want to force the player to take on more animatronics.

"unkillable_animatronics":
	Makes these animatronics unable to be removed through any means (Browboy, Ultra Deathcoin, Ultra Hook, Deathcoin, Mini-Reaper, Ultra Bomb, Prize King).

"unblockable_animatronics":
	Makes these animatronics unable to be blocked through any means (Ultra Beartrap, Beartrap, Fredbear's Hearts).

"disabled_animatronics": -- by Slushiepawp
	Excludes these animatronic IDs from being rolled in the salvage selection pool and from appearing in the FazEnt Representative shop. Defaults to [ ] (none disabled), and may still be added or triggered through starting rosters, summoners, or other special modes/items unless explicitly guarded there.

"upgrades":
	The upgrades you start out with. These will remain in your inventory even if you switch to another guard. Be careful about giving the player multiple upgrades from the same upgrade tree (i.e. having both Overcharge and Overcharge+); It could lead to some unforeseen issues!

"minigames":
	The minigames you start out with. Leaving this array blank will leave you with no minigames to start out with. Default is [ 1 , 2 , 8 ] for Air Adventure, Chomping With Chica and Mangle Tangle Mania respectively.

"consumables":
	The consumables you start out with. These will remain in your inventory even if you switch to another guard.

"start_night_item": 
	The items you receive at the start of each night. It's recommended that your inventory can at the very least hold 4 items at a time to be able to use item 9. 

"perma_challenge":
	Applies a permanent Eleanor challenge. This can stack with other Eleanor challenges gotten ingame.

"perma_death":
	If set to True, any jumpscare will immediately end your run.

"perma_unblockable":
	If set to True, all jumpscares cannot be blocked.

"perma_darkness":
	If set to True, the entire run will be in complete darkness.

"perma_obscured":
	If set to True, animatronics will be obscured when they are selected.

"perma_retro":
	If set to True, "Find Player 2" will be active for the entire run.

"perma_upsidedown":
	If set to True, the screen will be upside-down for the entire run

"perma_flooded":
	If set to True, the office will be underwater for the entire run

"perma_debt":
	If set to True, you will start the every round in token debt.

"perma_half_games":
	If set to True, half of your minigames are disabled for the entire run.

"perma_prize":
	If set to True, Prize King activates every so often for the entire run.

"perma_random":
	If set to True, a random animatronic is added every night.

"perma_d_upgrade":
	If set to True, upgrades are disabled for the entire run.

"perma_scoretarget":
	If set to True, beat Eleanor's high score every night.

"perma_revive":
	If set to True, revive removed Animatronics every night.

"perma_phony":
	If set to True, Phony Boss is active for the entire run.

"debt_amount"
	Changes the amount of debt you have when Eleanor's debt challenge / perma_debt is active, only round and positive numbers. 

"extra_money":
	The amount of extra money on top of the base $30 (or $50 in party mode) you start out with. Can be negative.

"boosted_animatronics":
	Animatronics that will have a boosted appearance rate during selection, effectively allowing you to give your guard a custom Bobbiedot regimen.

"boosted_shops":
	Shops that will be guaranteed to appear between rounds whenever possible. 

"disabled_shops":
	Shops that will be made inaccessible via the selection and Ultra Doorway menu. 

"natural_regimen":
	Provides the effect of any Bobbiedot regimen, and can stack with abilities and regimens gotten ingame. 

"upgrades_purchasable":
	If set to false, upgrades will no longer be acquirable, and Rockstar Freddy's shop will be disabled.

"blacklist_upgrades":
	The upgrades you want to disable from appearing in the shop and El Chip's trading.

"cartridges_purchasable":
	If set to false, minigame cartridges will no longer be acquirable, and Rockstar Bonnie and Carnie's shops will be disabled. Also prevents the Flashcart upgrade from appearing.

"blacklist_cartridges":
	The cartridges you want to disable from appearing in the shop.

"consumables_purchasable":
	If set to false, consumables will no longer be acquirable, and Rockstar Chica's shop will be disabled.

"blacklist_consumables":
	The consumables you want to disable from appearing in the shop.

"blacklist_endo":
	The items you want to disable from Mendo's shop.

"disabled_endo":
	If set to True, Mendo's Shop will be disabled for the entire run

"starting_power":
	The amount of power you start with each night.

"starting_tokens":
	The amount of tokens you start with each night. Can be negative. 

"starting_hour":
	Sets what hour you start in. 1 - 12 AM | 2 - 3 AM | 3 - 4 AM | 4 - 4:30 AM

"starting_temperature": -- by Slushiepawp
	Sets a starting temperature offset at the beginning of each night (default is 0). Positive values start warmer and negative values start cooler; can be combined with "temperature_rate".

"inventory_size":
	The amount of items you can carry during the office section.  

"minigame_token_multiplier":
	A multiplier applied to token earnings from minigames. 

"blocked_token_multiplier":
	A multiplier applied to token earnings from minigames. 

"minigame_power_gain":
	The amount of power gained for each token earned from minigames. Default is 0 for most guards, except for Sally whose default is 0.25.

"disabled_tools":
	Disable certain tools in the office.

"power_bonus_multiplier":
	A multiplier applied to the end-of-night bonus for leftover power. 

"token_bonus_multiplier":
	A multiplier applied to the end-of-night bonus for leftover tokens. 

"salvage_bonus_multiplier":
	A multiplier applied to the salvage values of animatronics picked during selection or in FazEnt Representative's shop. 

"shop_discount":
	A multiplier applied to shop prices.

"power_rate":
	The rate at which your power decreases during nights.

"no_power":
	If set to True, the power is set to unlimited.

"temperature_rate":
	The rate at which your temperature increases during nights.

"no_temperature":
	If set to True, the temperature is frozen.

"time_rate":
	The rate at which time passes during nights. (Mary's ability isn't affected by it)

"aggro_multiplier":
	A multiplier applied to the AI levels of animatronics. Cannot set active characters' AI levels any lower than 1 or any higher than 20.

"ai_limit": 
	Changes the limit of the AI levels of animatronics. Cannot set active characters' AI levels any lower than 1 or any higher than 35.

"starting_quota_increase":
	The amount to increase your starting quota by. Determines the amount of animatronics you need to select on Round 1. Can be negative.

"nightly_quota_increase":
	The amount to increase your nightly quota by. Determines the amount of animatronics you need to select each round past Round 1. Can be negative.

"point_goal_base":
	Only used for abilities 8 (The Boss), 19 (Sally); Determines your base point quota. Can be negative.

"point_goal_nightly":
	Only used for abilities 8 (The Boss), 19 (Sally); Determines how much your point quota increases each round. Can be negative.

"panic_immune_limit":
	Only used for abilities 29; Determines the temperature limit of your immunity. Can be negative.

"randomize_minigames":
	Determines if your set of minigames is set or randomized (like Sally) each round. If set to false, all minigames will be set even if using Sally's ability.

"string_mechanic":
	Enables Strings' ability.

"cassie_mechanic":
	Enables Cassie's ability.

"mary_mechanic":
	Enables Mary's ability.

"eliz_mechanic":
	Enables Elizabeth's ability.

"obscure_cameras":
	Obscure your cameras similar to Billy McDudesman's ability.

"panic_animatronic":
	If set to true, blocking animatronics will raise your temperature.

"temperature_tools":
	Determines if certain items will lower your temperature if you use them.

"energy_tools":
	Determines if certain items will refilled your power if you use them. Works similar to Cassie's Mask Mechanic

"show_parameters": 	     
	Shows all the changed parameters on the select menu. Disable it if you want to have a cleaner description, so you can add a custom one for the ability your guard has.

"free_mendo":
	If set to true, Items from Mendo's shop are free.

"unlimited_mendo":
	If set to true, Items from Mendo's shop are in unlimited supply.

"exponen_mendo":
	If set to true, Items from Mendo's shop get exponentially more expensive for each one purchased.

"X_price" (mimic_ball, prize, rewind, battery, snowcone, g_cupcake, ar_mask, laserdoor, beartrap, deathcoin, distortion, pickles):
	Changes the price of x item in Mendo's Shop, cannot go lower than 0.

"X_amount" (prize, rewind, battery, snowcone, g_cupcake, ar_mask, laserdoor, beartrap, deathcoin, distortion, pickles):
	Changes the amount of x item in Mendo's Shop, cannot go lower than 1.

---- IDs (NOTE: This category contains the names of EVERY animatronic and guard in the name. Don't read any further if you wanna avoid spoilers!) ----

ANIMATRONICS:

 0. Freddy
 1. Bonnie
 2. Chica
 3. Foxy
 4. GoldenFreddy
 5. Endoskeleton
 6. ToyFreddy
 7. ToyBonnie
 8. ToyChica
 9. Mangle
10. WitheredFreddy
11. WitheredBonnie
12. WitheredChica
13. WitheredFoxy
14. BB
15. JJ
16. Marionette
17. ShadowFreddy
18. RWQFSFASXC
19. Phantoms
20. Springtrap
21. Plushtrap
22. NightmareFredbear
23. NightmareBB
24. Nightmarionne
25. Lolbit
26. Baby
27. FuntimeFreddy
28. FuntimeFoxy
29. Ballora
30. Helpy
31. MusicMan
32. MrHippo
33. Lefty
34. MoltenFreddy
35. ScrapBaby
36. Wolf
37. Malhare
38. Dreadbear
39. LolzHax
40. Coffee
41. Animdude
42. Chipper
43. Sparky
44. Candy
45. Popgoes
46. Rodney
47. JackOBonnie
48. JackOChica
49. NightmareMangle
50. Security
51. Deedee
52. ChicasMagicRainbow
53. Ennard
54. Yenndo
55. Bonnet
56. Electrobab
57. TrashGang
58. MrHugs
59. HappyFrog
60. Pigpatch
61. NeddBear
62. Orville
63. Scraptrap
64. GrimmFoxy
65. FreddyFrostbear
66. GlamrockFreddy
67. Roxy
68. Monty
69. GlamrockChica
70. SunMoon
71. MXES
72. VeryInformativePig
73. Mimic
74. Jackie
75. BigTop
76. CaptainCobalt
77. WhiteTiger
78. SleepyMoon
79. Doofas
80. Blank
81. Archie
82. Bon
83. VladClara
84. Reagent
85. IgnitedFreddy
86. SpringBonnie
87. DJ Music Man
88. Ralph
89. Foxy.EXE
90. Endoplush


GUARD ABILITIES:

 0. Jeremy
 1. Mike
 2. Vanessa
 3. Fritz
 4. Michael
 5. Vannabelle
 6. Clark
 7. Frank
 8. The Boss
 9. Billy
10. Henry
11. William
12. Edwin
13. Fiona
14. Elizabeth
15. Cassie
16. Hudson
17. Mary
18. Strings
19. Sally
20. Old Man Consequences
21. Using the monitor no longer drains power, but every other tool drains power twice as fast.
22. Deathcoins can no longer be purchased from the shop, but Beartraps will remove any animatronic they block for the rest of a round.
23. Items from Mendo's shop are in unlimited supply, but get exponentially more expensive for each one purchased.
24. Earnings from salvages are halved, but shops are at a 40% discount.
25. Earnings from salvages are doubled, but shops are 80% more expensive.
26. All animatronics' salvage values are equalized.
27. Your ability is randomized each round.
28. You may freely pick between any bonus ability at the start of your run.
29. You're immune to jumpscares, but only if the panic meter isn't on the red.
30. (WIP) The night will not end until you've fend off animatronics a certain amount of times. The amount needed increases each round. (The puppet can be "fended off" when the box starts running out.)


UPGRADES:

 0. Overcharge
 1. OverchargeP
 2. PowerHour
 3. MiniMultiplier
 4. MiniMultiplierP
 5. MiniMultiplierPP
 6. EmployeeDiscount
 7. EmployeeDiscountP
 8. BackdoorTrading
 9. BackdoorTradingP
10. BackdoorTradingPP
11. CamRadar
12. CamRadarP
13. Superfan
14. SuperfanP
15. HeadStart
16. HeadStartP
17. LateStart
18. Overstock
19. OverstockP
20. EarlyInvestment
21. EarlyInvestmentP
22. EarlyInvestmentPP
23. TastyInvestment
24. FelixsLoan
25. FelixsLoanP
26. FelixsLoanPP
27. MangleCartridge
28. CupcakeCartridge
29. AnimdudeCartridge
30. FuzzyDice
31. UpgradeCommander
32. PowerAC
33. PowerACP
34. BearChange
35. BearChangeP
36. AllEars
37. CoolGlasses
38. RetinaBurner
39. RetinaBurnerP
40. Spawnkiller
41. TalbertsFiles
42. Crud2Cash
43. Crud2CashP
44. NewBulbs
45. Elongator
46. ElongatorP
47. ChildrensDrawings
48. MidasTouch
49. SupplyCloset
50. SupplyClosetP
51. Block1
52. FredTV
53. FredTVP
54. ImprovedInsulation
55. ImprovedInsulationP
56. Flashcart
57. LockdownProtocol
58. LockdownProtocolP
59. LockdownProtocolPP
60. DeadRinger
61. SurroundSound
62. SurroundSoundP
63. RASC
64. MiniReaper
65. MiniReaperP

MINIGAMES:

 0. Fredsweeper
 1. AirAdventure
 2. ChicasFeedingFrenzy
 3. PuppetPatrol
 4. HarePairs
 5. PiratePlunder
 6. CircusSorter
 7. GoldenFredsweeper
 8. MangleTangleMania
 9. CupcakeClicker
10. ScottsSlots
11. TipsyTapper
12. MidnightMotorist
13. DoofPix
14. TrashStacker
15. EndoChase

SHOPS:

 0. Rockstar Freddy
 1. Rockstar Bonnie
 2. Rockstar Chica
 3. Rockstar Foxy
 4. Dollie
 5. Browboy
 6. Bobbiedots
 7. Carnie
 8. Eleanor
 9. Morse
10. FazEnt Representative
11. Tipsy Bird
12. El Chip

CONSUMABLES:

 0. Ultra Clock
 1. Ultra Battery
 2. Ultra Snowcone
 3. Ultra Cupcake
 4. Ultra Beartrap
 5. Ultra Doorway
 6. Ultra Dice
 7. Ultra Giftbox
 8. Ultra Picker
 9. Ultra Deathcoin
10. Ultra Mimic Ball
11. Ultra Bomb

MENDO'S SHOP:

 0. Battery Pack
 1. Distortion Clock
 2. Deathcoin
 3. Snowcone
 4. Golden Cupcake
 5. Beartrap
 6. Laser Doors
 7. King's Prize
 8. Mimic Ball
 9. AR Mask
10. Rewind Clock

STARTING ITEMS:

 0. Distortion Clock
 1. Deathcoin
 2. Snowcone
 3. Golden Cupcake
 4. Beartrap
 5. Laser Doors
 6. King's Prize
 7. AR Mask
 8. Rewind Clock
 9. Fredbear's Hearts

TOOLS:

 0. Fan
 1. Flashlight
 2. Left Door
 3. Right Door
 4. Doors
 5. Monitor
 6. Mask
 7. Blinds 

CHALLENGES:

 0. Mendo's shop is disabled
 1. Start each round 15 tokens in debt
 2. Reduced power
 3. Half of your minigames are disabled
 4. Permanent darkness
 5. Disables jumpscare blockers ; Any jumpscare is an instant game over
 6. Animatronic selections are anonymized
 7. Phony Boss is active
 8. Retro
 9. Nights are longer
10. Prize King activates every so often
11. A random animatronic is added
12. Upgrades are disabled
13. Underwater
14. Beat Eleanor's high score
15. Upside-down
16. Revive Removed Animatronics

REGIMENS:

 0. Door
 1. Vent
 2. Mask
 3. Office
 4. Camera
 5. Turnaround
 6. Point & Click
 7. Token
 8. Flashlight
 9. Sticker
10. Lethal
11. Nonlethal
12. Cheap
13. Pricey
14. Classic
15. Modern
16. Upgrade
17. Consumable
18. Minigame
19. Challenge
20. Green

