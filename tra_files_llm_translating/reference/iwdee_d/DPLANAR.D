// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DPLANAR.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DPLANAR~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #8 /* Triggers after states #: 8 16 26 45 51 57 69 78 even though they appear after this state */
~  GlobalLT("Chapter","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #25081 /* ~You have questions for the spirits, yes? Hasten your mouths with queries, for we thirst to return to our own.~ */
  IF ~~ THEN REPLY #25084 /* ~What can the spirits tell me of the heroes of Easthaven?~ */ GOTO 1
  IF ~  Global("Caravan_Quest","GLOBAL",1)
~ THEN REPLY #25085 /* ~Tell me about the missing caravan.~ */ GOTO 3
  IF ~  Global("Siren_Quest","GLOBAL",1)
~ THEN REPLY #25090 /* ~What plagues Jhonen?~ */ GOTO 4
  IF ~  Global("Know_Pomab","GLOBAL",1)
~ THEN REPLY #25091 /* ~What can the spirits tell me of Pomab?~ */ GOTO 5
  IF ~~ THEN REPLY #25092 /* ~Which way lies our fortune?~ */ GOTO 6
  IF ~~ THEN REPLY #25093 /* ~What do you see in the future for Easthaven?~ */ GOTO 7
  IF ~~ THEN REPLY #25094 /* ~I have no questions for you, spirits.~ */ DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #25095 /* ~We count many dead among those whom Hrothgar has slain. All are also counted among the wicked and unruly. He and his associate, Everard, are true to their convictions.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #25097 /* ~Accalia is a strong woman, devout and opinionated. Hildreth is a dwarf through and through. Erevain is quick to anger. They are all strong warriors. That is all the spirits can say.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.1
  SAY #25098 /* ~The caravan is gone. Man-beasts plucked the wealth like a plum from a tree and carried it to a cave. They guard it with bow and axe. That is all the spirits know.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.2
  SAY #25099 /* ~Jhonen is lost in a sea of his ancestor's elven love. She is trying to give him a tool to fight evil. Its power may give rise to blacker waters. The spirits know no else.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.3
  SAY #25100 /* ~Pomab's blood runs with the fire of his ancestors, a weak flame that devours all it crawls across. The querant would be wise to watch the snake in the snow. The spirits are deaf to all other knowledge.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.4
  SAY #25101 /* ~The querant's fortune lies in the Spine of the World with Hrothgar. The querant must crack those stone bones to get to the heart of the matter. All else is blood and ruin, so say the spirits.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.5
  SAY #25102 /* ~The spirits see red blood on white snow and blue ice. All else is clouded to our perception. We leave you to ponder these things.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF WEIGHT #7 /* Triggers after states #: 16 26 45 51 57 69 78 even though they appear after this state */
~  Global("Chapter","GLOBAL",1)
~ THEN BEGIN 8 // from:
  SAY #25103 /* ~OUR MISERY CANNOT BE ABATED! CALL OUT YOUR DAMNED QUESTIONS AND BE DONE! THIS DAY, THE SPIRITS BURN FOR *YOU*!~ */
  IF ~~ THEN REPLY #25104 /* ~Who caused the avalanche that killed Hrothgar?~ */ GOTO 9
  IF ~  Global("Vale_Quest","GLOBAL",1)
~ THEN REPLY #25105 /* ~What's happening in the Vale of Shadows?~ */ GOTO 10
  IF ~  Global("Know_Arundel","GLOBAL",1)
~ THEN REPLY #25106 /* ~What can the spirits tell me of Arundel?~ */ GOTO 11
  IF ~  Global("Know_Lysan","GLOBAL",1)
~ THEN REPLY #25107 /* ~What can the spirits tell me of Lysan?~ */ GOTO 12
  IF ~  Global("Know_Conlan","GLOBAL",1)
~ THEN REPLY #25108 /* ~What has become of Conlan's son?~ */ GOTO 13
  IF ~  Global("Vale_Quest","GLOBAL",1)
~ THEN REPLY #25109 /* ~What is the source of evil in the Vale of Shadows?~ */ GOTO 14
  IF ~  Global("Know_Egenia","GLOBAL",1)
~ THEN REPLY #25110 /* ~Where are the missing priests of Ilmater?~ */ GOTO 15
  IF ~~ THEN REPLY #25094 /* ~I have no questions for you, spirits.~ */ DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #25113 /* ~ALL IS BLACK! OUR SIGHT CANNOT PENETRATE ITS VEIL. SEEK MORE POWERFUL COUNSEL THAN OUR TORMENTED SOULS!~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 8.1
  SAY #25114 /* ~ALL IS AS IT HAS BEEN, THOUGH ONE SEEKS TO END THE MASTER'S ETERNAL SLEEP! SHE IS PART OF SOME GREATER SCHEME! WE LEAVE YOU NOW!~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 8.2
  SAY #25115 /* ~HE AND THE GREAT TREE ARE KIN. POWERFUL IS HE, THOUGH IN GREAT DANGER. TORMENT US NO LONGER!~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 8.3
  SAY #25116 /* ~SHE IS MORE THAN SHE SEEMS. HER BLOOD RUNS WITH ICE, AND HER VOICE IS FILLED WITH WINTER'S WIND! THIS IS ALL WE CAN SAY!~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 8.4
  SAY #25117 /* ~HIS HEART BEATS STILL. HE AWAITS HIS FATE IN A PLACE OF WARMTH AND STONE. ASK US NO MORE! THE PAIN IS TOO GREAT!~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 8.5
  SAY #25118 /* ~MYRKUL IS THE SOURCE OF EVIL, THOUGH NOT THE EVIL YOU SEEK. THAT EVIL STRIVES TO DESTROY THE EVIL OF THE VALE. ASK NO MORE!~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 8.6
  SAY #25119 /* ~IN A PLACE OF GREAT WARMTH AND DECAY, SHE HONORS HER GOD. THE REST IS BLACKNESS.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF WEIGHT #6 /* Triggers after states #: 26 45 51 57 69 78 even though they appear after this state */
~  Global("Chapter","GLOBAL",2)
~ THEN BEGIN 16 // from:
  SAY #25120 /* ~The dead see. Begin.~ */
  IF ~~ THEN REPLY #25121 /* ~What attacked the Temple of the Forgotten God?~ */ GOTO 17
  IF ~  Global("Know_Conlan","GLOBAL",1)
GlobalLT("Sheemish_Escape","GLOBAL",1)
~ THEN REPLY #25122 /* ~What has become of Conlan's son?~ */ GOTO 18
  IF ~  Global("Know_Egenia","GLOBAL",1)
~ THEN REPLY #25123 /* ~Where are the missing priests of Ilmater?~ */ GOTO 19
  IF ~~ THEN REPLY #25124 /* ~Which way lies our fate?~ */ GOTO 20
  IF ~~ THEN REPLY #25125 /* ~I seek powerful magic. Where may I find it?~ */ GOTO 21
  IF ~  Global("AR4003_Visited","GLOBAL",1)
~ THEN REPLY #25126 /* ~Who created the undead lieutenants?~ */ GOTO 23
  IF ~  Global("AR4004_Visited","GLOBAL",1)
Global("Yuanti_Inferno","GLOBAL",0)
Global("CDTalkedAlbion","GLOBAL",1)
~ THEN REPLY #25127 /* ~Tell me of Albion and the Eldathyn.~ */ GOTO 24
  IF ~  Global("AR4005_Visited","GLOBAL",1)
!Global("SPRITE_IS_DEADYxunomei","GLOBAL",1)
~ THEN REPLY #25128 /* ~Who is the odd little girl?~ */ GOTO 25
  IF ~  Global("Know_Vexing","GLOBAL",1)
!Global("Know_Truename","GLOBAL",1)
OR(2)
PartyHasItem("vexed")
PartyHasItem("vexed2")
~ THEN REPLY #25298 /* ~What is the true name of the demon that calls himself Vexing Thoughts?~ */ DO ~SetGlobal("Know_Truename","GLOBAL",1)
~ GOTO 88
  IF ~  PartyHasItem("lxbowbm")
~ THEN REPLY #40541 /* ~Can you tell me more about Bren Muller?~ */ DO ~TransformItem("lxbowbm","cdxbowbm")
~ GOTO 94
  IF ~~ THEN REPLY #25129 /* ~I have no questions for you at this time.~ */ DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #25130 /* ~The dead see many trolls, many serpentine creatures, evil priests, wizards, and a host of undead. They are lead by a singular power.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 18 // from: 16.1
  SAY #25131 /* ~He lies in the belly of the rock of dying flame. He is guarded by eight-legged fiends and scaled men. Kill their king and slay the boy's guardians. Then he will be free.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 19 // from: 16.2
  SAY #25132 /* ~The martyr let herself be captured by the oppressors. She is surrounded by poisonous clerics. There are no other missing priests.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 20 // from: 16.3
  SAY #25133 /* ~Down, into a bed of steam and rock. Kill the queen of the serpents. She is fiercely guarded. She holds the key.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 21 // from: 16.4
  SAY #25134 /* ~There is magic guarded by the king of the lizards. Two corpses also hold weapons of great power. Seize them, and the trolls will fall easily to your attacks.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #25135 /* ~In the throat of the dragon, turn south, and seek the eight swords. Under her, find the elven body. Below, turn east. Follow the trail of black bugs to the dead man's goods.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 23 // from: 16.5
  SAY #25136 /* ~Presio, a priestess of contagion. She and the frost maid conspired to create them. The dead behind the lieutenants hold the powers of both Talona and Auril.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 24 // from: 16.6
  SAY #25137 /* ~Scales shift beneath their skin, and their blood runs cold. Seek out clues to expose them. Beware the mage and the High Summoner. Free the captured heroes and keep death from your hearts.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 25 // from: 16.7
  SAY #25138 /* ~She is a matron of war, with a form more terrifying than the one you have seen. She is heavily guarded by traps, priests, and powerful warriors. Use your most powerful weapons against her. Abstain from flame, as she was born from such matter. The water that burns, it is your salvation.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 45 51 57 69 78 even though they appear after this state */
~  Global("Chapter","GLOBAL",3)
~ THEN BEGIN 26 // from:
  SAY #25139 /* ~Priority of subject identification is rescinded. Priority of answering subject's queries established. The subject is free to ask a question.~ */
  IF ~~ THEN REPLY #25140 /* ~Who is the skeletal mage?~ */ GOTO 27
  IF ~  Global("AR5405_Visited","GLOBAL",1)
~ THEN REPLY #25141 /* ~How can I cure Larrel's madness?~ */ GOTO 28
  IF ~  Global("Know_Larrel","GLOBAL",1)
~ THEN REPLY #25142 /* ~How can I undo Larrel's curse?~ */ GOTO 29
  IF ~~ THEN REPLY #25143 /* ~What happened in the Severed Hand?~ */ GOTO 30
  IF ~  Global("AR5405_Visited","GLOBAL",1)
GlobalLT("Astrolab","GLOBAL",4)
~ THEN REPLY #25144 /* ~Where are the pieces of the astrolabe?~ */ GOTO 31
  IF ~~ THEN REPLY #25145 /* ~Where can I find powerful magic?~ */ GOTO 34
  IF ~  GlobalGT("Orrick_Quest","GLOBAL",0)
!Global("Mythal","GLOBAL",1)
~ THEN REPLY #25146 /* ~Where can I find a book on mythal theory?~ */ GOTO 40
  IF ~~ THEN REPLY #25147 /* ~Where can I find a safe place to rest in the Severed Hand?~ */ GOTO 41
  IF ~  Global("ArborQuestGiveN","GLOBAL",1)
~ THEN REPLY #25148 /* ~Where can I find the items for the arboretum?~ */ GOTO 42
  IF ~  Global("AR5003_Visited","GLOBAL",1)
~ THEN REPLY #25149 /* ~Is there any way to free Lethias?~ */ GOTO 44
  IF ~  Global("Know_Vexing","GLOBAL",1)
!Global("Know_Truename","GLOBAL",1)
OR(2)
PartyHasItem("vexed")
PartyHasItem("vexed2")
~ THEN REPLY #25298 /* ~What is the true name of the demon that calls himself Vexing Thoughts?~ */ DO ~SetGlobal("Know_Truename","GLOBAL",1)
~ GOTO 89
  IF ~  PartyHasItem("lxbowbm")
~ THEN REPLY #40541 /* ~Can you tell me more about Bren Muller?~ */ DO ~TransformItem("lxbowbm","cdxbowbm")
~ GOTO 96
  IF ~~ THEN REPLY #25129 /* ~I have no questions for you at this time.~ */ DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #25163 /* ~Our records indicate that he had the appellation "Larrel." He was an elf male, aged three hundred fifty two years, five months, six days, and eighteen minutes at time of death. Question answered. Priority of work reestablished. Terminating communication.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 28 // from: 26.1
  SAY #25167 /* ~Our understanding of mental illness is limited. We believe that the astrolabe in Larrel's tower has a magical and mechanical relationship with his state of mind. Question answered. Priority of work reestablished. Terminating communication.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 29 // from: 26.2
  SAY #25172 /* ~We understand that the engineering of Larrel's curse is such that only he can dissolve it. The planar power responsible for the curse will only lift it when Larrel achieves a specific state of mind. Question answered. Priority of work reestablished. Terminating communication.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 30 // from: 26.3
  SAY #25175 /* ~Our catalogues contain many instances of activities and occurrences in the Severed Hand. Priority of work overriding priority to catalogue all recorded events. Terminating communication.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 31 // from: 26.4
  SAY #25176 /* ~Our charts indicate that there are four pieces of the astrolabe located in the Severed Hand complex. One piece is located in the northeastern quadrant of the first level of the Severed Hand.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 31.0
  SAY #25177 /* ~A second piece is located on the third level of Solonor Tower. A third piece is on a table on the second level of Corellon Tower. The fourth is in the possession of an elven spirit, appellation "Kaylessa."~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ GOTO 33
END

IF ~~ THEN BEGIN 33 // from: 32.0
  SAY #25178 /* ~She is located on the first level of Shevarash Tower. Question answered. Priority of work reestablished. Terminating communication.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 34 // from: 26.5
  SAY #25183 /* ~We have catalogued many treasures in the Severed Hand. You may find some in the following locations: five containers in the western half of the first level, ~ */
  IF ~~ THEN GOTO 35
END

IF ~~ THEN BEGIN 35 // from: 34.0
  SAY #25202 /* ~three containers on the second level, various items on a spirit and in a wall in the northwestern quadrant of the third level, a container on a dividing wall in the west of the third level, ~ */
  IF ~~ THEN GOTO 36
END

IF ~~ THEN BEGIN 36 // from: 35.0
  SAY #25210 /* ~down the third level stairs to the second level in a southeastern container, down the second level stairs to the first level in two containers to the east and north,~ */
  IF ~~ THEN GOTO 37
END

IF ~~ THEN BEGIN 37 // from: 36.0
  SAY #25214 /* ~in possession of spirit, appellation "Lehland," fourth level, five containers on level four, two containers on level two of Solonor Tower, east and west of platform, three containers on level three of Solonor Tower,~ */
  IF ~~ THEN GOTO 38
END

IF ~~ THEN BEGIN 38 // from: 37.0
  SAY #25218 /* ~in possession of spirit, appellation "Kaylessa," first level of Shevarash Tower, one container in the northern half of the third level of Shevarash Tower, one container in the eastern half of the fourth level of Shevarash Tower,~ */
  IF ~~ THEN GOTO 39
END

IF ~~ THEN BEGIN 39 // from: 38.0
  SAY #25228 /* ~two containers on level two of Labelas Tower in outlying rooms. No information on Corellon Tower. Question answered. Priority of work reestablished. Terminating communication.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 40 // from: 26.6
  SAY #25229 /* ~We have catalogued such a book in the possession of an elven spirit, appellation "Custhantos," on the third level of Labelas Tower in the Severed Hand. Question answered. Priority of work reestablished. Terminating communication.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 41 // from: 26.7
  SAY #25230 /* ~We calculate a ninety-nine point nine seven percent chance of tranquil rest in the courtyard of the Severed Hand and in the northeastern quadrant of the fourth level. Question answered. Priority of work reestablished. Terminating communication.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 42 // from: 26.8
  SAY #25231 /* ~We have catalogued the location of item, "pure water," in the frost giant caverns of Wyrm's Tooth Glacier. We have catalogued the location of item, "seeds," in the bedroom of dark elf, appellation "Malavon," located in the agricultural domes of Lower Dorn's Deep.~ */
  IF ~~ THEN GOTO 43
END

IF ~~ THEN BEGIN 43 // from: 42.0
  SAY #25232 /* ~We have catalogued the location of item, "caged birds," and item, "squirrels," in the possession of dark elf, appellation "Nym," located in a subterranean area near Lower Dorn's Deep. Question answered. Priority of work reestablished. Terminating communication.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 44 // from: 26.9
  SAY #25233 /* ~We know of no way to free subject possessing appellation "Lethias" from his cursed state, other than to end the curse on the Severed Hand. Question answered. Priority of work reestablished. Terminating communication.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 51 57 69 78 even though they appear after this state */
~  Global("Chapter","GLOBAL",4)
~ THEN BEGIN 45 // from:
  SAY #25234 /* ~May question you ask a.~ */
  IF ~~ THEN REPLY #25235 /* ~Why are the orogs here?~ */ GOTO 46
  IF ~  Global("AR6002_Visited","GLOBAL",1)
~ THEN REPLY #25236 /* ~Why are the drow here?~ */ GOTO 47
  IF ~  !Global("Saablic_Quest","GLOBAL",0)
~ THEN REPLY #25237 /* ~Where are the other badges?~ */ GOTO 48
  IF ~  Global("AR6010_Visited","GLOBAL",1)
!Global("AR6011_Visited","GLOBAL",1)
~ THEN REPLY #25238 /* ~What do I need to do in the puzzle room?~ */ GOTO 49
  IF ~  Global("AR6012_Visited","GLOBAL",1)
!Global("Forge_On","GLOBAL",0)
~ THEN REPLY #25239 /* ~Where is Jamoth's tomb?~ */ GOTO 50
  IF ~  Global("Know_Vexing","GLOBAL",1)
!Global("Know_Truename","GLOBAL",1)
OR(2)
PartyHasItem("vexed")
PartyHasItem("vexed2")
~ THEN REPLY #25298 /* ~What is the true name of the demon that calls himself Vexing Thoughts?~ */ DO ~SetGlobal("Know_Truename","GLOBAL",1)
~ GOTO 90
  IF ~  PartyHasItem("lxbowbm")
~ THEN REPLY #40541 /* ~Can you tell me more about Bren Muller?~ */ DO ~TransformItem("lxbowbm","cdxbowbm")
~ GOTO 99
  IF ~~ THEN REPLY #25129 /* ~I have no questions for you at this time.~ */ DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 46 // from: 45.0
  SAY #25241 /* ~A cloth red of the wizard. Creation. Farewell. Magical. Power serve higher.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 47 // from: 45.1
  SAY #25242 /* ~Gold and gold and gold. Mercenaries are they.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 48 // from: 45.2
  SAY #25243 /* ~Others five. White giant, black wizard, red thief, green lady, pale priest. In caves ice the, first the. Four Dorn's in Deep others Lower.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 49 // from: 45.3
  SAY #25244 /* ~Are there symbols the on floor. Symbols match the to symbols table on the above. Pull the lever. Descend and return and descend.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 50 // from: 45.4
  SAY #25245 /* ~At the end of the hall not. The sides try.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 57 69 78 even though they appear after this state */
~  Global("Chapter","GLOBAL",5)
~ THEN BEGIN 51 // from:
  SAY #25246 /* ~We are prepared to hear your petition. Proceed.~ */
  IF ~  !Global("Saablic_Quest","GLOBAL",0)
~ THEN REPLY #25247 /* ~Where is the next badge?~ */ GOTO 52
  IF ~  Global("Kill_Frost","GLOBAL",3)
~ THEN REPLY #25248 /* ~Where can I find the creature that the slaves are being sacrificed to?~ */ GOTO 53
  IF ~  Global("Explore_Cave","GLOBAL",3)
~ THEN REPLY #25249 /* ~What dangers lie in the northern cave that I've been asked to explore?~ */ GOTO 54
  IF ~  Global("Kill_Vera","GLOBAL",3)
~ THEN REPLY #25250 /* ~Where can I find the leader of the slave revolt?~ */ GOTO 55
  IF ~  Global("Get_Key","GLOBAL",3)
~ THEN REPLY #25251 /* ~Where can I find the key to the door to the surface?~ */ GOTO 56
  IF ~  Global("Bridge_Broken","GLOBAL",1)
Global("Got_BookEng","GLOBAL",0)
~ THEN REPLY #25252 /* ~Is there a way to cross the old bridge on the Glacier?~ */ GOTO 77
  IF ~  Global("Know_Vexing","GLOBAL",1)
!Global("Know_Truename","GLOBAL",1)
OR(2)
PartyHasItem("vexed")
PartyHasItem("vexed2")
~ THEN REPLY #25298 /* ~What is the true name of the demon that calls himself Vexing Thoughts?~ */ DO ~SetGlobal("Know_Truename","GLOBAL",1)
~ GOTO 91
  IF ~  PartyHasItem("lxbowbm")
~ THEN REPLY #40541 /* ~Can you tell me more about Bren Muller?~ */ DO ~TransformItem("lxbowbm","cdxbowbm")
~ GOTO 101
  IF ~~ THEN REPLY #25129 /* ~I have no questions for you at this time.~ */ DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 52 // from: 51.0
  SAY #25254 /* ~The king of frost sits upon his throne in halls of ice. He holds the badge you seek. We leave you now.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 53 // from: 51.1
  SAY #25255 /* ~Between the king of frost and the entrance to his domain lies the temple of blood. Frostbite holds sway there. We leave you now.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 54 // from: 51.2
  SAY #25256 /* ~The queen of winter has bid her servant, Kontik, to lie in wait there. She has rallied creatures of ice and snow to do her master's bidding. We leave you now.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 55 // from: 51.3
  SAY #25263 /* ~She hides, surrounded by the frozen dead near a place of warmth and refuge. We leave you now.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 56 // from: 51.4
  SAY #25264 /* ~The king of the salamanders holds the key. We leave you now.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 69 78 even though they appear after this state */
~  Global("Chapter","GLOBAL",6)
~ THEN BEGIN 57 // from:
  SAY #25265 /* ~You haul us from the nightly pleasures of inflicting pain to do your bidding. We will entertain your questions for now.~ */
  IF ~  !Global("Saablic_Quest","GLOBAL",0)
!Global("AR1100_Visited","GLOBAL",1)
~ THEN REPLY #25269 /* ~Where can I find more badges?~ */ GOTO 58
  IF ~  Global("Tarnelm_Food","GLOBAL",1)
!Global("AR1100_Visited","GLOBAL",1)
~ THEN REPLY #25270 /* ~Where can I find food for Tarnelm?~ */ GOTO 60
  IF ~  Global("Malavon_Curse","GLOBAL",1)
!Global("AR1100_Visited","GLOBAL",1)
~ THEN REPLY #25271 /* ~How can I free Ginafae?~ */ GOTO 61
  IF ~  !Global("AR1100_Visited","GLOBAL",1)
~ THEN REPLY #25272 /* ~What fiends await me in Lower Dorn's Deep?~ */ GOTO 62
  IF ~  !Global("Saablic_Quest","GLOBAL",0)
!Global("AR8013_Visited","GLOBAL",1)
~ THEN REPLY #25273 /* ~What do I do with the badges?~ */ GOTO 64
  IF ~  Global("AR1100_Visited","GLOBAL",1)
~ THEN REPLY #25274 /* ~Where can I find the villagers?~ */ GOTO 65
  IF ~  Global("AR1100_Visited","GLOBAL",1)
!Global("AR1101_Visited","GLOBAL",1)
~ THEN REPLY #25275 /* ~How can I enter the crystal tower?~ */ GOTO 66
  IF ~  !Global("AR1103_Visited","GLOBAL",1)
~ THEN REPLY #25276 /* ~What danger lies ahead?~ */ GOTO 67
  IF ~  Global("AR1104_Visited","GLOBAL",1)
!Global("AR1105_Visited","GLOBAL",1)
~ THEN REPLY #25277 /* ~What lies beyond the magic mirror?~ */ GOTO 68
  IF ~  Global("Know_Vexing","GLOBAL",1)
!Global("Know_Truename","GLOBAL",1)
OR(2)
PartyHasItem("vexed")
PartyHasItem("vexed2")
~ THEN REPLY #25298 /* ~What is the true name of the demon that calls himself Vexing Thoughts?~ */ DO ~SetGlobal("Know_Truename","GLOBAL",1)
~ GOTO 92
  IF ~  PartyHasItem("lxbowbm")
~ THEN REPLY #40541 /* ~Can you tell me more about Bren Muller?~ */ DO ~TransformItem("lxbowbm","cdxbowbm")
~ GOTO 103
  IF ~~ THEN REPLY #25129 /* ~I have no questions for you at this time.~ */ DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 58 // from: 57.0
  SAY #25279 /* ~In Lower Dorn's Deep, you may find four badges in total. One is guarded by a dark elf named Malavon. The abusive lover of his sister, Marketh, holds another.~ */
  IF ~~ THEN GOTO 59
END

IF ~~ THEN BEGIN 59 // from: 58.0
  SAY #25280 /* ~A crazed priest, Perdiem, clutches the third. A powerful elf maiden named Ilmadia proudly holds the fourth. That is all.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 60 // from: 57.1
  SAY #25281 /* ~Seek out the cook above the garden of Dorn's Palace. The cupboards contain that which you seek.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 61 // from: 57.2
  SAY #25282 /* ~Search north of her prison to find her brother. Slay him, and take the nullifying oil from his bedroom. Spare her tormentor, then offer the oil to her.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 62 // from: 57.3
  SAY #25283 /* ~All manner of fell creatures will seek your life. Beware the fire salamanders, the umber hulks, and the mummies. More than them, fear their masters.~ */
  IF ~~ THEN GOTO 63
END

IF ~~ THEN BEGIN 63 // from: 62.0
  SAY #25284 /* ~Marketh, Malavon, Ilmadia, and Perdiem's idol. Each must you defeat ere you will face their general.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 64 // from: 57.4
  SAY #25285 /* ~Once you have collected all six—Krilag's, Joril's, Marketh's, Malavon's, Ilmadia's, and Perdiem's—you must go to the place at the crown of the idol. Insert the tokens into the floor and ascend to the general's cave.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 65 // from: 57.5
  SAY #25286 /* ~South and east of the center of town, the villagers cower in a ring of spears. They await death or salvation.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 66 // from: 57.6
  SAY #25287 /* ~The priest, Everard, he knows how to enter the tower. Follow his directions to the east wall of the destroyed temple. Search the ice until you find a gap.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 67 // from: 57.7
  SAY #25288 /* ~The schemer, Pomab, hides in the crystal tower, guarded by powerful allies. Ignore his golems and false images. Destroy the master and the slaves will turn to dust.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 68 // from: 57.8
  SAY #25289 /* ~Death or glory. This is the end of a particular road. Fate or circumstance will guide your hand.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF WEIGHT #1 /* Triggers after states #: 78 even though they appear after this state */
~  GlobalGT("Hjollder_Quest","GLOBAL",2)
!Global("HOW_COMPLETED","GLOBAL",1)
!Global("Exp_Pause","GLOBAL",1)
~ THEN BEGIN 69 // from:
  SAY #25290 /* ~Yes?! Ask! Ask!~ */
  IF ~~ THEN REPLY #25292 /* ~Where can I find powerful magic?~ */ GOTO 70
  IF ~  GlobalGT("Body_Count","GLOBAL",0)
Global("Emmerich_Quest","GLOBAL",3)
~ THEN REPLY #25293 /* ~Who is behind the murders in Lonelywood?~ */ GOTO 71
  IF ~  GlobalLT("Hjollder_Quest","GLOBAL",4)
~ THEN REPLY #25294 /* ~Who is leading the barbarian horde?~ */ GOTO 72
  IF ~  GlobalLT("Hjollder_Quest","GLOBAL",9)
~ THEN REPLY #25295 /* ~What foes lurk on the Burial Isle?~ */ GOTO 73
  IF ~  Global("Hjollder_Quest","GLOBAL",9)
~ THEN REPLY #25296 /* ~What foes lurk in Gloomfrost?~ */ GOTO 74
  IF ~  Global("Hjollder_Quest","GLOBAL",12)
~ THEN REPLY #25297 /* ~What foes await me in the Sea of Moving Ice?~ */ GOTO 75
  IF ~  !PartyHasItem("vexed")
!PartyHasItem("vexed2")
Global("Know_Vexing","GLOBAL",1)
!Global("Know_Truename","GLOBAL",1)
~ THEN REPLY #25298 /* ~What is the true name of the demon that calls himself Vexing Thoughts?~ */ DO ~SetGlobal("Know_Truename","GLOBAL",1)
~ GOTO 76
  IF ~  Global("Know_Vexing","GLOBAL",1)
!Global("Know_Truename","GLOBAL",1)
OR(2)
PartyHasItem("vexed")
PartyHasItem("vexed2")
~ THEN REPLY #25298 /* ~What is the true name of the demon that calls himself Vexing Thoughts?~ */ DO ~SetGlobal("Know_Truename","GLOBAL",1)
~ GOTO 93
  IF ~  PartyHasItem("lxbowbm")
~ THEN REPLY #40541 /* ~Can you tell me more about Bren Muller?~ */ DO ~TransformItem("lxbowbm","cdxbowbm")
~ GOTO 108
  IF ~~ THEN REPLY #25129 /* ~I have no questions for you at this time.~ */ DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 70 // from: 69.0
  SAY #25300 /* ~Two hidden wizards! One on the isle, one in the gallows! Seek them out! Yes! Yes! Two short men, one in the chapel, one in the ice. Seek them out! Yes! Yes!~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 71 // from: 69.1
  SAY #25301 /* ~Cursed nature! Cursed nature! It undermines his nature! Yes! Yes!~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 72 // from: 69.2
  SAY #25302 /* ~Barbarian of unlife! She leads! She leads! Wears an unfamiliar skin to mask herself! Yes! Yes!~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 73 // from: 69.3
  SAY #25303 /* ~The walking dead, yes! They await with talon, blade, and bone! Worst of all are the cries! They sound your death knell! No! No!~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 74 // from: 69.4
  SAY #25304 /* ~Outside, all manner of icy beasts! Yes! Inside, fear the polar worms and lifeless men of ice! Yes! No! No!~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 75 // from: 69.5
  SAY #25305 /* ~Many beasts both high and low! Fear the fish men! Yes! Fear the spirit of the north! Fear her breath and claw! No! Nooooo!~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 76 // from: 69.6
  SAY #25306 /* ~His name! His name... it is! It is Chalimandren! Fear his deception and ire! Yes!~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 77 // from: 51.5
  SAY #25307 /* ~The bridge is a construct. It can be repaired with one with knowledge of engineering. Such knowledge may be found in books and from those who walk amongst books. We leave you now.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF WEIGHT #0 ~  GlobalGT("Master_Quest","GLOBAL",0)
!Dead("LUREMASTER")
~ THEN BEGIN 78 // from:
  SAY #40665 /* ~Err, uh... hullo. This thing on?~ [botsm01] */
  IF ~~ THEN REPLY #40666 /* ~Where am I?~ */ GOTO 79
  IF ~~ THEN REPLY #40667 /* ~Who is Hobart?~ */ GOTO 80
  IF ~~ THEN REPLY #40668 /* ~Who... or what... is the Luremaster?~ */ GOTO 81
  IF ~~ THEN REPLY #40669 /* ~How do I get back?~ */ GOTO 82
  IF ~~ THEN REPLY #40670 /* ~Who is Maluradek?~ */ GOTO 83
  IF ~  Global("Know_Vexing","GLOBAL",1)
!Global("Know_Truename","GLOBAL",1)
OR(2)
PartyHasItem("vexed")
PartyHasItem("vexed2")
~ THEN REPLY #25298 /* ~What is the true name of the demon that calls himself Vexing Thoughts?~ */ DO ~SetGlobal("Know_Truename","GLOBAL",1)
~ GOTO 84
  IF ~  PartyHasItem("lxbowbm")
~ THEN REPLY #40541 /* ~Can you tell me more about Bren Muller?~ */ DO ~TransformItem("lxbowbm","cdxbowbm")
~ GOTO 85
  IF ~~ THEN REPLY #25129 /* ~I have no questions for you at this time.~ */ GOTO 87
END

IF ~~ THEN BEGIN 79 // from: 78.0
  SAY #40671 /* ~Anauroch. Big desert in the north. Be sure to keep sand out of your undies, oh yes.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 80 // from: 78.1
  SAY #40672 /* ~Hobart just servant, like me.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 81 // from: 78.2
  SAY #40673 /* ~Doomed by a fraud and a coward. Looking for release from his curse.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 82 // from: 78.3
  SAY #40674 /* ~You hero right? Do hero stuff. Solve riddles, right wrongs, fight monsters.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 83 // from: 78.4
  SAY #40675 /* ~Old king of the castle, slayer of bards and dragons. Had a screw loose or three.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 84 // from: 78.5
  SAY #40676 /* ~Name is Chalimandren. You need to send an invitation? I have address too.~ */
  IF ~~ THEN DO ~StartCutScene("cdvexcut")
~ EXIT
END

IF ~~ THEN BEGIN 85 // from: 78.6
  SAY #40677 /* ~Ooh, this a question about shinies? Crossbow is shiny indeed.~ */
  IF ~~ THEN GOTO 86
END

IF ~~ THEN BEGIN 86 // from: 85.0
  SAY #40678 /* ~The crossbow now has a new ability. Enjoy!~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 87 // from: 78.7
  SAY #40679 /* ~Oh, OK. I go now. Bye bye!~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 88 // from: 16.8
  SAY #40644 /* ~He is deceptive and powerful. The name is Chalimandren.~ */
  IF ~~ THEN DO ~StartCutScene("cdvexcut")
~ EXIT
END

IF ~~ THEN BEGIN 89 // from: 26.10
  SAY #40645 /* ~Our records indicate the appellation of "Chalimandren." Question answered. Priority of work reestablished. Terminating communication.~ */
  IF ~~ THEN DO ~StartCutScene("cdvexcut")
~ EXIT
END

IF ~~ THEN BEGIN 90 // from: 45.5
  SAY #40646 /* ~Chalimandren his name true is. Tricks full of that one.~ */
  IF ~~ THEN DO ~StartCutScene("cdvexcut")
~ EXIT
END

IF ~~ THEN BEGIN 91 // from: 51.6
  SAY #40647 /* ~His true name is Chalimandren. We leave you now.~ */
  IF ~~ THEN DO ~StartCutScene("cdvexcut")
~ EXIT
END

IF ~~ THEN BEGIN 92 // from: 57.9
  SAY #40648 /* ~The fool toys with mortals still? His name is Chalimandren.~ */
  IF ~~ THEN DO ~StartCutScene("cdvexcut")
~ EXIT
END

IF ~~ THEN BEGIN 93 // from: 69.7
  SAY #25306 /* ~His name! His name... it is! It is Chalimandren! Fear his deception and ire! Yes!~ */
  IF ~~ THEN DO ~StartCutScene("cdvexcut")
~ EXIT
END

IF ~~ THEN BEGIN 94 // from: 16.9
  SAY #40649 /* ~The dead know Bren Muller, scholar and mage. But what you seek is information about his crossbow.~ */
  IF ~~ THEN GOTO 95
END

IF ~~ THEN BEGIN 95 // from: 94.0
  SAY #40650 /* ~For short periods, the crossbow's accuracy can be greatly enhanced.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 96 // from: 26.11
  SAY #40651 /* ~Appellation "Bren Muller" located in records. Indicated as planewalker, scholar, and mage, little else of note.~ */
  IF ~~ THEN GOTO 97
END

IF ~~ THEN BEGIN 97 // from: 96.0
  SAY #40652 /* ~Hypothesis: questioner seeking information about weapon of apellation "Bren Muller".~ */
  IF ~~ THEN GOTO 98
END

IF ~~ THEN BEGIN 98 // from: 97.0
  SAY #40653 /* ~Weapon can be enhanced to be 24.98% more accurate for a period of 12.28 seconds once per 86,400 seconds. Priority of work reestablished. Terminating communication.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 99 // from: 45.6
  SAY #40654 /* ~Scholar and mage Bren Muller is. Seek crossbow about information, yes?~ */
  IF ~~ THEN GOTO 100
END

IF ~~ THEN BEGIN 100 // from: 99.0
  SAY #40655 /* ~Brief periods for accuracy increased can be.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 101 // from: 51.7
  SAY #40656 /* ~We know of Bren Muller, walker of the worlds, mage, and scholar.~ */
  IF ~~ THEN GOTO 102
END

IF ~~ THEN BEGIN 102 // from: 101.0
  SAY #40657 /* ~You seek information about his crossbow. It can be made more accurate for a brief time.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 103 // from: 57.10
  SAY #40542 /* ~Ah. You ask not for Bren Muller, but for his crossbow, yes?~ */
  IF ~~ THEN GOTO 104
END

IF ~~ THEN BEGIN 104 // from: 103.0
  SAY #40543 /* ~Bren Muller was more than a scholar, but a mage of some repute.~ */
  IF ~~ THEN GOTO 105
END

IF ~~ THEN BEGIN 105 // from: 104.0
  SAY #40544 /* ~Unusually for a mage, he relied on a crossbow. Even more unusual was his incredible accuracy.~ */
  IF ~~ THEN GOTO 106
END

IF ~~ THEN BEGIN 106 // from: 105.0
  SAY #40545 /* ~It is believed that he took great pains to build and enchant his crossbow to maximize his accuracy.~ */
  IF ~~ THEN GOTO 107
END

IF ~~ THEN BEGIN 107 // from: 106.0
  SAY #40546 /* ~Not only is it unusually accurate, but it can be boosted even further for a short period of time.~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END

IF ~~ THEN BEGIN 108 // from: 69.8
  SAY #40658 /* ~Bren Muller, yes! Mage! Scholar! You have his crossbow! Yes!~ */
  IF ~~ THEN GOTO 109
END

IF ~~ THEN BEGIN 109 // from: 108.0
  SAY #40659 /* ~More accurate! Briefly! Yes! Yes!~ */
  IF ~~ THEN DO ~StartCutScene("gnDstSlf")
~ EXIT
END
