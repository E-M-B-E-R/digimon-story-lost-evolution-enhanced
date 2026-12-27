# List of event flags

Written by `make flags` from the files in `data/`, `extracted/` and `symbols/flags.txt`. Do not edit it by hand. What the
numbers mean and which flags are free is in [flags](flags.md). `python3 tools/flags.py 1210` shows every use of a flag.

Numbers in the last three columns are scripts (`data/scripts/`). For a flag without a name, the text in quotes is the first
line said after it is set. The test menus of the developers (scripts 0002 to 0005) are left out.

## 0 to 99

| Flag | Name | Set | Cleared | Tested |
|---|---|---|---|---|
| 21 | set only by the test menus |  |  |  |
| 24 | set only by the test menus |  |  |  |

## 100 to 199

| Flag | Name | Set | Cleared | Tested |
|---|---|---|---|---|
| 100 | battle won |  |  | 0200, 0349 |
| 101 | battle lost |  | 0346 | 0006, 0007, 0008 and 248 more |
| 102 | cleared before every battle, never set |  |  |  |
| 103 | battle ended without a result (inferred) |  |  |  |
| 104 | back after a lost battle | 0006, 0007, 0008 and 248 more | 0007, 0010, 0022 and 1 more | 0007, 0010, 0022 and 1 more |
| 105 | set by the wireless screens |  |  |  |
| 106 | the player is moving the map picture with the stylus (inferred) |  |  | 0006, 0007, 0008 and 248 more |
| 116 | cleared by every map script, never set |  | 0006, 0007, 0008 and 248 more |  |
| 117 | a saved game is being resumed |  | 0000 |  |
| 118 | show the name of the place |  |  |  |
| 119 | an item was used in the menu (Gate Disk) |  | 0007, 0010 | 0006, 0007, 0008 and 248 more |
| 122 | Farm Goods result: low (inferred) |  |  | 0001, 0257, 0258 and 43 more |
| 123 | Farm Goods result: middle (inferred) |  |  | 0001, 0257, 0258 and 43 more |
| 124 | Farm Goods result: high (inferred) |  |  | 0001, 0257, 0258 and 43 more |
| 125 | used by the scenes of overlay 0 |  |  |  |
| 128 | used by the Digivolution scene |  |  |  |
| 130 | every Digivolution condition counts as met; never set |  |  |  |
| 133 | used by the Digivolution scene |  |  |  |
| 134 | used by the Digivolution scene |  |  |  |
| 136 | used by the scenes of overlay 0 |  |  |  |
| 151 | the player is the girl |  |  | 0020, 0023, 0025 and 5 more |
| 152 | a script was loaded |  |  |  |
| 153 | the save was made in a scene of the story | 0017 |  |  |
| 154 | loading the save starts script 0012 | 0017 | 0000 | 0000 |
| 155 | used by the battle screen |  |  |  |
| 190 | a DigiReport has arrived |  | 0006, 0007, 0008 and 248 more | 0006, 0007, 0008 and 248 more |
| 191 | set by code nothing calls |  |  |  |
| 192 | other wild battle music (0x23) | 0014 | 0010 |  |

## 200 to 299

| Flag | Name | Set | Cleared | Tested |
|---|---|---|---|---|
| 200 | next Digimon gets growth type 0 | 0006, 0019 |  |  |
| 201 | next Digimon gets growth type 1 | 0006 |  |  |
| 202 | next Digimon gets growth type 2 | 0006 |  |  |
| 203 | next Digimon gets growth type 3 | 0021 |  |  |
| 204 | next Digimon gets growth type 4 | 0006 |  |  |
| 205 | next Digimon gets growth type 5 | 0006 |  |  |
| 299 | blocks map events, talking and the menu |  |  |  |

## 300 to 399

| Flag | Name | Set | Cleared | Tested |
|---|---|---|---|---|
| 300 | area 0 open: DigiPort |  |  |  |
| 301 | area 1 open: Login Mountain Port |  |  |  |
| 302 | area 2 open: Chip Forest Port |  |  | 0011 |
| 303 | area 3 open: Label Forest Port |  |  | 0011 |
| 304 | area 4 open: Loop Swamp Port |  |  |  |
| 305 | area 5 open: Magnet Mine Port |  |  |  |
| 306 | area 6 open: Pallet Amazon Port |  |  |  |
| 307 | area 7 open: Tamer Town Port |  |  |  |
| 308 | area 8 open: Register Jungle Port |  |  |  |
| 309 | area 9 open: Limit Valley Port |  |  |  |
| 310 | area 10 open: Pixel Desert Port |  |  |  |
| 311 | area 11 open: Shadow Hell Port |  |  |  |
| 312 | area 12 open: Task Canyon North Port |  |  |  |
| 313 | area 13 open: Task Canyon South Port |  |  |  |
| 314 | area 14 open: Thriller Ruins East Port |  |  |  |
| 315 | area 15 open: Thriller Ruins West Port |  |  |  |
| 316 | area 16 open: Access Glacier South Port |  |  |  |
| 317 | area 17 open: Access Glacier North Port |  |  |  |
| 318 | area 18 open: Proxy Island West Port |  |  |  |
| 319 | area 19 open: Proxy Island East Port |  |  |  |
| 320 | area 20 open: Angler Tunnel Port |  |  |  |
| 321 | area 21 open: Wizard Temple Port |  |  |  |
| 322 | area 22 open: Graphics Board Central Port |  |  |  |
| 323 | area 23 open: Risk Factory Port |  |  |  |
| 324 | area 24 open: Chrome Mine Port |  |  |  |
| 325 | area 25 open: Class Desert Port |  |  |  |
| 330 | area 0 is new: DigiPort |  |  |  |
| 331 | area 1 is new: Login Mountain Port |  |  |  |
| 332 | area 2 is new: Chip Forest Port |  |  |  |
| 333 | area 3 is new: Label Forest Port |  |  |  |
| 334 | area 4 is new: Loop Swamp Port |  |  |  |
| 335 | area 5 is new: Magnet Mine Port |  |  |  |
| 336 | area 6 is new: Pallet Amazon Port |  |  |  |
| 337 | area 7 is new: Tamer Town Port |  |  |  |
| 338 | area 8 is new: Register Jungle Port |  |  |  |
| 339 | area 9 is new: Limit Valley Port |  |  |  |
| 340 | area 10 is new: Pixel Desert Port |  |  |  |
| 341 | area 11 is new: Shadow Hell Port |  |  |  |
| 342 | area 12 is new: Task Canyon North Port |  |  |  |
| 343 | area 13 is new: Task Canyon South Port |  |  |  |
| 344 | area 14 is new: Thriller Ruins East Port |  |  |  |
| 345 | area 15 is new: Thriller Ruins West Port |  |  |  |
| 346 | area 16 is new: Access Glacier South Port |  |  |  |
| 347 | area 17 is new: Access Glacier North Port |  |  |  |
| 348 | area 18 is new: Proxy Island West Port |  |  |  |
| 349 | area 19 is new: Proxy Island East Port |  |  |  |
| 350 | area 20 is new: Angler Tunnel Port |  |  |  |
| 351 | area 21 is new: Wizard Temple Port |  |  |  |
| 352 | area 22 is new: Graphics Board Central Port |  |  |  |
| 353 | area 23 is new: Risk Factory Port |  |  |  |
| 354 | area 24 is new: Chrome Mine Port |  |  |  |
| 355 | area 25 is new: Class Desert Port |  |  |  |
| 360 | world 0 unlocked |  |  |  |
| 361 | world 1 unlocked |  |  |  |
| 362 | world 2 unlocked |  |  |  |
| 363 | changes the area map | 0007 |  |  |

## 1000 to 1099

| Flag | Name | Set | Cleared | Tested |
|---|---|---|---|---|
| 1000 | free for one visit: cleared on entering a map | 0037 |  | 0037 |
| 1001 | free for one visit: cleared on entering a map |  |  |  |
| 1002 | free for one visit: cleared on entering a map |  |  |  |
| 1003 | free for one visit: cleared on entering a map |  |  |  |
| 1004 | free for one visit: cleared on entering a map |  |  |  |
| 1005 | free for one visit: cleared on entering a map |  |  |  |
| 1006 | free for one visit: cleared on entering a map |  |  |  |
| 1007 | free for one visit: cleared on entering a map |  |  |  |
| 1008 | free for one visit: cleared on entering a map |  |  |  |
| 1009 | free for one visit: cleared on entering a map |  |  |  |
| 1010 | free for one visit: cleared on entering a map |  |  |  |
| 1011 | free for one visit: cleared on entering a map |  |  |  |
| 1012 | free for one visit: cleared on entering a map |  |  |  |
| 1013 | free for one visit: cleared on entering a map |  |  |  |
| 1014 | free for one visit: cleared on entering a map |  |  |  |
| 1015 | free for one visit: cleared on entering a map |  |  |  |
| 1016 | free for one visit: cleared on entering a map |  |  |  |
| 1017 | free for one visit: cleared on entering a map |  |  |  |
| 1018 | free for one visit: cleared on entering a map |  |  |  |
| 1019 | free for one visit: cleared on entering a map |  |  |  |
| 1020 | free for one visit: cleared on entering a map |  |  |  |
| 1021 | free for one visit: cleared on entering a map |  |  |  |
| 1022 | free for one visit: cleared on entering a map |  |  |  |
| 1023 | free for one visit: cleared on entering a map |  |  |  |
| 1024 | free for one visit: cleared on entering a map |  |  |  |
| 1025 | free for one visit: cleared on entering a map |  |  |  |
| 1026 | free for one visit: cleared on entering a map |  |  |  |
| 1027 | free for one visit: cleared on entering a map |  |  |  |
| 1028 | free for one visit: cleared on entering a map |  |  |  |
| 1029 | free for one visit: cleared on entering a map |  |  |  |
| 1030 | free for one visit: cleared on entering a map |  |  |  |
| 1031 | free for one visit: cleared on entering a map |  |  |  |

## 1100 to 1199

| Flag | Name | Set | Cleared | Tested |
|---|---|---|---|---|
| 1102 | story part 1 | 0014 | 0029 | 0006, 0007, 0008 and 12 more |
| 1103 | story part 2 | 0029 | 0010 | 0009, 0010, 0011 and 10 more |
| 1104 | story part 3 | 0010 | 0010 | 0009, 0010, 0013 and 18 more |
| 1105 | story part 4 | 0010 | 0010 | 0009, 0010, 0013 and 30 more |
| 1106 | story part 5 | 0010 | 0017 | 0006, 0009, 0010 and 28 more |
| 1107 | story finished | 0017 |  | 0006, 0007, 0008 and 257 more |
| 1113 | Colosseum Lobby, map 2427; "Hm? Could it be..? You're... ^P...? Do you remember me? I'm Lumor...." | 0198 |  | 0193 |
| 1115 | Angler Tunnel, map 2462 | 0210 |  | 0210, 0211 |
| 1116 | Angler Tunnel, map 2463 | 0211 |  | 0211, 0212 |
| 1117 | Angler Tunnel, map 2464 | 0212 |  | 0212, 0214 |
| 1119 | Colosseum Lobby, map 2427; "Alright! I'll enter you into the system now, okay? ..................." | 0198 | 0198, 0200 | 0198 |
| 1121 | Tamer Rank 1 | 0200 |  | 0009, 0010, 0013 and 19 more |
| 1122 | Tamer Rank 2 | 0200 |  | 0009, 0010, 0013 and 19 more |
| 1123 | Tamer Rank 3 | 0200 |  | 0009, 0010, 0013 and 19 more |
| 1124 | Tamer Rank 4 | 0200 |  | 0009, 0010, 0013 and 19 more |
| 1125 | Tamer Rank 5 | 0200 |  | 0006, 0007, 0012 and 22 more |
| 1127 | Colosseum Lobby, map 2427; "Well done! Keep it up!" | 0198 |  | 0198 |
| 1128 | Colosseum Lobby, map 2427; "Well done! Keep it up!" | 0198 |  | 0198 |
| 1129 | Colosseum Lobby, map 2427; "Well done! Keep it up!" | 0198 |  | 0198 |
| 1130 | Colosseum Lobby, map 2427; "Well done! Keep it up!" | 0198 |  | 0198 |
| 1131 | Colosseum Lobby, map 2427; "Well done! Keep it up!" | 0198 |  | 0198 |
| 1138 | Colosseum Lobby, map 2427; "Hi there! This is the Entry Desk for the World Championship, Which..." | 0198 |  | 0234 |
| 1140 | Tamer Town, map 1201; "Take that USB and go to the DigiBase, Be sure to check out the Ques..." | 0025 |  | 0025, quest 48 |
| 1141 | Tamer Town, map 1201; "Take that USB and go to the DigiBase, Be sure to check out the Ques..." | 0025 |  | 0025, quest 49 |
| 1142 | Tamer Town, map 1201; "Take that USB and go to the DigiBase, Be sure to check out the Ques..." | 0025 |  | 0025, quest 50 |
| 1143 | Tamer Town, map 1201; "Take that USB and go to the DigiBase, Be sure to check out the Ques..." | 0025 |  | 0025, quest 51 |
| 1145 | Entrance Room, map 1000; "No unauthorized personnel allowed here, Calu!" | 0006 |  | 0006 |
| 1147 | Battle Stage, map 2429 | 0200 |  | 0200 |
| 1148 | Battle Stage, map 2429 | 0200 |  | 0200 |
| 1149 | Battle Stage, map 2429 | 0200 |  | 0200 |
| 1150 | Battle Stage, map 2429; "And the winner is... Beelz- I mean, Arville! ^P has lost!" | 0200 |  | 0200 |
| 1151 | Battle Stage, map 2429 | 0200 |  | 0200 |
| 1152 | Battle Stage, map 2429; "And the winner is... Kizuna! ^P has been defeated!" | 0200 |  | 0200 |
| 1153 | Battle Stage, map 2429 | 0200 |  | 0200 |
| 1154 | Battle Stage, map 2429; "And the winner is... Chief Julia! An expected outcome, of course! S..." | 0200 |  | 0200 |
| 1155 | Battle Stage, map 2429; "And the winner is... Chief Glare! ^P has taken the loss! It was a c..." | 0200 |  | 0200 |
| 1158 | Digibase Front, map 1100; "You got it! Then look closely now!" | 0020 | 0020 | 0020 |
| 1160 | map 1040 | 0014 |  | 0014 |
| 1161 | map 1041; "Oh, ^P! Perfect timing! Did you see that? You totally saw it, right..." | 0015 |  | 0015 |
| 1162 | map 1042; "Big bro, where are you going?" | 0016 |  | 0016 |
| 1163 | map 1043; "Heeey!" | 0017 |  | 0017 |
| 1164 | map 1044; "Whoa?!" | 0018 |  | 0018 |
| 1165 | map 1045; "B...big bro! Be careful, it could be dangerous...!" | 0019 |  | 0019 |
| 1166 | map 1045; "...We did it! I knew you'd make an amazing Tamer, ^P!" | 0019 |  |  |
| 1167 | got: Digivice | 0022 |  | 0022 |
| 1168 | Heritage Cape, map 1101; "Gabumon?! Hey, Gabumon?! What's wrong?!" | 0021 |  | 0021 |
| 1169 | Heritage Cape, map 1101; "...Gabumon?!" | 0021 |  | 0021 |
| 1170 | Digibase Front, map 1100; "Welcome back, Gabumon! I'm glad you returned safely! ...And you've..." | 0020 |  | 0006, 0007, 0008 and 248 more |
| 1171 | Private Room, map 1001; "Hey Lopmon, is the server still inaccessible? I have a few things I..." | 0007 |  | 0007 |
| 1172 | Entrance Room, map 1000; "You're late, ^P! We were getting bored of waiting." | 0006 |  | 0006, 0020 |
| 1173 | Patch Prairie, map 2002; "Hey, Dos, what are we gonna do? Is it gonna be usable?" | 0029 | 0029 | 0006, 0007, 0008 and 248 more |
| 1174 | Patch Prairie, map 2002; "Looks like we won the fight once again! Now tell us where you're hi..." | 0029 |  |  |
| 1181 | East City, map 2357; "^P?! Asuka's finally back! She says she's feeling a little dazed ri..." | 0135 |  | 0006, 0009, 0026 |

## 1200 to 1299

| Flag | Name | Set | Cleared | Tested |
|---|---|---|---|---|
| 1200 | Digibase Front, map 1103; "Hey boss, that was one heck of a shockwave, wasn't it?" | 0023 |  | 0009, 0023, 0029 |
| 1201 | Entrance Room, map 1006; "I managed to get in contact with ^P and the others!" | 0009 |  | 0009, 0029 |
| 1202 | got: Crash Site Address | 0029 |  | 0023, 0029 |
| 1203 | Digibase Front, map 1103; "I don't see any strange guys around here or anything, but..." | 0023 | 0023 | 0023 |
| 1204 | Digibase Front, map 1103; "I'm sure that was enough to get a taste of ^P's strength." | 0023 | 0023 |  |
| 1205 | Digibase Front, map 1103; "You guys can't win against us, don't you get that already? So just..." | 0023 |  | 0011 |
| 1206 | Yggdrasil Room, map 1008; "T-t-this is terrible! How could something like this happen?!" | 0011 |  | 0009, 0011 |
| 1207 | Entrance Room, map 1006; "If I don't hurry, it'll... it'll be too late, won't it?!" | 0009 |  | 0009, 0010, 0011 and 1 more |
| 1208 | Private Room, map 1007; "Hmm... About half of the Evolution Tree has been messed up... The E..." | 0010 |  | 0006, 0007, 0008 and 248 more |
| 1209 | opens an entry of the tamer menu | 0009 |  | 0006, 0008, 0009 and 2 more |
| 1210 | later wild Digimon in the first areas | 0009 |  | 0009, 0028, 0031 and 10 more |
| 1211 | Packet Coast, map 2020; "Wh-wh-what do you guys want?! What even are you?! Haven't you heard..." | 0031 | 0031 | 0031 |
| 1212 | Packet Coast, map 2020; "Capture unsuccessful. Erasers, withdraw. Capture unsuccessful. Eras..." | 0031 |  | 0034 |
| 1213 | Packet Coast, map 2023; "Uhhmmm...? Gatomon said that the Black Box should be around Packet..." | 0034 | 0034 | 0034 |
| 1214 | Packet Coast, map 2023; "Uhmm... We're sorry, but... could you please hand it over? It's an..." | 0034 |  | 0034 |
| 1215 | Packet Coast, map 2023; "There's something over there." | 0034 |  | 0034, 0035 |
| 1216 | Login Mountain Port, map 2024; "Hmmm... So this is the DigiPort." | 0035 |  | 0009, 0010, 0011 and 5 more |
| 1217 | Login Mountain, map 2041; "H-hey, wait, DemiDevimon!" | 0037 |  | 0037 |
| 1218 | Login Mountain, map 2041; "...I just had a thought that's making me really uneasy..." | 0037 |  | 0037 |
| 1219 | Login Mountain, map 2041; "Whoa... Is that him? He turned into something quite impressive look..." | 0037 | 0037 | 0037 |
| 1220 | Login Mountain, map 2041; "We did it! Great job, ^P! To be honest, I was a little nervous...!" | 0037 |  | 0009 |
| 1221 | Entrance Room, map 1006; "Oh, ^P! Asuka! Great timing! I was just about to call you through t..." | 0009 |  | 0009, 0038, stage 8 |
| 1222 | Login Mountain, map 2042; "Don't mess with me!" | 0038 | 0038 | 0038 |
| 1223 | Login Mountain, map 2042; "What's this...? You guys don't appear to be with the Selectors afte..." | 0038 |  | 0009 |
| 1224 | quest counter visited | 0009 |  | 0007, 0009, 0010 and 6 more |
| 1225 | Private Room, map 1007; "^P! Asuka! T-t-t-this is terrible! Hiroyuki suddenly took off in th..." | 0010 |  | 0010, 0011, quest 3 and 9 more |
| 1226 | Private Room, map 1007; "Hehehehe. Quests! Quests!♪ Everyone's got 'Quests' for ^P♪ I better..." | 0010 |  | 0010 |
| 1227 | Entrance Room, map 1000; "Hey, ^P Wait a minute!" | 0006 |  | 0006 |
| 1228 | Digibase Port, map 1013; "Thanks for all your hard work, ^P!" | 0013 |  | 0013 |
| 1234 | Chip Forest, map 2063; "Hey ^P... You have a Digimon with 'Dig' in your party right now, co..." | 0044 |  | 0044, 0072 |
| 1235 | Pallet Amazon, map 2181; "Is this South Bridge? It's a more tranquil of a place than I expected." | 0072 | 0072 | 0072 |
| 1236 | Pallet Amazon, map 2181; "To attack an ally's friends... We can never be allies with someone..." | 0072 |  | 0072 |
| 1237 | Pallet Amazon, map 2181; "Enough already, guys! Stop this! Stop being so jittery and explain..." | 0072 | 0072 | 0072 |
| 1238 | Pallet Amazon, map 2181; "It's clear that you are our enemy. I'll bring Asuka back to our Tam..." | 0072 |  | 0009, 0010, 0013 and 1 more |
| 1239 | Pallet Amazon, map 2187; "Hold it! One more step and I won't hesitate to attack! I don't know..." | 0078 | 0078 | 0078 |
| 1240 | Pallet Amazon, map 2187; "I can't believe it... How could I lose so easily... Why would such..." | 0078 |  | 0025 |
| 1241 | Tamer Town, map 1201; "This is where we live. It's called Tamer Town." | 0025 |  | 0025, 0026 |
| 1242 | Tamer Town, map 1202; "I wonder what everyones doing right now? I bet Asuka's mad..." | 0026 |  | 0009, 0010, 0011 and 11 more |
| 1243 | Register Jungle, map 2201; "H-hey... wait, ^P?! Where are you right now?! A-A-azu is! Ashuka is..." | 0080 |  | 0080, 0084 |
| 1244 | Register Jungle, map 2205; "I found you!!!" | 0084 | 0084 | 0084 |
| 1245 | Register Jungle, map 2205; "So you're the one who's been going around beating up Digimon? Just..." | 0084 |  | 0089 |
| 1246 | Limit Valley, map 2223; "Priority orders received. Order is to capture the Numbers. Under th..." | 0089 | 0089 | 0089 |
| 1247 | Limit Valley, map 2223; "We don't have time to mess around! Answer me, Bandits! There was a..." | 0089 |  | 0090 |
| 1248 | Limit Valley, map 2224; "I'm warning you now, turn back and go home. I cannot allow anyone t..." | 0090 | 0090 | 0090 |
| 1249 | Limit Valley, map 2224; "Hey, wait, are you running away?!" | 0090 |  | 0097 |
| 1250 | Palace Laboratory, map 2244; "Takuto?! You're safe! Hey... Where's Yui? Isn't she with you?" | 0097 | 0097 | 0097 |
| 1251 | Palace Laboratory, map 2244; "...As I expected. ^P really is the most troublesome. Able to defeat..." | 0097 |  | 0100 |
| 1252 | Palace Laboratory, map 2247; "Oh, you've managed to make it this far...? It's too bad... This is..." | 0100 | 0100 | 0100 |
| 1253 | Palace Laboratory, map 2247; "What's up with her? 'I'll break everyone', pah! The one being broke..." | 0100 |  | 0101 |
| 1254 | Union Room, map 2248; "Hey guys! Welcome to the Union Room!♪ Though the Tamer Union is gon..." | 0101 | 0101 | 0101 |
| 1255 | Union Room, map 2248; "Digivice detected! Undercover Tamer discovered! Digivice detected!..." | 0101 | 0101 | quest 15, quest 16, quest 17 and 3 more |
| 1256 | Union Room, map 2248; "Amazing, ^P! Absolutely magnificent!♪ You simply must join our caus..." | 0101 |  | 0009 |
| 1257 | Entrance Room, map 1006; "Great job, ^P! We'll start investigating this Graphics Board Contin..." | 0009 |  | 0009, 0010, 0013 |
| 1258 | Private Room, map 1007; "Oh, ^P! Great timing! I have something I'd like to discuss with you..." | 0010 |  | 0010, 0020, 0023 and 4 more |
| 1266 | East Leader Room, map 2355; "Hm? Are you a newbie Tamer...?" | 0133 | 0133 | 0133 |
| 1267 | East Leader Room, map 2355; "Y-you're the one who's unforgiving! W-Why don't you just tone thing..." | 0133 |  | 0133 |
| 1268 | East Leader Room, map 2355; "What's that, you bastard?! Say that one more time, I dare you!" | 0133 | 0133 | 0133 |
| 1269 | East Leader Room, map 2355; "Oh nooo, you lost... Isn't that just too baaad... Uhyohyohyohyo...!" | 0133 | 0133 |  |
| 1270 | East Leader Room, map 2355; "Look at you, acting all high and mighty, but you still couldn't win..." | 0133 |  | 0133 |
| 1271 | East Leader Room, map 2355; "...What's up with you noisy punks? You're so weak, you're not even..." | 0133 |  | 0133 |
| 1272 | East Leader Room, map 2355; "Uhyo...hyohyohyohyo... ...♪ Damn it..... how...?" | 0133 | 0133 | 0133 |
| 1273 | East Leader Room, map 2355; "Even if one loses, they still somehow enjoy it. Maybe because they..." | 0133 |  | 0127, 0133, 0135 |
| 1274 | Entrance Room, map 1006; "I'm so glad you're back safe, Asuka! You're not hurt, are you?" | 0009, 0135 |  | 0006, 0009, 0010 and 6 more |
| 1275 | South City, map 2373; "Stop right there, nume! Turn around and leave right away! Anyone wh..." | 0150 | 0150 | 0150 |
| 1276 | South City, map 2373; "Nu-Nu-Nume! Remember this! This isn't the end, nume! I won't give u..." | 0150 |  | 0150, 0154 |
| 1277 | South City, map 2373; "Why did you purposely decide to come here, nume? Did you look at us..." | 0150 | 0150 | 0150 |
| 1278 | South City, map 2373; "In reality, it seems fighting isn't as bad as I thought, nume. Runn..." | 0150 |  | 0150, 0154 |
| 1279 | South City, map 2373; "A-are you an enemy of the Numemon, nume?" | 0150 | 0150 | 0150 |
| 1280 | South City, map 2373; "G...gah! What a disgrace, nume!" | 0150 |  | 0151, 0154 |
| 1281 | South City, map 2374; "To purposefully select me out of all the Numemon, nume... Do you wa..." | 0151 | 0151 | 0151 |
| 1282 | South City, map 2374; "I was the one who got hurt, nume! This isn't how it's supposed to g..." | 0151 |  | 0151, 0154 |
| 1283 | South City, map 2374; "There are both Numemon who fight and those who don't, nume. Do you..." | 0151 | 0151 | 0151 |
| 1284 | South City, map 2374; "That wasn't as scary or painful as I expected, nume! Remember this!..." | 0151 |  | 0151, 0154 |
| 1285 | South City, map 2377; "Could you be... ^P, nume!? Rumors have been spreading all across to..." | 0154 | 0154 | 0154 |
| 1286 | South City, map 2377; "Looks like we have no choice, we'll open up the door for you, nume!..." | 0154 |  | 0145, 0146, 0154 |
| 1287 | Thriller Ruins, map 2369; "Beep beep boop? Beep boop! Beep boop krsshhh!" | 0146 | 0146 | 0146, 0154 |
| 1288 | Thriller Ruins, map 2369; "Boop boop... Beep beep boop..." | 0146 |  | 0152 |
| 1289 | South Leader Room, map 2375; "Oh! I see you brought back the Ebe Pop, nume! Did those Ebemon get..." | 0152 | 0152 | 0152 |
| 1290 | South Leader Room, map 2375; "How strange, nume... Despite becoming giant, we still weren't stron..." | 0152 |  | 0152 |
| 1291 | South Leader Room, map 2375; "Hmph. So you've finally arrived." | 0152 | 0152 | 0152 |
| 1292 | South Leader Room, map 2375; "Ahhh, I lost... I guess those Numemon really did get stronger, Sinc..." | 0152 |  | 0009, 0010, 0013 and 7 more |
| 1293 | West City, map 2393; "Hey there, where'd you come from?" | 0168 |  | 0011, 0168, 0169 and 5 more |
| 1294 | West City, map 2394; "H-hey, wait a minute!" | 0169 | 0169 | 0169 |
| 1295 | West City, map 2394; "See, I lost! It's just as I expected! Fine then, just pass already!" | 0169 |  | 0169, 0172 |
| 1296 | West City, map 2397; "Oh no! No, no, no! T-t-t-they're here! They're here!" | 0172 | 0172 | 0172 |
| 1297 | West City, map 2397; "Well, I lost. Then I guess I have no choice. I won't stop you from..." | 0172 |  | 0160, 0166, 0172 |
| 1298 | Access Glacier, map 2391; "More!!! I need to train MORE!!!" | 0166 | 0166 | 0166 |
| 1299 | Access Glacier, map 2391; "So... about Ace... Where the hell has the fool gone? He just up and..." | 0166 |  | 0170, 0172, quest 28 and 4 more |

## 1300 to 1399

| Flag | Name | Set | Cleared | Tested |
|---|---|---|---|---|
| 1300 | West Leader Room, map 2395; "Stop right there! The Champion has not given me permission to let y..." | 0170 | 0170 | 0170 |
| 1301 | West Leader Room, map 2395; "It seems BanchoLeomon came here to try and open his partner's eyes...." | 0170 |  | 0170, 0172 |
| 1302 | West Leader Room, map 2395; "Ace, I came all the way here from Tamer Town worried about you... B..." | 0170 | 0170 | 0170 |
| 1303 | West Leader Room, map 2395; "What on earth are you doing, BanchoLeomon?! A battle like this is p..." | 0170 |  | 0009, 0010, 0013 and 10 more |
| 1304 | North Leader Room, map 2415; "You're the first challenger we've had in a long time. You're the Ta..." | 0189 | 0189 | 0189 |
| 1305 | North Leader Room, map 2415; "W-what's up with you?! Hey! Aren't I supposed to be the first?!" | 0189 |  | 0189 |
| 1306 | North Leader Room, map 2415; "What's that? You're a Tamer, right?? Then you must know the name of..." | 0189 | 0189 | 0189 |
| 1307 | North Leader Room, map 2415; "Ah, I lost... Well, whatever, that's the least of my concerns right..." | 0189 |  | 0189 |
| 1308 | North Leader Room, map 2415; "If it isn't ^P... Have you come looking for us? Don't worry, Yui is..." | 0189 | 0189 | 0189 |
| 1309 | North Leader Room, map 2415; "I see... I knew it, I really am useless after all... I don't have t..." | 0189 |  | 0186, 0189 |
| 1310 | Proxy Island, map 2412; "Hm?! What business do you have with me?!" | 0186 | 0186 | 0186 |
| 1311 | Proxy Island, map 2412; "...What? You want the medicine to CURE DigiComa? Not the medicine t..." | 0186 |  | 0186, 0189 |
| 1312 | North Leader Room, map 2415; "Oh, ^P! Have you got the 'Ginseng'?!" | 0189 |  | 0009, 0189 |
| 1313 | got: Graphics Board Central Address | 0009 |  | 0007, 0009, 0010 and 3 more |
| 1314 | Private Room, map 1007; "Good morning, ^P, did you sleep well?" | 0010 |  | 0009, 0010, 0013 and 8 more |
| 1315 | Colosseum Lobby, map 2427; "Hm? Could it be..? You're... ^P...? Do you remember me? I'm Lumor...." | 0198 |  | 0009, 0010, 0013 and 1 more |
| 1316 | Battle Stage, map 2429; "And the winner is... ^P! They've done it! They've managed to achiev..." | 0200 |  | 0200 |
| 1317 | Battle Stage, map 2429; "First, I'd like to praise every participant for their effort! We no..." | 0200 |  | 0010, 0200 |
| 1318 | Private Room, map 1007; "Thank goodness you're safe, ^P!" | 0010, 0200 |  | 0009, 0010 |
| 1321 | Entrance Room, map 1006; "^P! I'm so glad! I knew you'd be fine! I know you wouldn't be defea..." | 0009 |  | 0009, 0010, 0199 |
| 1322 | Private Room, map 1007; "^P! We've finally figured it out! The location of the Selectors' Di..." | 0010 |  | 0010, 0020, 0023 and 4 more |
| 1330 | Risk Factory, map 2521; "Checking Erase list... ........................ Real Platinum Tamer..." | 0227 | 0227 | 0227 |
| 1331 | Risk Factory, map 2521; "Capture failed. Capture failed." | 0227 |  | 0009, 0010, 0013 and 1 more |
| 1332 | Risk Factory, map 2524; "Platinum Tamer approaching! Platinum Tamer approaching! Stop the Pl..." | 0230 | 0230 | 0230 |
| 1333 | Risk Factory, map 2524; "Last Attack Failed! Last Attack Failed!" | 0230 |  | 0009, 0010, 0013 and 1 more |
| 1334 | Risk Factory, map 2528; "Erasure is... freedom... Erasure is... liberation... Everything is..." | 0234 | 0234 | 0234 |
| 1335 | Risk Factory, map 2528; "...Gah! What are you protecting with these foolish actions of yours..." | 0234 | 0234 |  |
| 1336 | Risk Factory, map 2528; "...W-why... why am I.. H-how is... this... T-this... this is... ......" | 0234 |  | 0006 |
| 1337 | Entrance Room, map 1000; "Hey, Hiroyuki?! Pandamon?! What have you been doing this whole time..." | 0006 |  | 0006, 0017 |
| 1338 | map 1043; "Are you alright, Yui? You're not feeling unwell, are you?" | 0017 |  | 0017 |
| 1345 | Digibase Port, map 1012; "Yaaay, ^P! Welcome back!♪" | 0012 |  | 0007, 0012 |
| 1346 | Private Room, map 1001; "Oh! ^P! Welcome back!" | 0007 |  | 0006, 0007 |
| 1347 | got: Peacemaker | 0006 |  | 0006, 0007 |
| 1348 | Private Room, map 1001 | 0007 |  | 0007, 0234, stage 44 and 19 more |
| 1349 | Risk Factory, map 2528; "Ahhh, Dos, Dos! You're getting it all wrong...! The setting over he..." | 0234 |  | 0234 |
| 1350 | Risk Factory, map 2528; "Ahhh, Dos! Dos! Hurry, Hurry! Make sure you do it speedily, thoroug..." | 0234 |  | 0006, 0007, 0198 and 1 more |
| 1399 | Pallet Amazon, map 6181; "I think Terriermon sent the SOS from around this area. I heard he w..." | 0346 | 0349 | 0006, 0007, 0008 and 248 more |

## 1400 to 1499

| Flag | Name | Set | Cleared | Tested |
|---|---|---|---|---|
| 1400 | Pallet Amazon Port, map 6180; "Hey... Patamon??" | 0345 | 0349 | 0345, 0346 |
| 1402 | Pallet Amazon Port, map 6180; "Welcome back, Shuu! How'd it go? What's that...? You found Dos...?" | 0345 | 0349 | 0345 |
| 1404 | Pallet Amazon, map 6181; "Looks like a strange uninvited guest has shown up... I've got a bad..." | 0346 | 0349 | 0345, 0346, 0348 |
| 1405 | Pallet Amazon, map 6183; "It would be such a simple matter to take that kid down, It's just s..." | 0348, 0349 | 0348, 0349 | 0348 |
| 1406 | Pallet Amazon, map 6183; "If spirit alone was all that was needed to win, Life would be a lot..." | 0348 | 0349 | 0349 |
| 1407 |  |  | 0349 | 0349 |
| 1408 | Pallet Amazon, map 6184; "......... Well I guess it would be pretty cool to actually see you..." | 0349 | 0349 | 0006, 0007, 0008 and 248 more |
| 1414 | opened with: Palette Amazon Key | 0346 | 0349 | 0346 |
| 1420 | got: Palette Amazon Key | 0346 | 0349 | 0346 |
| 1421 | got: Medicine | 0347 | 0349 | 0347 |

## 1500 to 1599

| Flag | Name | Set | Cleared | Tested |
|---|---|---|---|---|
| 1502 | quest 0 accepted: Tanemon's Important Lost Goods |  |  | 0011, map 0 |
| 1503 | quest 0 started: Tanemon's Important Lost Goods | 0011 |  | 0011, 0043, map 0 |
| 1504 | quest 0 step 2 done: Tanemon's Important Lost Goods | 0043 |  | 0011, 0043 |
| 1505 | quest 0 finished: Tanemon's Important Lost Goods | 0011 |  | 0011, 0020, 0023 |
| 1512 | quest 2 accepted: A Digging Digimon and Agumon's Lunchbox. |  |  | 0011 |
| 1513 | quest 2 started: A Digging Digimon and Agumon's Lunchbox. | 0011 |  | 0011, 0038 |
| 1514 | quest 2 step 2 done: A Digging Digimon and Agumon's Lunchbox. | 0038 |  | 0038, 0066 |
| 1515 | quest 2 step 3 done: A Digging Digimon and Agumon's Lunchbox. | 0066 |  | 0011, 0038, 0066 |
| 1516 | quest 2 finished: A Digging Digimon and Agumon's Lunchbox. | 0011 |  | 0011, 0021, 0066 |
| 1522 | quest 1 accepted: Gomamon's Test of Strength. |  |  | 0011 |
| 1523 | quest 1 started: Gomamon's Test of Strength. | 0011 |  | 0011, 0049 |
| 1524 | quest 1 step 2 done: Gomamon's Test of Strength. | 0049 |  | 0049, 0050 |
| 1525 | quest 1 step 3 done: Gomamon's Test of Strength. | 0050 |  | 0011, 0049, 0050 |
| 1526 | quest 1 finished: Gomamon's Test of Strength. | 0011 |  | 0011, 0049 |
| 1532 | quest 3 accepted: A mysterious shadow in Loop Swamp?! |  |  | 0008, 0011 |
| 1533 | quest 3 started: A mysterious shadow in Loop Swamp?! | 0008, 0011 |  | 0008, 0011, 0033 |
| 1534 | quest 3 step 2 done: A mysterious shadow in Loop Swamp?! | 0033 |  | 0033, 0056 |
| 1535 | quest 3 step 3 done: A mysterious shadow in Loop Swamp?! | 0056 |  | 0008, 0011, 0033 and 1 more |
| 1536 | quest 3 finished: A mysterious shadow in Loop Swamp?! | 0008, 0011 |  | 0008, 0011, 0022 and 4 more |
| 1542 | quest 4 accepted: Need help with Dracmon! |  |  |  |
| 1543 | quest 4 started: Need help with Dracmon! |  |  | 0034 |
| 1544 | quest 4 step 2 done: Need help with Dracmon! | 0034 |  | 0034 |
| 1545 | quest 4 finished: Need help with Dracmon! |  |  | quest 17 |
| 1552 | quest 5 accepted: Introducing yourself to the local Digimon. |  |  |  |
| 1553 | quest 5 started: Introducing yourself to the local Digimon. |  |  | 0032, 0034 |
| 1554 | quest 5 step 2 done: Introducing yourself to the local Digimon. | 0032 |  | 0032 |
| 1555 | quest 5 step 3 done: Introducing yourself to the local Digimon. | 0034 |  | 0034 |
| 1556 | quest 5 finished: Introducing yourself to the local Digimon. |  |  | 0032, 0034 |
| 1562 | quest 6 accepted: Patamon and Biyomon's flying match?! |  |  |  |
| 1563 | quest 6 started: Patamon and Biyomon's flying match?! |  |  | 0049 |
| 1564 | quest 6 step 2 done: Patamon and Biyomon's flying match?! | 0049 |  | 0049 |
| 1565 | quest 6 finished: Patamon and Biyomon's flying match?! |  |  | 0049 |
| 1572 | quest 7 accepted: Gabumon's Impressive Gift!? |  |  |  |
| 1573 | quest 7 started: Gabumon's Impressive Gift!? |  |  | 0039 |
| 1574 | quest 7 step 2 done: Gabumon's Impressive Gift!? | 0039 |  | 0039 |
| 1575 | quest 7 finished: Gabumon's Impressive Gift!? |  |  | 0039 |
| 1582 | quest 8 accepted: Power-up! Gotsumon's DigiStone! |  |  |  |
| 1583 | quest 8 started: Power-up! Gotsumon's DigiStone! |  |  | 0067 |
| 1584 | quest 8 step 2 done: Power-up! Gotsumon's DigiStone! | 0067 |  | 0067 |
| 1585 | quest 8 finished: Power-up! Gotsumon's DigiStone! |  |  | 0027, 0067 |
| 1592 | quest 9 accepted: Search for lost Chicchimon |  |  |  |
| 1593 | quest 9 started: Search for lost Chicchimon |  |  | 0055 |
| 1594 | quest 9 step 2 done: Search for lost Chicchimon | 0055 |  | 0055 |
| 1595 | quest 9 finished: Search for lost Chicchimon |  |  | 0055, quest 38 |

## 1600 to 1699

| Flag | Name | Set | Cleared | Tested |
|---|---|---|---|---|
| 1602 | quest 10 accepted: The missing duo of friends |  |  |  |
| 1603 | quest 10 started: The missing duo of friends |  |  | 0066 |
| 1604 | quest 10 step 2 done: The missing duo of friends | 0066 |  | 0066, 0068 |
| 1605 | quest 10 step 3 done: The missing duo of friends | 0068 |  | 0066, 0068 |
| 1606 | quest 10 finished: The missing duo of friends |  |  | 0068 |
| 1612 | quest 11 accepted: Lalamon's special Striking Sap! |  |  |  |
| 1613 | quest 11 started: Lalamon's special Striking Sap! |  |  | 0042 |
| 1614 | quest 11 step 2 done: Lalamon's special Striking Sap! | 0042 |  | 0042, 0043 |
| 1615 | quest 11 step 3 done: Lalamon's special Striking Sap! | 0043 |  | 0042, 0043 |
| 1616 | quest 11 step 4 done: Lalamon's special Striking Sap! | 0042 |  | 0042 |
| 1617 | quest 11 finished: Lalamon's special Striking Sap! |  |  | 0042 |
| 1622 | quest 12 accepted: The Beauty Shampoo that everyone desires? |  |  |  |
| 1623 | quest 12 started: The Beauty Shampoo that everyone desires? |  |  | 0048 |
| 1624 | quest 12 step 2 done: The Beauty Shampoo that everyone desires? | 0048 |  | 0048 |
| 1625 | quest 12 finished: The Beauty Shampoo that everyone desires? |  |  | 0048, quest 35 |
| 1632 | quest 13 accepted: Defeat the one blocking Login Mountain! |  |  | 0008, 0011 |
| 1633 | quest 13 started: Defeat the one blocking Login Mountain! | 0008, 0011 |  | 0008, 0011, 0040 |
| 1634 | quest 13 step 2 done: Defeat the one blocking Login Mountain! | 0040 |  | 0008, 0011, 0040 |
| 1635 | quest 13 finished: Defeat the one blocking Login Mountain! | 0008, 0011 |  | 0008, 0011, 0040 |
| 1642 | quest 14 accepted: Rival or friend? |  |  | 0008, 0011 |
| 1643 | quest 14 started: Rival or friend? | 0008, 0011 |  | 0008, 0011, 0039 |
| 1644 | quest 14 step 2 done: Rival or friend? | 0039 |  | 0008, 0011, 0039 |
| 1645 | quest 14 finished: Rival or friend? | 0008, 0011 |  | 0008, 0011, 0031 and 1 more |
| 1652 | quest 15 accepted: Desert Apple Discovery Operation? |  |  | 0008, 0011 |
| 1653 | quest 15 started: Desert Apple Discovery Operation? | 0008, 0011 |  | 0008, 0011, 0111 |
| 1654 | quest 15 step 2 done: Desert Apple Discovery Operation? | 0111 |  | 0107, 0111 |
| 1655 | quest 15 step 3 done: Desert Apple Discovery Operation? | 0107 |  | 0107, 0111 |
| 1656 | quest 15 step 4 done: Desert Apple Discovery Operation? | 0111 |  | 0008, 0011, 0111 |
| 1657 | quest 15 finished: Desert Apple Discovery Operation? | 0008, 0011 |  | 0008, 0011, 0020 and 2 more |
| 1662 | quest 16 accepted: Set your sights at the Certificate of Courage! |  |  | 0008, 0011 |
| 1663 | quest 16 started: Set your sights at the Certificate of Courage! | 0008, 0011 |  | 0008, 0011, 0114 |
| 1664 | quest 16 step 2 done: Set your sights at the Certificate of Courage! | 0114 |  | 0008, 0011, 0113 and 3 more |
| 1665 | quest 16 step 3 done: Set your sights at the Certificate of Courage! | 0116 |  | 0008, 0011, 0116 |
| 1666 | quest 16 step 4 done: Set your sights at the Certificate of Courage! | 0113 |  | 0008, 0011, 0113 |
| 1667 | quest 16 step 5 done: Set your sights at the Certificate of Courage! | 0117 |  | 0008, 0011, 0117 |
| 1668 | quest 16 finished: Set your sights at the Certificate of Courage! | 0008, 0011 |  | 0008, 0011, 0021 and 1 more |
| 1672 | quest 17 accepted: Once again, it's Dracmon! |  |  |  |
| 1673 | quest 17 started: Once again, it's Dracmon! |  |  | 0074 |
| 1674 | quest 17 step 2 done: Once again, it's Dracmon! | 0074 |  | 0074, 0077 |
| 1675 | quest 17 step 3 done: Once again, it's Dracmon! | 0077 |  | 0074, 0077 |
| 1676 | quest 17 step 4 done: Once again, it's Dracmon! | 0074 |  | 0074 |
| 1677 | quest 17 finished: Once again, it's Dracmon! |  |  | quest 30 |
| 1682 | quest 18 accepted: Wizardmon's Mysterious Medicine?? |  |  |  |
| 1683 | quest 18 started: Wizardmon's Mysterious Medicine?? |  |  | 0080, 0081, 0083 |
| 1684 | quest 18 step 2 done: Wizardmon's Mysterious Medicine?? | 0080 |  | 0080 |
| 1685 | quest 18 step 3 done: Wizardmon's Mysterious Medicine?? | 0081 |  | 0081 |
| 1686 | quest 18 step 4 done: Wizardmon's Mysterious Medicine?? | 0083 |  | 0083 |
| 1687 | quest 18 finished: Wizardmon's Mysterious Medicine?? |  |  |  |
| 1692 | quest 19 accepted: A message from Yatagaramon |  |  |  |
| 1693 | quest 19 started: A message from Yatagaramon |  |  | 0039 |
| 1694 | quest 19 step 2 done: A message from Yatagaramon | 0039 |  | 0036, 0039 |
| 1695 | quest 19 step 3 done: A message from Yatagaramon | 0036 |  | 0039 |
| 1696 | quest 19 finished: A message from Yatagaramon |  |  |  |

## 1700 to 1799

| Flag | Name | Set | Cleared | Tested |
|---|---|---|---|---|
| 1702 | quest 20 accepted: They've disappeared? Search for the Kyubi Tails! |  |  |  |
| 1703 | quest 20 started: They've disappeared? Search for the Kyubi Tails! |  |  | 0080, 0082 |
| 1704 | quest 20 step 2 done: They've disappeared? Search for the Kyubi Tails! | 0082 |  | 0082 |
| 1705 | quest 20 step 3 done: They've disappeared? Search for the Kyubi Tails! | 0080 |  | 0080 |
| 1706 | quest 20 finished: They've disappeared? Search for the Kyubi Tails! |  |  |  |
| 1712 | quest 21 accepted: Tankmon's Treads? Return the Caterpillar Tracks! |  |  |  |
| 1713 | quest 21 started: Tankmon's Treads? Return the Caterpillar Tracks! |  |  | 0109 |
| 1714 | quest 21 step 2 done: Tankmon's Treads? Return the Caterpillar Tracks! | 0109 |  | 0109, 0111 |
| 1715 | quest 21 step 3 done: Tankmon's Treads? Return the Caterpillar Tracks! | 0111 |  | 0109, 0111 |
| 1716 | quest 21 step 4 done: Tankmon's Treads? Return the Caterpillar Tracks! | 0109 |  | 0109 |
| 1717 | quest 21 finished: Tankmon's Treads? Return the Caterpillar Tracks! |  |  | 0109 |
| 1722 | quest 22 accepted: The Hat from Peckmon's great store |  |  |  |
| 1723 | quest 22 started: The Hat from Peckmon's great store |  |  | 0086, 0089 |
| 1724 | quest 22 step 2 done: The Hat from Peckmon's great store | 0089 |  | 0089 |
| 1725 | quest 22 step 3 done: The Hat from Peckmon's great store | 0086 |  | 0086 |
| 1726 | quest 22 finished: The Hat from Peckmon's great store |  |  |  |
| 1732 | quest 23 accepted: Extreme! Bang! Lava Drink! |  |  |  |
| 1733 | quest 23 started: Extreme! Bang! Lava Drink! |  |  | 0117 |
| 1734 | quest 23 step 2 done: Extreme! Bang! Lava Drink! | 0117 |  | 0117 |
| 1735 | quest 23 finished: Extreme! Bang! Lava Drink! |  |  | 0022, 0117 |
| 1742 | quest 24 accepted: I want to become beautiful! Dokugumon's Diet. |  |  |  |
| 1743 | quest 24 started: I want to become beautiful! Dokugumon's Diet. |  |  | 0097 |
| 1744 | quest 24 step 2 done: I want to become beautiful! Dokugumon's Diet. | 0097 |  | 0097 |
| 1745 | quest 24 finished: I want to become beautiful! Dokugumon's Diet. |  |  | 0027, 0097 |
| 1752 | quest 25 accepted: Deputymon's quick draw special training course! |  |  |  |
| 1753 | quest 25 started: Deputymon's quick draw special training course! |  |  | 0088 |
| 1754 | quest 25 step 2 done: Deputymon's quick draw special training course! | 0088 |  | 0088 |
| 1755 | quest 25 finished: Deputymon's quick draw special training course! |  |  | 0088 |
| 1762 | quest 26 accepted: LadyDevimon's Maiden Heart?! |  |  | 0008, 0011 |
| 1763 | quest 26 started: LadyDevimon's Maiden Heart?! | 0008, 0011 |  | 0008, 0011, 0206 |
| 1764 | quest 26 step 2 done: LadyDevimon's Maiden Heart?! | 0206 |  | 0008, 0011, 0203 and 1 more |
| 1765 | quest 26 step 3 done: LadyDevimon's Maiden Heart?! | 0203 |  | 0203, 0206 |
| 1766 | quest 26 step 4 done: LadyDevimon's Maiden Heart?! | 0206 |  | 0008, 0011, 0206 |
| 1767 | quest 26 finished: LadyDevimon's Maiden Heart?! | 0008, 0011 |  | 0008, 0011, 0031 and 1 more |
| 1772 | quest 27 accepted: Secret Training! Take back the scroll! |  |  | 0008, 0011 |
| 1773 | quest 27 started: Secret Training! Take back the scroll! | 0008, 0011 |  | 0008, 0011, 0211 |
| 1774 | quest 27 step 2 done: Secret Training! Take back the scroll! | 0211 |  | 0211, 0214 |
| 1775 | quest 27 step 3 done: Secret Training! Take back the scroll! | 0214 |  | 0211, 0214 |
| 1776 | quest 27 step 4 done: Secret Training! Take back the scroll! | 0211 |  | 0008, 0011, 0211 and 1 more |
| 1777 | quest 27 finished: Secret Training! Take back the scroll! | 0008, 0011 |  | 0008, 0011, 0021 and 1 more |
| 1782 | quest 28 accepted: The adorable pairs big fight?! |  |  | 0008, 0011 |
| 1783 | quest 28 started: The adorable pairs big fight?! | 0008, 0011 |  | 0008, 0011, 0212 and 1 more |
| 1784 | quest 28 step 2 done: The adorable pairs big fight?! | 0214 |  | 0210, 0214 |
| 1785 | quest 28 step 3 done: The adorable pairs big fight?! | 0212 |  | 0210, 0212 |
| 1786 | quest 28 step 4 done: The adorable pairs big fight?! | 0210 |  | 0008, 0011, 0210 |
| 1787 | quest 28 finished: The adorable pairs big fight?! | 0008, 0011 |  | 0008, 0011, 0027 |
| 1792 | quest 29 accepted: What's the important matter? The three's letter. |  |  | 0008, 0011 |
| 1793 | quest 29 started: What's the important matter? The three's letter. | 0008, 0011 |  | 0008, 0011, 0121 |
| 1794 | quest 29 step 2 done: What's the important matter? The three's letter. | 0121 |  | 0121, 0123 |
| 1795 | quest 29 step 3 done: What's the important matter? The three's letter. | 0123 |  | 0121, 0123 |
| 1796 | quest 29 step 4 done: What's the important matter? The three's letter. | 0121 |  | 0121, 0123 |
| 1797 | quest 29 step 5 done: What's the important matter? The three's letter. | 0123 |  | 0121, 0123 |
| 1798 | quest 29 step 6 done: What's the important matter? The three's letter. | 0121 |  | 0008, 0011, 0121 |
| 1799 | quest 29 finished: What's the important matter? The three's letter. | 0008, 0011 |  | 0008, 0011, 0031 and 2 more |

## 1800 to 1899

| Flag | Name | Set | Cleared | Tested |
|---|---|---|---|---|
| 1802 | quest 30 accepted: This time for sure! Dracmon! |  |  |  |
| 1803 | quest 30 started: This time for sure! Dracmon! |  |  | 0166 |
| 1804 | quest 30 step 2 done: This time for sure! Dracmon! | 0166 |  | 0160, 0166 |
| 1805 | quest 30 step 3 done: This time for sure! Dracmon! | 0160 |  | 0160 |
| 1806 | quest 30 finished: This time for sure! Dracmon! |  |  | quest 39 |
| 1812 | quest 31 accepted: Making Shaved Ice from a Giant Iceberg?! |  |  |  |
| 1813 | quest 31 started: Making Shaved Ice from a Giant Iceberg?! |  |  | 0159, 0163 |
| 1814 | quest 31 step 3 done: Making Shaved Ice from a Giant Iceberg?! | 0163 |  | 0163 |
| 1815 | quest 31 step 2 done: Making Shaved Ice from a Giant Iceberg?! | 0159 |  | 0159 |
| 1816 | quest 31 finished: Making Shaved Ice from a Giant Iceberg?! |  |  | 0163 |
| 1822 | quest 32 accepted: Find the three Rings! |  |  |  |
| 1823 | quest 32 started: Find the three Rings! |  |  | 0201, 0203 |
| 1824 | quest 32 step 2 done: Find the three Rings! | 0201 |  | 0201, 0205 |
| 1825 | quest 32 step 3 done: Find the three Rings! | 0203 |  | 0203, 0205 |
| 1826 | quest 32 step 4 done: Find the three Rings! | 0205 |  | 0205 |
| 1827 | quest 32 finished: Find the three Rings! |  |  | 0205 |
| 1832 | quest 33 accepted: The search for the fake WereGarurumon?! |  |  |  |
| 1833 | quest 33 started: The search for the fake WereGarurumon?! |  |  | 0138 |
| 1834 | quest 33 step 2 done: The search for the fake WereGarurumon?! | 0138 |  | 0138, 0144 |
| 1835 | quest 33 step 3 done: The search for the fake WereGarurumon?! | 0144 |  | 0138, 0144 |
| 1836 | quest 33 finished: The search for the fake WereGarurumon?! |  |  | 0144 |
| 1842 | quest 34 accepted: The Shotgun that Beelzemon longs for! |  |  |  |
| 1843 | quest 34 started: The Shotgun that Beelzemon longs for! |  |  | 0210 |
| 1844 | quest 34 step 2 done: The Shotgun that Beelzemon longs for! | 0210 |  | 0210, 0213 |
| 1845 | quest 34 step 3 done: The Shotgun that Beelzemon longs for! | 0213 |  | 0210 |
| 1846 | quest 34 step 4 done: The Shotgun that Beelzemon longs for! | 0210 |  | 0210 |
| 1847 | quest 34 finished: The Shotgun that Beelzemon longs for! |  |  | 0021, 0210, stage 95 and 1 more |
| 1852 | quest 38 accepted: The big family gathering? Chicchimon's family. |  |  |  |
| 1853 | quest 38 started: The big family gathering? Chicchimon's family. |  |  | 0175, 0178, 0181 and 1 more |
| 1854 | quest 38 step 2 done: The big family gathering? Chicchimon's family. | 0178 |  | 0178 |
| 1855 | quest 38 step 3 done: The big family gathering? Chicchimon's family. | 0186 |  | 0186 |
| 1856 | quest 38 step 4 done: The big family gathering? Chicchimon's family. | 0181 |  | 0181 |
| 1857 | quest 38 step 5 done: The big family gathering? Chicchimon's family. | 0175 |  | 0175 |
| 1858 | quest 38 finished: The big family gathering? Chicchimon's family. |  |  | 0020, 0023, 0175 and 3 more |
| 1862 | quest 36 accepted: Sending a reply! Mermaidmon's feelings! |  |  |  |
| 1863 | quest 36 started: Sending a reply! Mermaidmon's feelings! |  |  | 0195 |
| 1864 | quest 36 step 2 done: Sending a reply! Mermaidmon's feelings! | 0195 |  | 0195 |
| 1865 | quest 36 finished: Sending a reply! Mermaidmon's feelings! |  |  | 0020, 0023, 0195 |
| 1872 | quest 37 accepted: Mega Training Menu?! |  |  |  |
| 1873 | quest 37 started: Mega Training Menu?! |  |  | 0113 |
| 1874 | quest 37 step 2 done: Mega Training Menu?! | 0113 |  | 0113, 0114, 0115 and 1 more |
| 1875 | quest 37 step 3 done: Mega Training Menu?! | 0115 |  | 0113, 0115 |
| 1876 | quest 37 step 4 done: Mega Training Menu?! | 0117 |  | 0113, 0117 |
| 1877 | quest 37 step 5 done: Mega Training Menu?! | 0114 |  | 0113, 0114 |
| 1878 | quest 37 step 6 done: Mega Training Menu?! | 0113 |  | 0113, 0114, 0115 and 1 more |
| 1879 | quest 37 finished: Mega Training Menu?! |  |  | 0113, quest 47 |
| 1882 | quest 35 accepted: The Beauty Soap that everyone desires? |  |  |  |
| 1883 | quest 35 started: The Beauty Soap that everyone desires? |  |  | 0119 |
| 1884 | quest 35 step 2 done: The Beauty Soap that everyone desires? | 0119 |  | 0119, 0124 |
| 1885 | quest 35 step 3 done: The Beauty Soap that everyone desires? | 0124 |  | 0119, 0124 |
| 1886 | quest 35 step 4 done: The Beauty Soap that everyone desires? | 0119 |  | 0119 |
| 1887 | quest 35 finished: The Beauty Soap that everyone desires? |  |  | 0119 |
| 1892 | quest 39 accepted: The final battle! Dracmon! |  |  |  |
| 1893 | quest 39 started: The final battle! Dracmon! |  |  | 0196 |
| 1894 | quest 39 step 2 done: The final battle! Dracmon! | 0196 |  | 0194, 0196 |
| 1895 | quest 39 step 3 done: The final battle! Dracmon! | 0194 |  | 0194, 0196 |
| 1896 | quest 39 finished: The final battle! Dracmon! |  |  | 0021, stage 88, stage 89 |

## 1900 to 1999

| Flag | Name | Set | Cleared | Tested |
|---|---|---|---|---|
| 1902 | quest 40 accepted: Unravel the mystery of the Dopple-Digimon! |  |  |  |
| 1903 | quest 40 started: Unravel the mystery of the Dopple-Digimon! |  |  | 0237 |
| 1904 | quest 40 step 2 done: Unravel the mystery of the Dopple-Digimon! | 0237 |  | 0237, 0240 |
| 1905 | quest 40 step 3 done: Unravel the mystery of the Dopple-Digimon! | 0240 |  | 0238, 0240 |
| 1906 | quest 40 step 4 done: Unravel the mystery of the Dopple-Digimon! | 0238 |  | 0238 |
| 1907 | quest 40 finished: Unravel the mystery of the Dopple-Digimon! |  |  |  |
| 1912 | quest 41 accepted: A Phantom? The Grave-Robbing culprit! |  |  |  |
| 1913 | quest 41 started: A Phantom? The Grave-Robbing culprit! |  |  | 0242, 0246 |
| 1914 | quest 41 step 2 done: A Phantom? The Grave-Robbing culprit! | 0246 |  | 0246 |
| 1915 | quest 41 step 3 done: A Phantom? The Grave-Robbing culprit! | 0242 |  | 0242, 0246 |
| 1916 | quest 41 step 4 done: A Phantom? The Grave-Robbing culprit! | 0246 |  | 0246 |
| 1917 | quest 41 finished: A Phantom? The Grave-Robbing culprit! |  |  |  |
| 1922 | quest 42 accepted: Sun and Moon's special training! |  |  |  |
| 1923 | quest 42 started: Sun and Moon's special training! |  |  | 0101 |
| 1924 | quest 42 step 2 done: Sun and Moon's special training! | 0101 |  | 0101 |
| 1925 | quest 42 finished: Sun and Moon's special training! |  |  | 0021, 0101 |
| 1932 | quest 43 accepted: The shooting star is actually a DigiShip?! |  |  |  |
| 1933 | quest 43 started: The shooting star is actually a DigiShip?! |  |  | 0178 |
| 1934 | quest 43 step 2 done: The shooting star is actually a DigiShip?! | 0178 |  | 0178, 0180 |
| 1935 | quest 43 step 3 done: The shooting star is actually a DigiShip?! | 0180 |  | 0176, 0180 |
| 1936 | quest 43 step 4 done: The shooting star is actually a DigiShip?! | 0176 |  | 0176, 0178, 0180 |
| 1937 | quest 43 finished: The shooting star is actually a DigiShip?! |  |  | 0027, 0176 |
| 1942 | quest 44 accepted: A great discovery! The Chrome Hot Springs! |  |  |  |
| 1943 | quest 44 started: A great discovery! The Chrome Hot Springs! |  |  | 0236, 0339 |
| 1944 | quest 44 step 2 done: A great discovery! The Chrome Hot Springs! | 0236 |  | 0236, 0339 |
| 1945 | quest 44 step 3 done: A great discovery! The Chrome Hot Springs! | 0339 |  | 0236, 0238, 0339 |
| 1946 | quest 44 step 4 done: A great discovery! The Chrome Hot Springs! | 0236 |  | 0236, 0339 |
| 1947 | quest 44 step 5 done: A great discovery! The Chrome Hot Springs! | 0238 |  | 0238, 0339 |
| 1948 | quest 44 finished: A great discovery! The Chrome Hot Springs! |  |  | 0238 |
| 1952 | quest 45 accepted: The desert legend of the Golden clad Digimon. |  |  |  |
| 1953 | quest 45 started: The desert legend of the Golden clad Digimon. |  |  | 0246 |
| 1954 | quest 45 step 2 done: The desert legend of the Golden clad Digimon. | 0246 |  | 0246 |
| 1955 | quest 45 step 3 done: The desert legend of the Golden clad Digimon. | 0246 |  | 0246 |
| 1956 | quest 45 step 4 done: The desert legend of the Golden clad Digimon. | 0246 |  | 0246 |
| 1957 | quest 45 step 5 done: The desert legend of the Golden clad Digimon. | 0246 |  | 0246 |
| 1958 | quest 45 finished: The desert legend of the Golden clad Digimon. |  |  | 0031, 0246, stage 105 and 2 more |
| 1962 | quest 46 accepted: Create a map by exploring the world! |  |  |  |
| 1963 | quest 46 started: Create a map by exploring the world! |  |  | 0022 |
| 1964 | quest 46 step 2 done: Create a map by exploring the world! | 0022 |  | 0022, 0077, 0100 and 2 more |
| 1965 | quest 46 step 3 done: Create a map by exploring the world! | 0077 |  | 0022 |
| 1966 | quest 46 step 4 done: Create a map by exploring the world! | 0100 |  | 0022 |
| 1967 | quest 46 step 5 done: Create a map by exploring the world! | 0208 |  | 0022 |
| 1968 | quest 46 step 6 done: Create a map by exploring the world! | 0186 |  | 0022 |
| 1969 | quest 46 step 7 done: Create a map by exploring the world! | 0022 |  | 0022 |
| 1970 | quest 46 finished: Create a map by exploring the world! |  |  | 0022 |
| 1972 | quest 47 accepted: Battles, battles and more battles! |  |  | 0234 |
| 1973 | quest 47 started: Battles, battles and more battles! |  |  | 0115 |
| 1974 | quest 47 step 2 done: Battles, battles and more battles! | 0115 |  | 0115, 0116 |
| 1975 | quest 47 step 3 done: Battles, battles and more battles! | 0116 |  | 0113, 0115, 0116 |
| 1976 | quest 47 step 4 done: Battles, battles and more battles! | 0113 |  | 0113, 0116, 0117 |
| 1977 | quest 47 step 5 done: Battles, battles and more battles! | 0117 |  | 0117 |
| 1978 | quest 47 finished: Battles, battles and more battles! |  |  | 0117, 0234 |
| 1983 | got: Revive | 0238 |  | 0238 |
| 1984 | got: Revive | 0238 |  | 0238 |
| 1991 | blocks map events, talking and the menu |  |  |  |

## 2000 to 2099

| Flag | Name | Set | Cleared | Tested |
|---|---|---|---|---|
| 2001 | got: Bandage | 0027 |  | 0027 |
| 2002 | got: Ether | 0028 |  | 0028 |
| 2003 | Patch Prairie, map 2002 | 0029, 0030 |  | 0029 |
| 2004 | Patch Prairie, map 2002 | 0029, 0030 |  | 0030 |
| 2005 | got: Bandage | 0033 |  | 0033 |
| 2006 | got: Login Mountain Key | 0034 |  | 0034 |
| 2007 | got: Revive | 0036 |  | 0036 |
| 2008 | Login Mountain, map 2040 | 0036 |  | 0036 |
| 2009 | got: Bandage α | 0039 |  | 0039 |
| 2010 | got: Gate Disk | 0039 |  | 0039 |
| 2011 | got: Bandage | 0043 |  | 0043 |
| 2012 | got: Medicine | 0044 |  | 0044 |
| 2013 | got: Paralysis Heal | 0045 |  | 0045 |
| 2014 | got: EXP500 | 0050 |  | 0050 |
| 2015 | got: Bandage | 0051 |  | 0051 |
| 2016 | got: Novice Guard | 0051 |  | 0051 |
| 2017 | got: Loop Swamp Key | 0054 |  | 0054 |
| 2018 | got: Ether | 0056 |  | 0056 |
| 2019 | Loop Swamp, map 2125 | 0057 |  | 0057 |
| 2020 | got: Magnet Mine Key | 0067 |  | 0067 |
| 2021 | got: Ether | 0068 |  | 0068 |
| 2022 | got: Gate Disk | 0069 |  | 0069 |
| 2023 | got: Revive | 0070 |  | 0070 |
| 2024 | got: Palette Amazon Key | 0072 |  | 0072 |
| 2025 | got: Awakening | 0073 |  | 0073 |
| 2026 | got: EXP500 | 0076 |  | 0076 |
| 2027 | Pallet Amazon, map 2185 | 0076 |  | 0076 |
| 2028 | got: Full Restore | 0078 |  | 0078 |
| 2029 | got: EXP2000 | 0079 |  | 0079 |
| 2030 | Register Jungle, map 2200 | 0079 |  | 0079 |
| 2031 | got: Register Jungle Card | 0080 |  | 0080 |
| 2032 | got: Confusion Heal | 0081 |  | 0081 |
| 2033 | got: Register Jungle Key | 0082 |  | 0082 |
| 2034 | got: Limit Valley Card | 0086 |  | 0086 |
| 2035 | got: Ether | 0088 |  | 0088 |
| 2036 | got: Limit Valley Key | 0090 |  | 0090 |
| 2037 | Limit Valley, map 2225 | 0091 |  | 0091 |
| 2038 | got: Elite Dagger | 0093 |  | 0093 |
| 2039 | Palace Laboratory, map 2241 | 0094 |  | 0094 |
| 2040 | got: Antidote | 0094 |  | 0094 |
| 2041 | got: Ether α | 0096 |  | 0096 |
| 2042 | got: Revive | 0099 |  | 0099 |
| 2043 | got: EXP2000 | 0107 |  | 0107 |
| 2044 | got: Pixel Desert Key | 0109 |  | 0109 |
| 2045 | got: Antidote | 0111 |  | 0111 |
| 2046 | Shadow Hell, map 2321 | 0113 |  | 0113 |
| 2047 | got: Shadow Hell Key | 0114 |  | 0114 |
| 2048 | got: Finned Spear | 0115 |  | 0115 |
| 2049 | Shadow Hell, map 2325 | 0117 |  | 0117 |
| 2050 | got: Flaming Wheel | 0117 |  | 0117 |
| 2051 | Task Canyon, map 2341 | 0119 |  | 0119 |
| 2052 | got: Task Canyon Card | 0121 |  | 0121 |
| 2053 | got: Mini-Shower | 0122 |  | 0122 |
| 2054 | Task Canyon, map 2347 | 0125 |  | 0125 |
| 2055 | got: Cactus Hammer | 0126 |  | 0126 |
| 2056 | Task Canyon, map 2349 | 0127 |  | 0127 |
| 2057 | got: Access South Key | 0128 |  | 0128 |
| 2058 | got: Revive | 0129 |  | 0129 |
| 2059 | got: Thriller Ruins Card | 0138 |  | 0138 |
| 2060 | got: Gate Disk | 0139 |  | 0139 |
| 2061 | got: Keychain | 0139 |  | 0139 |
| 2062 | Thriller Ruins, map 2364 | 0141 |  | 0141 |
| 2063 | got: Thriller East Key | 0143 |  | 0143 |
| 2064 | got: Dependable Spear | 0144 |  | 0144 |
| 2065 | got: Thriller West Key | 0145 |  | 0145 |
| 2066 | got: EXP2000 | 0147 |  | 0147 |
| 2067 | got: Attack Ring | 0147 |  | 0147 |
| 2068 | Thriller Ruins, map 2371 | 0148 |  | 0148 |
| 2069 | got: Confusion Heal | 0149 |  | 0149 |
| 2070 | got: Access South Key | 0156 |  | 0156 |
| 2071 | got: Bandage | 0156 |  | 0156 |
| 2072 | got: Gamemon Shield | 0159 |  | 0159 |
| 2073 | got: Medicine α | 0160 |  | 0160 |
| 2074 | got: Full Restore | 0161 |  | 0161 |
| 2075 | got: Arukeni-Armor | 0162 |  | 0162 |
| 2076 | got: Access North Key | 0164 |  | 0164 |
| 2077 | got: EXP2000 | 0164 |  | 0164 |
| 2078 | got: Paralysis Heal | 0175 |  | 0175 |
| 2079 | Proxy Island, map 2402 | 0176 |  | 0176 |
| 2080 | got: Proxy East Key | 0178 |  | 0178 |
| 2081 | got: Sniper Gun | 0181 |  | 0181 |
| 2082 | got: Proxy West Key | 0182 |  | 0182 |
| 2083 | Proxy Island, map 2408 | 0182 |  | 0182 |
| 2084 | got: Ether | 0185 |  | 0185 |
| 2085 | got: Revive | 0201 |  | 0201 |
| 2086 | got: Wizard Temple Key | 0203 |  | 0203 |
| 2087 | Wizard Temple, map 2444 | 0205 |  | 0205 |
| 2088 | got: Dependable Axe | 0205 |  | 0205 |
| 2089 | got: Angler Tunnel Key | 0209 |  | 0209 |
| 2090 | got: Angler Tunnel Card | 0210 |  | 0210 |
| 2091 | Angler Tunnel, map 2463 | 0211 |  | 0211 |
| 2092 | got: Homing Bow | 0213 |  | 0213 |
| 2093 | Angler Tunnel, map 2465 | 0213 |  | 0213 |
| 2094 | got: Full Restore | 0214 |  | 0214 |
| 2095 | Graphics Board Marine, map 2504 | 0225 |  | 0225 |
| 2096 | got: Medicine Ω | 0228 |  | 0228 |
| 2097 | got: Risk Factory Card | 0229 |  | 0229 |
| 2098 | Risk Factory, map 2524 | 0230 |  | 0230 |
| 2099 | got: MP-Boost Ω | 0230 |  | 0230 |

## 2100 to 2199

| Flag | Name | Set | Cleared | Tested |
|---|---|---|---|---|
| 2100 | Risk Factory, map 2525 | 0231 |  | 0231 |
| 2101 | got: Revive | 0233 |  | 0233 |
| 2102 | got: Chrome Mine Key | 0236 |  | 0236 |
| 2103 | got: Queen Whip | 0237 |  | 0237 |
| 2104 | Chrome Mine, map 2563 | 0238 |  | 0238 |
| 2105 | Chrome Mine, map 2563 | 0238 |  | 0238 |
| 2106 | got: Chrome Mine Address | 0240 |  | 0240 |
| 2107 | Chrome Mine, map 2565 | 0240 |  | 0240 |
| 2108 | got: EXP8000 | 0242 |  | 0242 |
| 2109 | got: Unkempt Ring | 0243 |  | 0243 |
| 2110 | got: Class Desert Key | 0244 |  | 0244 |
| 2111 | Class Desert, map 2583 | 0244 |  | 0244 |
| 2112 | Class Desert, map 2584 | 0245 |  | 0245 |
| 2113 | Class Desert, map 2585 | 0246 |  | 0246 |
| 2114 | Risk Cave, map 2603 | 0250 |  | 0250 |
| 2115 | Pallet Amazon, map 2186 | 0077 |  | 0077 |
| 2116 | Palace Laboratory, map 2247 | 0100 |  | 0100 |
| 2117 | Proxy Island, map 2412 | 0186 |  | 0186 |
| 2118 | Angler Tunnel, map 2460 | 0208 |  | 0208 |
| 2119 | got: Crystal Ball | 0067 |  | 0067 |

## 2300 to 2399

| Flag | Name | Set | Cleared | Tested |
|---|---|---|---|---|
| 2330 | Private Room, map 1007; "^P! Asuka! T-t-t-this is terrible! Hiroyuki suddenly took off in th..." | 0010 |  | 0043 |
| 2331 | East Leader Room, map 2355; "Even if one loses, they still somehow enjoy it. Maybe because they..." | 0133 |  |  |
| 2335 | Risk Factory, map 2528; "...W-why... why am I.. H-how is... this... T-this... this is... ......" | 0234 |  | 0240 |
| 2336 | Risk Factory, map 2528; "...W-why... why am I.. H-how is... this... T-this... this is... ......" | 0234 |  | 0244 |
| 2338 | way cleared with a field skill | 0037 |  | 0037 |
| 2339 | way cleared with a field skill | 0049 |  | 0049 |
| 2340 | way cleared with a field skill | 0056 |  | 0056 |
| 2341 | way cleared with a field skill | 0070 |  | 0070 |
| 2342 | way cleared with a field skill | 0075 |  | 0075 |
| 2343 | way cleared with a field skill | 0077 |  | 0077 |
| 2344 | way cleared with a field skill | 0080 |  | 0080 |
| 2345 | way cleared with a field skill | 0094 |  | 0094 |
| 2346 | way cleared with a field skill | 0108 |  | 0108 |
| 2347 | way cleared with a field skill | 0114 |  | 0114 |
| 2348 | way cleared with a field skill | 0120 |  | 0120 |
| 2349 | way cleared with a field skill | 0124 |  | 0124 |
| 2350 | way cleared with a field skill | 0126 |  | 0126 |
| 2351 | way cleared with a field skill | 0141 |  | 0141 |
| 2352 | way cleared with a field skill | 0146 |  | 0146 |
| 2353 | way cleared with a field skill | 0157 |  | 0157 |
| 2354 | way cleared with a field skill | 0162 |  | 0162 |
| 2355 | way cleared with a field skill | 0163 |  | 0163 |
| 2356 | way cleared with a field skill | 0183 |  | 0183 |
| 2357 | way cleared with a field skill | 0204 |  | 0204 |
| 2358 | way cleared with a field skill | 0213 |  | 0213 |
| 2359 | way cleared with a field skill | 0231 |  | 0231 |
| 2360 | way cleared with a field skill | 0244 |  | 0244 |
| 2361 | way cleared with a field skill | 0245 |  | 0245 |
| 2362 |  |  |  | 0063 |
| 2363 |  |  |  | 0063 |
| 2364 |  |  |  | 0105 |
| 2365 |  |  |  | 0250 |
| 2366 | Login Mountain Port, map 2024; "Hmmm... So this is the DigiPort." | 0035 |  | 0059 |

## 2400 to 2499

| Flag | Name | Set | Cleared | Tested |
|---|---|---|---|---|
| 2452 | Wizard Temple, map 2445; "What do you mean?! There must be some mistake! Maybe I may have don..." | 0206 | 0206 |  |
| 2455 | Angler Tunnel, map 2462; "So... Are you gonna apologize to me?" | 0210 | 0210 |  |
| 2458 | Graphics Board Central, map 2422; "GranDracmon's late... I'm getting sick of waiting." | 0194 | 0194 |  |
| 2460 | Chrome Mine, map 2562; "Hehehe..." | 0237 | 0237 |  |
| 2461 | Chrome Mine, map 2565; "Hehe... he..." | 0240 | 0240 |  |
| 2462 | Chrome Mine, map 2563; "Hehe... hehehe...!" | 0238 | 0238 |  |
| 2466 | Class Desert, map 2585; "What, did you come here for my treasure, too??" | 0246 | 0246 |  |
| 2468 | Union Room, map 2248; "^P! Ready to go?" | 0101 | 0101 |  |
| 2470 | Class Desert, map 2585; "This is where golden-clad Digimon gather. If you want to join, you..." | 0246 | 0246 |  |
| 2472 | Class Desert, map 2585; "My golden-clad body is number one in this world... maybe. But to be..." | 0246 | 0246 |  |
| 2474 | Class Desert, map 2585; "You see my beautiful golden-clad shell? Don't you get it?? Take a l..." | 0246 | 0246 |  |
| 2476 | Class Desert, map 2585; "You've done well coming this far! I am the legend itself! Let me gu..." | 0246 | 0246 |  |
| 2478 | Shadow Hell, map 2325; "So you've come! I'm your final opponent, nume!" | 0117 | 0117 |  |
| 2479 | Shadow Hell, map 2325; "How's that!? It's what you get for underestimating me, nume! This i..." | 0117 | 0117 |  |
| 2491 | Tamer Town, map 1202; "I wonder what everyones doing right now? I bet Asuka's mad..." | 0026 |  |  |
| 2492 | opened with: Login Mountain Key | 0034 |  | 0034 |
| 2495 | opened with: Loop Swamp Key | 0053 |  | 0053 |
| 2496 | opened with: Magnet Mine Key | 0066 |  | 0066 |
| 2497 | opened with: Palette Amazon Key | 0072 |  | 0072 |
| 2498 | opened with: Register Jungle Key | 0084 |  | 0084 |
| 2499 | opened with: Limit Valley Key | 0090 |  | 0090 |

## 2500 to 2599

| Flag | Name | Set | Cleared | Tested |
|---|---|---|---|---|
| 2500 | opened with: Pixel Desert Key | 0107 |  | 0107 |
| 2501 | opened with: Shadow Hell Key | 0113 |  | 0113 |
| 2503 | opened with: Access South Key | 0127 |  | 0127 |
| 2504 | opened with: Thriller East Key | 0140 |  | 0140 |
| 2505 | opened with: Thriller West Key | 0145 |  | 0145 |
| 2506 | opened with: Access South Key | 0156 |  | 0156 |
| 2507 | opened with: Access North Key | 0167 |  | 0167 |
| 2508 | opened with: Proxy East Key | 0178 |  | 0178 |
| 2509 | opened with: Proxy West Key | 0185 |  | 0185 |
| 2511 | opened with: Wizard Temple Key | 0206 |  | 0206 |
| 2512 | opened with: Angler Tunnel Key | 0214 |  | 0214 |
| 2514 | opened with: Chrome Mine Key | 0236 |  | 0236 |
| 2515 | opened with: Class Desert Key | 0242 |  | 0242 |
| 2516 | opened with: East City Address | 0126 |  | 0126 |
| 2517 | opened with: South City Address | 0144 |  | 0144 |
| 2518 | opened with: West City Address | 0159 |  | 0159 |
| 2519 | opened with: North City Address | 0181 |  | 0181 |
| 2520 | opened with: Login Mountain Card | 0037 |  | 0037 |
| 2521 | opened with: Register Jungle Card | 0083 |  | 0083 |
| 2522 | opened with: Limit Valley Card | 0087 |  | 0087 |
| 2523 | opened with: Task Canyon Card | 0122 |  | 0122 |
| 2524 | opened with: Thriller Ruins Card | 0142 |  | 0142 |
| 2525 | opened with: Angler Tunnel Card | 0212 |  | 0212 |
| 2526 | opened with: Risk Factory Card | 0233 |  | 0233 |
| 2527 | opened with: Chrome Mine Address | 0237 |  | 0237 |
| 2540 | has the Key Item Tanemon's Goods |  |  |  |
| 2541 | has the Key Item Agumon's Lunchbox |  |  |  |
| 2542 | has the Key Item Handmade Cookies |  |  |  |
| 2543 | has the Key Item Business Card A |  |  |  |
| 2544 | has the Key Item Business Card B |  |  |  |
| 2545 | has the Key Item DigiStone |  |  |  |
| 2546 | has the Key Item Sap Branch |  |  |  |
| 2547 | has the Key Item Striking Sap |  |  |  |
| 2548 | has the Key Item Beauty Shampoo |  |  |  |
| 2549 | has the Key Item Victory Medal |  |  |  |
| 2550 | has the Key Item Golden Apple |  |  |  |
| 2551 | has the Key Item Courage Piece B |  |  |  |
| 2552 | has the Key Item Courage Piece C |  |  |  |
| 2553 | has the Key Item Courage Piece D |  |  |  |
| 2554 | has the Key Item Purple Stone |  |  |  |
| 2555 | has the Key Item Special Medicine A |  |  |  |
| 2556 | has the Key Item Special Medicine B |  |  |  |
| 2557 | has the Key Item Special Medicine C |  |  |  |
| 2558 | has the Key Item DigiPower X |  |  |  |
| 2559 | has the Key Item Kyubi Tail A |  |  |  |
| 2560 | has the Key Item Kyubi Tail B |  |  |  |
| 2561 | has the Key Item Caterpiller Track |  |  |  |
| 2562 | has the Key Item Crest Feather |  |  |  |
| 2563 | has the Key Item Silk Cloth |  |  |  |
| 2564 | has the Key Item Lava Juice |  |  |  |
| 2565 | has the Key Item Diet Fruit |  |  |  |
| 2566 | has the Key Item Practice Recipe |  |  |  |
| 2567 | has the Key Item Entrusted Letter A |  |  |  |
| 2568 | has the Key Item Entrusted Letter B |  |  |  |
| 2569 | has the Key Item Entrusted Letter C |  |  |  |
| 2570 | has the Key Item Entrusted Letter D |  |  |  |
| 2571 | has the Key Item Entrusted Letter E |  |  |  |
| 2572 | has the Key Item Reply Letter |  |  |  |
| 2573 | has the Key Item Ice Shavings |  |  |  |
| 2574 | has the Key Item Giant Iceberg |  |  |  |
| 2575 | has the Key Item Ruby Ring |  |  |  |
| 2576 | has the Key Item Onyx Ring |  |  |  |
| 2577 | has the Key Item Diamond Ring |  |  |  |
| 2578 | has the Key Item Spare Gun |  |  |  |
| 2579 | has the Key Item Petition |  |  |  |
| 2580 | has the Key Item Red Soap |  |  |  |
| 2581 | has the Key Item Beauty Soap |  |  |  |
| 2582 | has the Key Item Gem Fragment |  |  |  |
| 2583 | has the Key Item Golden Shard |  |  |  |
| 2584 | has the Key Item Golden Mask |  |  |  |
| 2585 | has the Key Item ??? Shard |  |  |  |
| 2586 | has the Key Item Hot Spring Water |  |  |  |
| 2587 | has the Key Item Bath Salt |  |  |  |
| 2588 | has the Key Item Map Frame |  |  |  |
| 2589 | has the Key Item Map Piece A |  |  |  |
| 2590 | has the Key Item Map Piece B |  |  |  |
| 2591 | has the Key Item Map Piece C |  |  |  |
| 2592 | has the Key Item Map Piece D |  |  |  |
| 2593 | has the Key Item D World Map |  |  |  |
| 2594 | has the Key Item Leafy Branch |  |  |  |
| 2595 | has the Key Item Blue Patch |  |  |  |
| 2596 | has the Key Item Black Patch |  |  |  |
| 2597 | has the Key Item Red Patch |  |  |  |
| 2598 | has the Key Item Yellow Patch |  |  |  |
| 2599 | has the Key Item ｄａｉｊｉ＿０５９ |  |  |  |

## 2600 to 2699

| Flag | Name | Set | Cleared | Tested |
|---|---|---|---|---|
| 2600 | has the Key Item ｄａｉｊｉ＿０６０ |  |  |  |
| 2601 | has the Key Item ｄａｉｊｉ＿０６1 |  |  |  |
| 2602 | has the Key Item ｄａｉｊｉ＿０６2 |  |  |  |
| 2603 | has the Key Item ｄａｉｊｉ＿０６３ |  |  |  |
| 2604 | has the Key Item ｄａｉｊｉ＿０６４ |  |  |  |
| 2605 | has the Key Item ｄａｉｊｉ＿０６５ |  |  |  |
| 2606 | has the Key Item ｄａｉｊｉ＿０６６ |  |  |  |
| 2607 | has the Key Item ｄａｉｊｉ＿０６７ |  |  |  |
| 2608 | has the Key Item ｄａｉｊｉ＿０６８ |  |  |  |
| 2609 | has the Key Item ｄａｉｊｉ＿０６９ |  |  |  |
| 2610 | has the Key Item ｄａｉｊｉ＿０７０ |  |  |  |
| 2611 | has the Key Item Digivice |  |  |  |
| 2612 | has the Key Item Crash Site Address |  |  |  |
| 2613 | has the Key Item Black Box |  |  |  |
| 2614 | has the Key Item Ebe-Soda |  |  |  |
| 2615 | has the Key Item Ginseng |  |  |  |
| 2616 | has the Key Item ＤigiBase Address |  |  |  |
| 2617 | has the Key Item ｄａｉｊｉ＿３０６ |  |  |  |
| 2618 | has the Key Item ｄａｉｊｉ＿３０７ |  |  |  |
| 2619 | has the Key Item ｄａｉｊｉ＿３０８ |  |  |  |
| 2620 | has the Key Item ｄａｉｊｉ＿３０９ |  |  |  |
| 2621 | has the Key Item ｄａｉｊｉ＿３1０ |  |  |  |
| 2622 | has the Key Item ｄａｉｊｉ＿３11 |  |  |  |
| 2623 | has the Key Item ｄａｉｊｉ＿３12 |  |  |  |
| 2624 | has the Key Item ｄａｉｊｉ＿３1３ |  |  |  |
| 2625 | has the Key Item ｄａｉｊｉ＿３1４ |  |  |  |
| 2626 | has the Key Item ｄａｉｊｉ＿３1５ |  |  |  |
| 2627 | has the Key Item ｄａｉｊｉ＿３1６ |  |  |  |
| 2628 | has the Key Item ｄａｉｊｉ＿３1７ |  |  |  |
| 2629 | has the Key Item ｄａｉｊｉ＿３1８ |  |  |  |
| 2630 | has the Key Item ｄａｉｊｉ＿３1９ |  |  |  |
| 2631 | has the Key Item ｄａｉｊｉ＿３2０ |  |  |  |
| 2632 | has the Key Item Mega Laser |  |  |  |
| 2633 | has the Key Item Giga Pick |  |  |  |
| 2634 | has the Key Item Tera Hammer |  |  |  |
| 2635 | has the Key Item Putty |  |  |  |
| 2636 | has the Key Item Polymer Clay |  |  |  |
| 2637 | has the Key Item File |  |  |  |
| 2638 | has the Key Item Cleaner |  |  |  |
| 2639 | has the Key Item Login Mountain Key |  |  |  |
| 2640 | has the Key Item Loop Swamp Key |  |  |  |
| 2641 | has the Key Item Magnet Mine Key |  |  |  |
| 2642 | has the Key Item Palette Amazon Key |  |  |  |
| 2643 | has the Key Item Tamer Town Key |  |  |  |
| 2644 | has the Key Item Register Jungle Key |  |  |  |
| 2645 | has the Key Item Limit Valley Key |  |  |  |
| 2646 | has the Key Item Pixel Desert Key |  |  |  |
| 2647 | has the Key Item Shadow Hell Key |  |  |  |
| 2648 | has the Key Item Access South Key |  |  |  |
| 2649 | has the Key Item Thriller East Key |  |  |  |
| 2650 | has the Key Item Thriller West Key |  |  |  |
| 2651 | has the Key Item Access South Key |  |  |  |
| 2652 | has the Key Item Access North Key |  |  |  |
| 2653 | has the Key Item Proxy East Key |  |  |  |
| 2654 | has the Key Item Proxy West Key |  |  |  |
| 2655 | has the Key Item Angler Tunnel Key |  |  |  |
| 2656 | has the Key Item Wizard Temple Key |  |  |  |
| 2657 | has the Key Item Chrome Mine Key |  |  |  |
| 2658 | has the Key Item Class Desert Key |  |  |  |
| 2659 | has the Key Item ｄａｉｊｉ＿５2０ |  |  |  |
| 2660 | has the Key Item ｄａｉｊｉ＿５21 |  |  |  |
| 2661 | has the Key Item ｄａｉｊｉ＿５22 |  |  |  |
| 2662 | has the Key Item ｄａｉｊｉ＿５2３ |  |  |  |
| 2663 | has the Key Item ｄａｉｊｉ＿５2４ |  |  |  |
| 2664 | has the Key Item ｄａｉｊｉ＿５2５ |  |  |  |
| 2665 | has the Key Item Login Mountain Card |  |  |  |
| 2666 | has the Key Item Register Jungle Card |  |  |  |
| 2667 | has the Key Item Limit Valley Card |  |  |  |
| 2668 | has the Key Item Task Canyon Card |  |  |  |
| 2669 | has the Key Item Thriller Ruins Card |  |  |  |
| 2670 | has the Key Item Angler Tunnel Card |  |  |  |
| 2671 | has the Key Item Risk Factory Card |  |  |  |
| 2672 | has the Key Item Chrome Mine Address |  |  |  |
| 2673 | has the Key Item East City Address |  |  |  |
| 2674 | has the Key Item South City Address |  |  |  |
| 2675 | has the Key Item West City Address |  |  |  |
| 2676 | has the Key Item North City Address |  |  |  |
| 2677 | has the Key Item Chip Forest Address |  |  |  |
| 2678 | has the Key Item Label Forest Address |  |  |  |
| 2679 | has the Key Item Task Canyon North Address |  |  |  |
| 2680 | has the Key Item Graphics Board Central Address |  |  |  |
| 2681 | has the Key Item Risk Factory Address |  |  |  |
| 2682 | has the Key Item Tamer Town Address |  |  |  |
| 2683 | has the Key Item ｄａｉｊｉ＿５４４ |  |  |  |
| 2684 | has the Key Item ｄａｉｊｉ＿５４５ |  |  |  |
| 2685 | has the Key Item ｄａｉｊｉ＿５４６ |  |  |  |
| 2686 | has the Key Item ｄａｉｊｉ＿５４７ |  |  |  |
| 2687 | has the Key Item ｄａｉｊｉ＿５４８ |  |  |  |
| 2688 | has the Key Item ｄａｉｊｉ＿５４９ |  |  |  |
| 2689 | has the Key Item Blue USB |  |  |  |
| 2690 | has the Key Item Black USB |  |  |  |
| 2691 | has the Key Item Red USB |  |  |  |
| 2692 | has the Key Item Yellow USB |  |  |  |
| 2693 | has the Key Item ｄａｉｊｉ＿５５４ |  |  |  |
| 2694 | has the Key Item ｄａｉｊｉ＿５５５ |  |  |  |
| 2698 | has the Key Item ｄａｉｊｉ＿５５９ |  |  |  |
| 2699 | has the Key Item ｄａｉｊｉ＿５６０ |  |  |  |

## 2700 to 2799

| Flag | Name | Set | Cleared | Tested |
|---|---|---|---|---|
| 2700 | has the Key Item Double Cleaner |  |  |  |
| 2701 | Tamer Town, map 1201 | 0025 |  | 0025 |
| 2702 | Tamer Town, map 1201; "Yer goal is 20 Plates, you're still short by ^1, y'know? I look for..." | 0025 |  | 0025 |
| 2703 | Tamer Town, map 1201; "Yer goal is 40 Plates, you're still short by ^1, y'know? I look for..." | 0025 |  | 0025 |
| 2704 | Tamer Town, map 1201; "Yer goal is 60 Plates, you're still short by ^1, y'know? I look for..." | 0025 |  | 0025 |
| 2705 | Tamer Town, map 1201; "Yer goal is 80 Plates, you're still short by ^1, y'know? I look for..." | 0025 |  | 0025 |
| 2706 | Tamer Town, map 1201; "Yer goal is 100 Plates, you're still short by ^1, y'know? I look fo..." | 0025 |  | 0025 |
| 2707 | Tamer Town, map 1201; "Yer goal is 250 Plates, you're still short by ^1, y'know? I look fo..." | 0025 |  | 0025 |
| 2708 | Tamer Town, map 1201; "Yer goal is 400 Plates, you're still short by ^1, ya know? I look f..." | 0025 |  | 0025 |
| 2709 | Tamer Town, map 1201; "Yer goal is 550 Plates, you're still short by ^1, ya know? I look f..." | 0025 |  | 0025 |
| 2710 | Tamer Town, map 1201; "Yer goal is 700 Plates, you're still short by ^1, ya know? I look f..." | 0025 |  | 0025 |
| 2711 | Tamer Town, map 1201; "Yo! Thanks for comin'! The name's Octomon! Got any 'Spare Plates'?..." | 0025 |  | 0025 |
| 2721 | Entrance Room, map 1000 | 0006 | 0006 | 0006 |
| 2725 | Private Room, map 1001 | 0007 |  | 0007 |
| 2726 | Private Room, map 1001 | 0007 |  | 0007 |
| 2728 | Digibase Front, map 1100 | 0020 |  | 0020 |
| 2729 | Digibase Front, map 1100 | 0020 |  | 0020 |
| 2730 | Digibase Front, map 1100 | 0020 |  | 0020 |
| 2741 | Entrance Room, map 1006 | 0009 |  | 0009 |
| 2745 | Private Room, map 1007 | 0010 |  | 0010 |
| 2746 | Private Room, map 1007 | 0010 |  | 0010 |
| 2748 | Digibase Port, map 1013 | 0013 | 0013 | 0013 |
| 2750 | Entrance Room, map 1006 | 0009 |  | 0009 |
| 2751 | Yggdrasil Room, map 1008 | 0011 | 0011 | 0011 |
| 2752 | Yggdrasil Room, map 1008 | 0011 | 0011 | 0011 |
| 2759 | Tamer Town, map 1201 | 0025 |  | 0025 |
| 2760 | Tamer Town, map 1201 | 0025 |  | 0025 |
| 2761 | Tamer Town, map 1201 | 0025 |  | 0025 |
| 2762 | Tamer Town, map 1201 | 0025 |  | 0025 |
| 2763 | Tamer Town, map 1202 | 0026 |  | 0026 |
| 2764 | Tamer Town, map 1202 | 0026 |  | 0026 |
| 2766 | Tamer Town, map 1202 | 0026 |  | 0026 |
| 2767 | Yggdrasil Room, map 1008 | 0011 | 0011 | 0011 |
| 2777 | East City, map 2353 | 0131 |  | 0131 |
| 2778 | East City, map 2353 | 0131 |  | 0131 |
| 2779 | East City, map 2353 | 0131 |  | 0131 |
| 2780 | East City, map 2353 | 0131 |  | 0131 |
| 2781 | East City, map 2353 | 0131 |  | 0131 |
| 2782 | East City, map 2354 | 0132 |  | 0132 |
| 2783 | East City, map 2354 | 0132 |  | 0132 |
| 2784 | East City, map 2354 | 0132 |  | 0132 |
| 2785 | East City, map 2354 | 0132 |  | 0132 |
| 2786 | East City, map 2354 | 0132 |  | 0132 |
| 2787 | East City, map 2354 | 0132 |  | 0132 |
| 2788 | East City, map 2354 | 0132 |  | 0132 |
| 2789 | East Leader Room, map 2355 | 0133 |  | 0133 |
| 2791 | East Leader Room, map 2355 | 0133 |  | 0133 |
| 2793 | East Leader Room, map 2355 | 0133 |  | 0133 |
| 2794 | South City, map 2373 | 0150 |  | 0150 |
| 2795 | South City, map 2373 | 0150 |  | 0150 |
| 2796 | South City, map 2374 | 0151 |  | 0151 |
| 2797 | South City, map 2374 | 0151 |  | 0151 |
| 2798 | South City, map 2374 | 0151 |  | 0151 |
| 2799 | South City, map 2374 | 0151 |  | 0151 |

## 2800 to 2899

| Flag | Name | Set | Cleared | Tested |
|---|---|---|---|---|
| 2800 | South City, map 2374 | 0151 |  | 0151 |
| 2801 | South City, map 2374 | 0151 |  | 0151 |
| 2802 | South Leader Room, map 2375 | 0152 |  | 0152 |
| 2803 | South Leader Room, map 2375 | 0152 |  | 0152 |
| 2804 | South Leader Room, map 2375 | 0152 |  | 0152 |
| 2805 | West City, map 2397 | 0172 |  | 0172 |
| 2806 | North Leader Room, map 2415 | 0189 |  | 0189 |
| 2807 | North Leader Room, map 2415 | 0189 |  | 0189 |
| 2808 | Colosseum Lobby, map 2427 | 0198 |  | 0198 |
| 2809 | Colosseum Lobby, map 2427 | 0198 |  | 0198 |
| 2810 | Yggdrasil Room, map 1008 | 0011 | 0011 | 0011 |
| 2820 | Entrance Room, map 1006 | 0009 |  | 0009 |
| 2823 | Entrance Room, map 1006 | 0009 |  | 0009 |
| 2824 | Entrance Room, map 1006 | 0009 |  | 0009 |
| 2825 | Private Room, map 1007 | 0010 |  | 0010 |
| 2827 | Digibase Port, map 1013 | 0013 |  | 0013 |
| 2828 | Private Room, map 1007 | 0010 |  | 0010 |
| 2829 | Private Room, map 1007 | 0010 |  | 0010 |
| 2843 | Private Room, map 1001 | 0007 |  | 0007 |
| 2845 | Digibase Port, map 1012 | 0012 |  | 0012 |
| 2846 | Tamer Town, map 1201 | 0025 |  | 0025 |
| 2847 | Tamer Town, map 1201 | 0025 |  | 0025 |
| 2850 | East City, map 2353 | 0131 |  | 0131 |
| 2851 | East City, map 2353 | 0131 |  | 0131 |
| 2852 | East City, map 2353 | 0131 |  | 0131 |
| 2853 | East City, map 2353 | 0131 |  | 0131 |
| 2854 | East City, map 2353 | 0131 |  | 0131 |
| 2855 | East City, map 2354 | 0132 |  | 0132 |
| 2856 | East City, map 2354 | 0132 |  | 0132 |
| 2857 | East City, map 2354 | 0132 |  | 0132 |
| 2858 | East City, map 2354 | 0132 |  | 0132 |
| 2859 | East City, map 2354 | 0132 |  | 0132 |
| 2860 | East City, map 2354 | 0132 |  | 0132 |
| 2861 | East City, map 2354 | 0132 |  | 0132 |
| 2862 | East Leader Room, map 2355 | 0133 |  | 0133 |
| 2863 | East Leader Room, map 2355 | 0133 |  | 0133 |
| 2864 | South City, map 2373 | 0150 |  | 0150 |
| 2865 | South City, map 2373 | 0150 |  | 0150 |
| 2866 | South City, map 2373 | 0150 |  | 0150 |
| 2868 | South City, map 2373 | 0150 |  | 0150 |
| 2869 | South City, map 2374 | 0151 |  | 0151 |
| 2870 | South City, map 2374 | 0151 |  | 0151 |
| 2871 | South City, map 2374 | 0151 |  | 0151 |
| 2872 | South City, map 2374 | 0151 |  | 0151 |
| 2873 | South City, map 2374 | 0151 |  | 0151 |
| 2874 | South City, map 2374 | 0151 |  | 0151 |
| 2875 | South City, map 2374 | 0151 |  | 0151 |
| 2876 | South City, map 2374 | 0151 |  | 0151 |
| 2877 | South Leader Room, map 2375 | 0152 |  | 0152 |
| 2878 | South Leader Room, map 2375 | 0152 |  | 0152 |
| 2879 | South Leader Room, map 2375 | 0152 |  | 0152 |
| 2880 | West City, map 2393 | 0168 |  | 0168 |
| 2881 | West City, map 2393 | 0168 |  | 0168 |
| 2882 | West City, map 2393 | 0168 |  | 0168 |
| 2883 | West City, map 2393 | 0168 |  | 0168 |
| 2884 | West City, map 2393 | 0168 |  | 0168 |
| 2885 | West City, map 2393 | 0168 |  | 0168 |
| 2886 | West City, map 2393 | 0168 |  | 0168 |
| 2887 | West City, map 2394 | 0169 |  | 0169 |
| 2888 | West City, map 2394 | 0169 |  | 0169 |
| 2889 | West City, map 2394 | 0169 |  | 0169 |
| 2890 | West City, map 2394 | 0169 |  | 0169 |
| 2891 | West City, map 2394 | 0169 |  | 0169 |
| 2892 | West City, map 2394 | 0169 |  | 0169 |
| 2893 | West City, map 2397 | 0172 |  | 0172 |
| 2894 | North City, map 2413 | 0187 |  | 0187 |
| 2895 | North City, map 2413 | 0187 |  | 0187 |
| 2896 | North City, map 2413 | 0187 |  | 0187 |
| 2897 | North City, map 2413 | 0187 |  | 0187 |
| 2898 | North City, map 2413 | 0187 |  | 0187 |
| 2899 | North City, map 2414 | 0188 |  | 0188 |

## 2900 to 2999

| Flag | Name | Set | Cleared | Tested |
|---|---|---|---|---|
| 2900 | North City, map 2414 | 0188 |  | 0188 |
| 2901 | North City, map 2414 | 0188 |  | 0188 |
| 2902 | North City, map 2414 | 0188 |  | 0188 |
| 2903 | North City, map 2414 | 0188 |  | 0188 |
| 2904 | North Leader Room, map 2415 | 0189 |  | 0189 |
| 2905 | North Leader Room, map 2415 | 0189 |  | 0189 |
| 2906 | Colosseum Lobby, map 2427 | 0198 |  | 0198 |
| 2907 | Colosseum Lobby, map 2427 | 0198 |  | 0198 |
| 2908 | Colosseum Lobby, map 2427 | 0198 |  | 0198 |
| 2909 | Audience Gallery, map 2428 | 0199 |  | 0199 |
| 2910 | Audience Gallery, map 2428 | 0199 |  | 0199 |
| 2911 | Audience Gallery, map 2428 | 0199 |  | 0199 |
| 2913 | Audience Gallery, map 2428 | 0199 |  | 0199 |
| 2914 | Audience Gallery, map 2428 | 0199 |  | 0199 |
| 2915 | Audience Gallery, map 2428 | 0199 |  | 0199 |
| 2919 | Yggdrasil Room, map 1002 | 0008 | 0008 | 0008 |
| 2936 | Heritage Cape, map 1101 | 0021 |  | 0021 |
| 2937 | Heritage Cape, map 1102 | 0022 |  | 0022 |
| 2938 | Digibase Front, map 1103 | 0023 |  | 0023 |
| 2939 | Patch Prairie, map 2000 | 0027 |  | 0027 |
| 2940 | Heritage Cape, map 1101 | 0021 |  | 0021 |
| 2941 | Heritage Cape, map 1102 | 0022 |  | 0022 |
| 2942 | Digibase Front, map 1103 | 0023 |  | 0023 |
| 2943 | Patch Prairie, map 2000 | 0027 |  | 0027 |
| 2944 | Packet Coast, map 2020 | 0031 |  | 0031 |
| 2945 | Heritage Cape, map 1101 | 0021 |  | 0021 |
| 2946 | Heritage Cape, map 1101 | 0021 |  | 0021 |
| 2947 | Digibase Front, map 1103 | 0023 |  | 0023 |
| 2948 | Digibase Front, map 1103 | 0023 |  | 0023 |
| 2949 | Patch Prairie, map 2000 | 0027 |  | 0027 |
| 2950 | Packet Coast, map 2020 | 0031 |  | 0031 |
| 2951 | Packet Coast, map 2020 | 0031 |  | 0031 |
| 2953 | Digibase Front, map 1100 | 0020 |  | 0020 |
| 2954 | Digibase Front, map 1100 | 0020 |  | 0020 |
| 2955 | Digibase Front, map 1100 | 0020 |  | 0020 |
| 2956 | Heritage Cape, map 1101 | 0021 |  | 0021 |
| 2957 | Heritage Cape, map 1101 | 0021 |  | 0021 |
| 2958 | Patch Prairie, map 2000 | 0027 |  | 0027 |
| 2959 | Packet Coast, map 2020 | 0031 |  | 0031 |
| 2971 | quest 48 accepted: Password Quest: UlforceVeedramon! |  |  | 0008, 0011 |
| 2972 | quest 48 started: Password Quest: UlforceVeedramon! | 0008, 0011 |  | 0008, 0011, 0020 and 1 more |
| 2973 | quest 48 step 2 done: Password Quest: UlforceVeedramon! | 0020, 0023 |  | 0008, 0011, 0020 and 2 more |
| 2974 | quest 48 step 3 done: Password Quest: UlforceVeedramon! | 0030 |  | 0008, 0011, 0030 |
| 2975 | quest 48 finished: Password Quest: UlforceVeedramon! | 0008, 0011 |  | 0008, 0011, stage 3 |
| 2978 | quest 49 accepted: Password Quest: Craniamon! |  |  | 0008, 0011 |
| 2979 | quest 49 started: Password Quest: Craniamon! | 0008, 0011 |  | 0008, 0011, 0020 and 1 more |
| 2980 | quest 49 step 2 done: Password Quest: Craniamon! | 0020, 0023 |  | 0008, 0011, 0020 and 2 more |
| 2981 | quest 49 step 3 done: Password Quest: Craniamon! | 0060 |  | 0008, 0011, 0060 |
| 2982 | quest 49 finished: Password Quest: Craniamon! | 0008, 0011 |  | 0008, 0011, stage 16 |
| 2985 | quest 50 accepted: Password Quest: Examon! |  |  | 0008, 0011 |
| 2986 | quest 50 started: Password Quest: Examon! | 0008, 0011 |  | 0008, 0011, 0020 and 1 more |
| 2987 | quest 50 step 2 done: Password Quest: Examon! | 0020, 0023 |  | 0008, 0011, 0020 and 2 more |
| 2988 | quest 50 step 3 done: Password Quest: Examon! | 0040 |  | 0008, 0011, 0040 |
| 2989 | quest 50 finished: Password Quest: Examon! | 0008, 0011 |  | 0008, 0011, stage 8 |
| 2992 | quest 51 accepted: Password Quest: Aegisdramon! |  |  | 0008, 0011 |
| 2993 | quest 51 started: Password Quest: Aegisdramon! | 0008, 0011 |  | 0008, 0011, 0020 and 1 more |
| 2994 | quest 51 step 2 done: Password Quest: Aegisdramon! | 0020, 0023 |  | 0008, 0011, 0020 and 2 more |
| 2995 | quest 51 step 3 done: Password Quest: Aegisdramon! | 0058 |  | 0008, 0011, 0058 |
| 2996 | quest 51 finished: Password Quest: Aegisdramon! | 0008, 0011 |  | 0008, 0011, stage 19 |

## 4900 to 4999

| Flag | Name | Set | Cleared | Tested |
|---|---|---|---|---|
| 4980 | has the Key Item increase |  |  |  |
| 4981 | has the Key Item disable |  |  |  |
| 4982 | has the Key Item reset |  |  |  |
| 4990 | wild encounters increased |  |  |  |
| 4991 | wild encounters disabled |  |  |  |
| 4999 | blocks map events, talking and the menu |  |  |  |
