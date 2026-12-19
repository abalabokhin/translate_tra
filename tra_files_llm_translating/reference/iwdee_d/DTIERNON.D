// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DTIERNON.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DTIERNON~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #8 /* Triggers after states #: 34 36 12 58 52 62 69 68 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #24336 /* ~Be thinkin' to creep up on a blind old dwarf, are ye? Don't think I don't know ye're there—I can hear ye breathing, so speak up.~ */
  IF ~  GlobalLT("Emmerich_Quest","GLOBAL",3)
Global("SPRITE_IS_DEADEmmerich","GLOBAL",0)
~ THEN REPLY #1428 /* ~Who are you?~ */ DO ~SetGlobal("Know_Tiernon","GLOBAL",1)
SetGlobal("Body_Count","GLOBAL",3)
~ GOTO 1
  IF ~  GlobalLT("Emmerich_Quest","GLOBAL",3)
Global("SPRITE_IS_DEADEmmerich","GLOBAL",1)
~ THEN REPLY #1428 /* ~Who are you?~ */ DO ~SetGlobal("Know_Tiernon","GLOBAL",1)
~ GOTO 1
  IF ~  Global("Emmerich_Quest","GLOBAL",3)
~ THEN REPLY #1428 /* ~Who are you?~ */ DO ~SetGlobal("Know_Tiernon","GLOBAL",1)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2 35.2
  SAY #24338 /* ~I be Tiernon, of the Clan Hearthstone. Who be ye?~ */
  IF ~  Class(LastTalkedToBy,BARD_ALL)
~ THEN REPLY #24339 /* ~Wait a moment... Tiernon Denthelm, the famous dwarven weaponsmith?~ */ DO ~SetGlobal("Tiernon_Rep","GLOBAL",1)
~ GOTO 47
  IF ~  Race(LastTalkedToBy,DWARF)
~ THEN REPLY #24340 /* ~Tiernon? Tales from the Hearthstone Clan said you'd vanished. What are you doing in this glacier?~ */ DO ~AddXP2DA("Level_8_Easy")
DisplayStringNoNameDlg(Myself,18517)
SetGlobal("Tiernon_Rep","GLOBAL",1)
AddJournalEntry(23537,INFO)
~ GOTO 49
  IF ~  Race(LastTalkedToBy,DWARF)
~ THEN REPLY #24341 /* ~I thought the Hearthstone Clan had settled near the Sunset Mountains.~ */ DO ~AddXP2DA("Level_8_Easy")
DisplayStringNoNameDlg(Myself,18517)
SetGlobal("Tiernon_Rep","GLOBAL",1)
AddJournalEntry(23537,INFO)
~ GOTO 49
  IF ~~ THEN REPLY #514 /* ~Travelers, in search of the Seer of these caves. Have you seen her?~ */ GOTO 2
  IF ~~ THEN REPLY #24343 /* ~What happened to your eyes?~ */ GOTO 63
END

IF ~~ THEN BEGIN 2 // from: 1.3 49.0 63.0
  SAY #24344 /* ~Have ye come to harm her? If ye have, ye'll be gettin' no help from me. Get ye gone an' trouble us no more.~ */
  IF ~  !Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #24345 /* ~We have no desire to harm her; we came in search of information.~ */ GOTO 3
  IF ~  Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #24346 /* ~We will not harm her unless she forces our hand, dwarf. We have come for information, nothing more.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.1
  SAY #24347 /* ~Hmn. Yer words ring true to me ears, but I trust not a face I can't see—an' she don't want to speak to ye anyway, so there's little help to be had.~ */
  IF ~~ THEN REPLY #24348 /* ~Why doesn't she want to see us?~ */ GOTO 4
  IF ~~ THEN REPLY #24349 /* ~We have to see her, whether she desires the meeting or not, dwarf. Now tell me where she is hiding.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0 3.1
  SAY #24350 /* ~Ye're *why* she's hiding here, stranger. She told me ye'd come... an' ye'd be carrying her death with ye.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #24351 /* ~She's been afraid o' yer visit for a ten-year or more, so much so she won't step outside her cave. It's been all I can do to get her to eat.~ */
  IF ~~ THEN REPLY #24352 /* ~Why would we kill her?~ */ GOTO 6
  IF ~~ THEN REPLY #24353 /* ~We have no reason to kill the Seer, dwarf.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0 5.1
  SAY #24354 /* ~I can't see yer face, stranger, much less read yer heart. Ye could have a score o' reasons.~ */
  IF ~~ THEN REPLY #24355 /* ~If the Seer predicted our coming, she must have surely predicted we would speak to her.~ */ GOTO 7
  IF ~~ THEN REPLY #24356 /* ~If we had come to kill the Seer, then surely we would have killed anyone else in our way... like a blind dwarf, perhaps?~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0 6.1
  SAY #24357 /* ~Hmnn. I see yer point, stranger. All right then, I'll help ye—but if ye bring any harm to her, ye'll answer to me.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #24358 /* ~She's sealed herself within a chamber below, an' the door's a special one, one o' me own making. There's no way to open it unless ye know how to *look* at it.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #24359 /* ~Ye need to see the reflection o' the door in a mirror, then ye'll see the workings of it. A finely crafted thing it is, make no mistake.~ */
  IF ~~ THEN REPLY #24360 /* ~Where do we get a mirror?~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #24361 /* ~I can craft ye one, but I'll need yer help with it—there are times I need a spare set o' eyes to finish a piece.~ */
  IF ~~ THEN REPLY #24362 /* ~All right, then. Where do we begin?~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #24363 /* ~That's the spirit! Now, go to the table an' grab the two smallest o' the three chisels ye see, then...~ */
  IF ~~ THEN DO ~SetGlobal("Tiernon_Cut_Scene","GLOBAL",1)
StartCutSceneMode()
StartCutScene("scMirCut")
AddJournalEntry(23540,QUEST)
~ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 58 52 62 69 68 even though they appear after this state */
~  Global("Tiernon_Cut_Scene","GLOBAL",1)
~ THEN BEGIN 12 // from:
  SAY #24364 /* ~There ye be—that'll serve ye as a key to see her, if ye're determined to. Now get along with ye, an' watch yerself in these caves.~ */
  IF ~~ THEN REPLY #24365 /* ~Tiernon... what are you doing here?~ */ DO ~SetGlobal("Tiernon_Cut_Scene","GLOBAL",2)
~ GOTO 18
  IF ~~ THEN REPLY #24343 /* ~What happened to your eyes?~ */ DO ~SetGlobal("Tiernon_Cut_Scene","GLOBAL",2)
~ GOTO 14
  IF ~  Global("Know_Rose","GLOBAL",1)
~ THEN REPLY #24367 /* ~So you can craft a mirror from ice... can you craft a rose?~ */ DO ~SetGlobal("Know_Rose","GLOBAL",2)
SetGlobal("Tiernon_Cut_Scene","GLOBAL",2)
~ GOTO 60
  IF ~  PartyHasItem("Dntshd1")
~ THEN REPLY #24368 /* ~Before I go, is this dented shield yours?~ */ DO ~SetGlobal("Tiernon_Cut_Scene","GLOBAL",2)
~ GOTO 51
  IF ~~ THEN REPLY #24369 /* ~It's been a long journey, Tiernon. Do you have any supplies?~ */ DO ~SetGlobal("Tiernon_Cut_Scene","GLOBAL",2)
~ GOTO 13
  IF ~  PartyHasItem("JhoSwd2")
~ THEN REPLY #24370 /* ~Farewell, Tiernon.~ */ DO ~SetGlobal("Tiernon_Cut_Scene","GLOBAL",2)
~ GOTO 64
  IF ~  !PartyHasItem("JhoSwd2")
~ THEN REPLY #24370 /* ~Farewell, Tiernon.~ */ DO ~SetGlobal("Tiernon_Cut_Scene","GLOBAL",2)
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 12.4 16.4 17.3 26.3 27.3 28.4 32.0 33.0 44.0 46.0 59.0 78.0
  SAY #24396 /* ~Aye... perhaps. Looking to trade, then?~ */
  IF ~~ THEN REPLY #24397 /* ~Yes. I'd like to see what you have.~ */ DO ~SetGlobal("Know_Tiernon_Store","GLOBAL",1)
StartStore("Tiernon",LastTalkedToBy)
~ EXIT
  IF ~  PartyHasItem("JhoSwd2")
~ THEN REPLY #24398 /* ~Not at this time, no. Farewell, Tiernon.~ */ GOTO 64
  IF ~  !PartyHasItem("JhoSwd2")
~ THEN REPLY #24398 /* ~Not at this time, no. Farewell, Tiernon.~ */ EXIT
END

IF ~~ THEN BEGIN 14 // from: 12.1 33.3 78.3
  SAY #24400 /* ~I came upon the Seer an' survived the meeting... me eyes did not.~ */
  IF ~~ THEN REPLY #540 /* ~What happened?~ */ DO ~SetGlobal("Know_Tiernon","GLOBAL",2)
~ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #24402 /* ~She caught me wandering the Gloomfrost, an' when I saw her, it was like I'd been frozen—an' I watched the last sight o' me life as her dagger plucked out me eyes.~ */
  IF ~~ THEN REPLY #24403 /* ~Why did she do that?~ */ GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #24404 /* ~She feared I'd go tell the rest o' me Clan that I'd seen her in the Gloomfrost. She didn't want me bringing any o' me brothers here—or anyone else.~ */
  IF ~~ THEN REPLY #24405 /* ~We'll see that she answers for her crime.~ */ GOTO 17
  IF ~~ THEN REPLY #24406 /* ~What were you doing in the Gloomfrost in the first place?~ */ GOTO 18
  IF ~  Global("Know_Rose","GLOBAL",1)
~ THEN REPLY #24367 /* ~So you can craft a mirror from ice... can you craft a rose?~ */ DO ~SetGlobal("Know_Rose","GLOBAL",2)
~ GOTO 60
  IF ~  PartyHasItem("Dntshd1")
~ THEN REPLY #24408 /* ~Is this dented shield yours?~ */ GOTO 51
  IF ~  Global("Know_Tiernon_Store","GLOBAL",0)
~ THEN REPLY #24409 /* ~Do you have any supplies, Tiernon?~ */ GOTO 13
  IF ~  Global("Know_Tiernon_Store","GLOBAL",1)
~ THEN REPLY #24410 /* ~Do you have any more supplies we might buy from you?~ */ DO ~StartStore("Tiernon",LastTalkedToBy)
~ EXIT
  IF ~  PartyHasItem("JhoSwd2")
~ THEN REPLY #24411 /* ~A sad tale. Farewell, Tiernon.~ */ GOTO 64
  IF ~  !PartyHasItem("JhoSwd2")
~ THEN REPLY #24411 /* ~A sad tale. Farewell, Tiernon.~ */ EXIT
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #24413 /* ~Ye'll do no such thing. The matter's laid to rest between me an' her, an' it's none o' yer business. Ye leave avenging to me when *I* feel it necessary, hear?~ */
  IF ~~ THEN REPLY #24406 /* ~What were you doing in the Gloomfrost in the first place?~ */ GOTO 18
  IF ~  Global("Know_Rose","GLOBAL",1)
~ THEN REPLY #24367 /* ~So you can craft a mirror from ice... can you craft a rose?~ */ DO ~SetGlobal("Know_Rose","GLOBAL",2)
~ GOTO 60
  IF ~  PartyHasItem("Dntshd1")
~ THEN REPLY #24416 /* ~Very well. Is this dented shield yours?~ */ GOTO 51
  IF ~  Global("Know_Tiernon_Store","GLOBAL",0)
~ THEN REPLY #24409 /* ~Do you have any supplies, Tiernon?~ */ GOTO 13
  IF ~  Global("Know_Tiernon_Store","GLOBAL",1)
~ THEN REPLY #24410 /* ~Do you have any more supplies we might buy from you?~ */ DO ~StartStore("Tiernon",LastTalkedToBy)
~ EXIT
  IF ~  PartyHasItem("JhoSwd2")
~ THEN REPLY #24419 /* ~As you wish. Farewell, Tiernon.~ */ GOTO 64
  IF ~  !PartyHasItem("JhoSwd2")
~ THEN REPLY #24419 /* ~As you wish. Farewell, Tiernon.~ */ EXIT
END

IF ~~ THEN BEGIN 18 // from: 12.0 16.1 17.0 33.2 46.2 78.2
  SAY #24421 /* ~Ah, now, finally *there's* the question I was expecting. By asking, ye've told me more than ye know.~ */
  IF ~  !Race(LastTalkedToBy,DWARF)
~ THEN REPLY #24422 /* ~What do you mean?~ */ GOTO 19
  IF ~  Race(LastTalkedToBy,DWARF)
~ THEN REPLY #988 /* ~What do you mean?~ */ GOTO 20
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #24424 /* ~I can hear it in yer voice—ye've never felt the *call*. Me people, the dwarves, we have a special kinship with the forge.~ */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 20 // from: 18.1
  SAY #24425 /* ~I can hear it in yer voice—ye've never felt the *call*. As ye well know, our people have a special kinship with the forge.~ */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 19.0 20.0
  SAY #24426 /* ~There comes a time in our life when we feel the forge's pull, an' we are guided to craft an item o' such quality, such strength, that it takes a part of ourselves.~ */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #24427 /* ~The price is we will never forge another thing greater—it is the way of our people.~ */
  IF ~~ THEN REPLY #24428 /* ~Is this why you're here? This doesn't look like a good place to mine for metal.~ */ GOTO 23
  IF ~~ THEN REPLY #24429 /* ~And the call of the forge led you to the Gloomfrost?~ */ GOTO 23
  IF ~  PartyHasItem("JhoSwd2")
~ THEN REPLY #24430 /* ~I must take my leave. Farewell, Tiernon.~ */ GOTO 64
  IF ~  !PartyHasItem("JhoSwd2")
~ THEN REPLY #24430 /* ~I must take my leave. Farewell, Tiernon.~ */ EXIT
END

IF ~~ THEN BEGIN 23 // from: 22.0 22.1
  SAY #24432 /* ~I never felt the call of iron or steel or mithral or silver—all these things sleep beneath the earth, but in the Gloomfrost, I found the material I was to forge... ice.~ */
  IF ~~ THEN REPLY #24433 /* ~Why would you forge ice into a weapon?~ */ GOTO 24
  IF ~~ THEN REPLY #24434 /* ~And that will give it power? Ice seems too fragile.~ */ GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.0 23.1
  SAY #24435 /* ~Ice—it is water, sky, stone, all in one. It will be like forging the howling wind, the cold o' winter, an' the sky itself into a weapon.~ */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #24436 /* ~Can ye feel the chill? It's the ice o' the Gloomfrost, askin' to be worked, *needing* to be worked, slowly, carefully, with pick an' chisel, with a slow flame an' a craftsman's blade.~ */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #24437 /* ~An' so that's why I came here—bringing me forge an' all me tools.~ */
  IF ~  Global("Made_Tiernon_Weapon","GLOBAL",0)
~ THEN REPLY #24438 /* ~What did you make?~ */ GOTO 27
  IF ~  Global("Know_Rose","GLOBAL",1)
~ THEN REPLY #24439 /* ~So you shape weapons from ice... can you make a rose?~ */ DO ~SetGlobal("Know_Rose","GLOBAL",2)
~ GOTO 60
  IF ~  PartyHasItem("Dntshd1")
~ THEN REPLY #24440 /* ~Is this dented shield yours?~ */ GOTO 51
  IF ~  Global("Know_Tiernon_Store","GLOBAL",0)
~ THEN REPLY #24409 /* ~Do you have any supplies, Tiernon?~ */ GOTO 13
  IF ~  Global("Know_Tiernon_Store","GLOBAL",1)
~ THEN REPLY #24410 /* ~Do you have any more supplies we might buy from you?~ */ DO ~StartStore("Tiernon",LastTalkedToBy)
~ EXIT
  IF ~  PartyHasItem("JhoSwd2")
~ THEN REPLY #24430 /* ~I must take my leave. Farewell, Tiernon.~ */ GOTO 64
  IF ~  !PartyHasItem("JhoSwd2")
~ THEN REPLY #24430 /* ~I must take my leave. Farewell, Tiernon.~ */ EXIT
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #24445 /* ~That's the bite o' the iron, stranger—without me eyes, I can't fully see me work, so I labor here, with two hands an' nothing to work on.~ */
  IF ~~ THEN REPLY #24446 /* ~I could guide your hands, if you want.~ */ GOTO 28
  IF ~  Global("Know_Rose","GLOBAL",1)
~ THEN REPLY #24447 /* ~If I guided you, could you make a rose?~ */ DO ~SetGlobal("Know_Rose","GLOBAL",2)
~ GOTO 60
  IF ~  PartyHasItem("Dntshd1")
~ THEN REPLY #24408 /* ~Is this dented shield yours?~ */ GOTO 51
  IF ~  Global("Know_Tiernon_Store","GLOBAL",0)
~ THEN REPLY #24409 /* ~Do you have any supplies, Tiernon?~ */ GOTO 13
  IF ~  Global("Know_Tiernon_Store","GLOBAL",1)
~ THEN REPLY #24410 /* ~Do you have any more supplies we might buy from you?~ */ DO ~StartStore("Tiernon",LastTalkedToBy)
~ EXIT
  IF ~  PartyHasItem("JhoSwd2")
~ THEN REPLY #24430 /* ~I must take my leave. Farewell, Tiernon.~ */ GOTO 64
  IF ~  !PartyHasItem("JhoSwd2")
~ THEN REPLY #24430 /* ~I must take my leave. Farewell, Tiernon.~ */ EXIT
END

IF ~~ THEN BEGIN 28 // from: 27.0
  SAY #24453 /* ~Pah! Ye know not what ye say—if ye were present, a bit o' ye'd go into the making as well, an' a strange thing that'd be.~ */
  IF ~~ THEN REPLY #24454 /* ~I'm willing to risk it... if you are.~ */ GOTO 29
  IF ~~ THEN REPLY #24455 /* ~Is it better than ignoring the call until the time passes you by?~ */ GOTO 29
  IF ~  Global("Know_Rose","GLOBAL",1)
~ THEN REPLY #24456 /* ~If I guided you, could you make a rose?~ */ DO ~SetGlobal("Know_Rose","GLOBAL",2)
~ GOTO 60
  IF ~  PartyHasItem("Dntshd1")
~ THEN REPLY #24457 /* ~Never mind, then. Is this dented shield yours?~ */ GOTO 51
  IF ~  Global("Know_Tiernon_Store","GLOBAL",0)
~ THEN REPLY #24409 /* ~Do you have any supplies, Tiernon?~ */ GOTO 13
  IF ~  Global("Know_Tiernon_Store","GLOBAL",1)
~ THEN REPLY #24410 /* ~Do you have any more supplies we might buy from you?~ */ DO ~StartStore("Tiernon",LastTalkedToBy)
~ EXIT
  IF ~  PartyHasItem("JhoSwd2")
~ THEN REPLY #24430 /* ~I must take my leave. Farewell, Tiernon.~ */ GOTO 64
  IF ~  !PartyHasItem("JhoSwd2")
~ THEN REPLY #24430 /* ~I must take my leave. Farewell, Tiernon.~ */ EXIT
END

IF ~~ THEN BEGIN 29 // from: 28.0 28.1
  SAY #24462 /* ~Aye, well... hmmm... Pah! Let's be about this, with no more beard-chewing on me part!~ */
  IF ~~ THEN REPLY #26665 /* ~Very well. What do we do?~ */ GOTO 65
END

IF WEIGHT #9 /* Triggers after states #: 34 36 58 52 62 69 68 even though they appear after this state */
~  Global("Made_Tiernon_Weapon","GLOBAL",1)
~ THEN BEGIN 30 // from:
  SAY #24463 /* ~By Moradin's breath, it's finished, an' what a piece it is! Ye've done me proud—I can hear it wailing for its wielder from here. Take it, friend, it's yours now.~ */
  IF ~  Global("Set_Tiernon_Weapon","GLOBAL",1)
~ THEN REPLY #24464 /* ~Excellent. Hand it over.~ */ DO ~GiveItemCreate("BloodGF",LastTalkedToBy,1,1,1)
~ GOTO 32
  IF ~  Global("Set_Tiernon_Weapon","GLOBAL",2)
~ THEN REPLY #24464 /* ~Excellent. Hand it over.~ */ DO ~GiveItemCreate("TalonGF",LastTalkedToBy,1,1,1)
~ GOTO 32
  IF ~  Global("Set_Tiernon_Weapon","GLOBAL",3)
~ THEN REPLY #24464 /* ~Excellent. Hand it over.~ */ DO ~GiveItemCreate("HandGF",LastTalkedToBy,1,1,1)
~ GOTO 32
  IF ~  Global("Set_Tiernon_Weapon","GLOBAL",4)
~ THEN REPLY #24464 /* ~Excellent. Hand it over.~ */ DO ~GiveItemCreate("KissGF",LastTalkedToBy,1,1,1)
~ GOTO 32
  IF ~  Global("Set_Tiernon_Weapon","GLOBAL",5)
~ THEN REPLY #24464 /* ~Excellent. Hand it over.~ */ DO ~GiveItemCreate("FistGF",LastTalkedToBy,1,1,1)
~ GOTO 32
  IF ~  Global("Set_Tiernon_Weapon","GLOBAL",6)
~ THEN REPLY #24464 /* ~Excellent. Hand it over.~ */ DO ~GiveItemCreate("FangGF",LastTalkedToBy,1,1,1)
~ GOTO 32
  IF ~  Global("Set_Tiernon_Weapon","GLOBAL",7)
~ THEN REPLY #24464 /* ~Excellent. Hand it over.~ */ DO ~GiveItemCreate("TongGF",LastTalkedToBy,1,1,1)
~ GOTO 32
  IF ~~ THEN REPLY #24473 /* ~Don't you want it?~ */ GOTO 31
  IF ~~ THEN REPLY #24474 /* ~I couldn't, Tiernon. It's yours—you keep it.~ */ GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 30.7 30.8
  SAY #24475 /* ~So it can lie in this godsforsaken glacier in the hands of a blind dwarf too old to use it? Nay, take it.~ */
  IF ~  Global("Set_Tiernon_Weapon","GLOBAL",1)
~ THEN REPLY #24476 /* ~All right, then.~ */ DO ~GiveItemCreate("BloodGF",LastTalkedToBy,1,1,1)
~ GOTO 32
  IF ~  Global("Set_Tiernon_Weapon","GLOBAL",2)
~ THEN REPLY #24476 /* ~All right, then.~ */ DO ~GiveItemCreate("TalonGF",LastTalkedToBy,1,1,1)
~ GOTO 32
  IF ~  Global("Set_Tiernon_Weapon","GLOBAL",3)
~ THEN REPLY #24476 /* ~All right, then.~ */ DO ~GiveItemCreate("HandGF",LastTalkedToBy,1,1,1)
~ GOTO 32
  IF ~  Global("Set_Tiernon_Weapon","GLOBAL",4)
~ THEN REPLY #24476 /* ~All right, then.~ */ DO ~GiveItemCreate("KissGF",LastTalkedToBy,1,1,1)
~ GOTO 32
  IF ~  Global("Set_Tiernon_Weapon","GLOBAL",5)
~ THEN REPLY #24476 /* ~All right, then.~ */ DO ~GiveItemCreate("FistGF",LastTalkedToBy,1,1,1)
~ GOTO 32
  IF ~  Global("Set_Tiernon_Weapon","GLOBAL",6)
~ THEN REPLY #24476 /* ~All right, then.~ */ DO ~GiveItemCreate("FangGF",LastTalkedToBy,1,1,1)
~ GOTO 32
  IF ~  Global("Set_Tiernon_Weapon","GLOBAL",7)
~ THEN REPLY #24476 /* ~All right, then.~ */ DO ~GiveItemCreate("TongGF",LastTalkedToBy,1,1,1)
~ GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 30.0 30.1 30.2 30.3 30.4 30.5 30.6 31.0 31.1 31.2 31.3 31.4 31.5 31.6
  SAY #24485 /* ~Use it with me good graces, friend—I might be catchin' some shut-eye soon; working that ice mined the strength out o' me.~ */
  IF ~  Global("Know_Tiernon_Store","GLOBAL",0)
~ THEN REPLY #24486 /* ~Before you go rest, do you have any supplies?~ */ DO ~SetGlobal("Made_Tiernon_Weapon","GLOBAL",2)
~ GOTO 13
  IF ~  Global("Know_Tiernon_Store","GLOBAL",1)
~ THEN REPLY #24487 /* ~Before you rest, do you have any more supplies we might buy from you?~ */ DO ~SetGlobal("Made_Tiernon_Weapon","GLOBAL",2)
StartStore("Tiernon",LastTalkedToBy)
~ EXIT
  IF ~  PartyHasItem("JhoSwd2")
~ THEN REPLY #24488 /* ~All right, then. Rest well, Tiernon.~ */ DO ~SetGlobal("Made_Tiernon_Weapon","GLOBAL",2)
~ GOTO 64
  IF ~  !PartyHasItem("JhoSwd2")
~ THEN REPLY #24488 /* ~All right, then. Rest well, Tiernon.~ */ DO ~SetGlobal("Made_Tiernon_Weapon","GLOBAL",2)
~ EXIT
END

IF WEIGHT #10 /* Triggers after states #: 34 36 58 52 62 69 68 even though they appear after this state */
~  NumTimesTalkedToGT(0)
~ THEN BEGIN 33 // from:
  SAY #24490 /* ~I can hear ye tramping around like a giant in a cave of icicles, stranger—what ye be wantin' now?~ */
  IF ~  Global("Know_Tiernon_Store","GLOBAL",0)
~ THEN REPLY #24409 /* ~Do you have any supplies, Tiernon?~ */ GOTO 13
  IF ~  Global("Know_Tiernon_Store","GLOBAL",1)
~ THEN REPLY #24410 /* ~Do you have any more supplies we might buy from you?~ */ DO ~StartStore("Tiernon",LastTalkedToBy)
~ EXIT
  IF ~  Global("Made_Tiernon_Weapon","GLOBAL",0)
~ THEN REPLY #24493 /* ~What are you doing here in the Gloomfrost?~ */ GOTO 18
  IF ~~ THEN REPLY #24343 /* ~What happened to your eyes?~ */ GOTO 14
  IF ~  Global("Tiernon_Rep","GLOBAL",0)
Class(LastTalkedToBy,BARD_ALL)
~ THEN REPLY #24494 /* ~Are you Tiernon Denthelm, the famed dwarven weaponsmith?~ */ DO ~SetGlobal("Tiernon_Rep","GLOBAL",1)
~ GOTO 47
  IF ~  Global("Tiernon_Rep","GLOBAL",0)
Race(LastTalkedToBy,DWARF)
~ THEN REPLY #24495 /* ~Tiernon, you're a member of the Hearthstone Clan, aren't you?~ */ DO ~SetGlobal("Tiernon_Rep","GLOBAL",1)
~ GOTO 50
  IF ~  Global("Know_Rose","GLOBAL",1)
~ THEN REPLY #24496 /* ~You made a mirror from ice... could you make a rose?~ */ DO ~SetGlobal("Know_Rose","GLOBAL",2)
~ GOTO 60
  IF ~  PartyHasItem("Dntshd1")
~ THEN REPLY #24408 /* ~Is this dented shield yours?~ */ GOTO 51
  IF ~  CheckStatGT(LastTalkedToBy,14,INT)
Global("Mirror_Tiernon","GLOBAL",0)
GlobalGT("Found_Seer","GLOBAL",0)
~ THEN REPLY #24498 /* ~I've been thinking. When you gave me the mirror to the Seer's cave, you said I'd need to see the door's reflection in it to open it... but you're blind, which means it wouldn't work for you.~ */ GOTO 38
  IF ~  CheckStatGT(LastTalkedToBy,14,WIS)
CheckStatLT(LastTalkedToBy,15,INT)
Global("Mirror_Tiernon","GLOBAL",0)
GlobalGT("Found_Seer","GLOBAL",0)
~ THEN REPLY #24498 /* ~I've been thinking. When you gave me the mirror to the Seer's cave, you said I'd need to see the door's reflection in it to open it... but you're blind, which means it wouldn't work for you.~ */ GOTO 38
  IF ~  PartyHasItem("young")
Global("CDYoung","GLOBAL",0)
~ THEN REPLY #40559 /* ~Do you know anything about the Young Rage axe?~ */ DO ~SetGlobal("CDYoung","GLOBAL",1)
~ GOTO 71
  IF ~  PartyHasItem("young")
Global("CDYoung","GLOBAL",1)
~ THEN REPLY #40572 /* ~What were you saying about the Young Rage axe again?~ */ GOTO 73
  IF ~  PartyHasItem("young")
Global("CDYoung","GLOBAL",4)
~ THEN REPLY #40573 /* ~What do I need to do with Young Rage again?~ */ GOTO 72
  IF ~  PartyHasItem("JhoSwd2")
~ THEN REPLY #24500 /* ~Just checking on you, Tiernon. Farewell.~ */ GOTO 64
  IF ~  PartyHasItem("JhoSwd2")
~ THEN REPLY #24500 /* ~Just checking on you, Tiernon. Farewell.~ */ EXIT
END

IF WEIGHT #7 /* Triggers after states #: 36 58 52 62 69 68 even though they appear after this state */
~  PartyHasItem("Tiernon")
Global("Tiernon_Thief","GLOBAL",0)
~ THEN BEGIN 34 // from:
  SAY #24502 /* ~So the thief finally gathers the courage to speak to the blind ol' dwarf? A brave one, ye are.~ */
  IF ~~ THEN REPLY #18856 /* ~What?~ */ DO ~SetGlobal("Tiernon_Thief","GLOBAL",1)
~ GOTO 35
END

IF ~~ THEN BEGIN 35 // from: 34.0
  SAY #24504 /* ~Did ye think I didn't feel ye liftin' that little trinket from me pocket? If it means so much to ye, then keep it. Ye could have just asked for it, if ye'd wanted it so fierce.~ */
  IF ~  GlobalGT("Know_Tiernon","GLOBAL",0)
~ THEN REPLY #24505 /* ~Uh... so I *can* keep the stone?~ */ GOTO 46
  IF ~  GlobalGT("Know_Tiernon","GLOBAL",0)
~ THEN REPLY #24506 /* ~Then I trust you will allow me to keep the stone and do with it as I will, dwarf.~ */ GOTO 46
  IF ~  Global("Know_Tiernon","GLOBAL",0)
~ THEN REPLY #1428 /* ~Who are you?~ */ DO ~SetGlobal("Know_Tiernon","GLOBAL",1)
~ GOTO 1
END

IF WEIGHT #6 /* Triggers after states #: 58 52 62 69 68 even though they appear after this state */
~  Global("SPRITE_IS_DEADSeer","GLOBAL",1)
Global("Seer_Death_OK","GLOBAL",0)
~ THEN BEGIN 36 // from:
  SAY #24508 /* ~I warned ye. I warned *twice*, I did, an' ye *still* killed her. Prepare yerself, ye filthy hound—ye an' I have a reckoning, we do.~ */
  IF ~~ THEN REPLY #24509 /* ~Then you shall die as easily as the Seer did, dwarf.~ */ DO ~Enemy()
~ EXIT
  IF ~~ THEN REPLY #24510 /* ~She deserved to die for what she did to you, Tiernon. We were only acting in your name.~ */ GOTO 37
END

IF ~~ THEN BEGIN 37 // from: 36.1
  SAY #24511 /* ~*I* act in *me* name, stranger. No one else acts for me, there was no cause, an' ye had no right. Now ye'll pay the price for what ye did.~ */
  IF ~~ THEN REPLY #24509 /* ~Then you shall die as easily as the Seer did, dwarf.~ */ DO ~Enemy()
~ EXIT
  IF ~~ THEN REPLY #24513 /* ~So be it, Tiernon.~ */ DO ~Enemy()
~ EXIT
  IF ~~ THEN REPLY #24514 /* ~Tiernon, wait! Let me expl—~ */ DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 38 // from: 33.8 33.9 78.8 78.9
  SAY #24515 /* ~Well, aren't ye the sharpest axe on the rack? Heh.~ */
  IF ~~ THEN REPLY #24516 /* ~So how do you visit the Seer without seeing?~ */ GOTO 39
END

IF ~~ THEN BEGIN 39 // from: 38.0
  SAY #24517 /* ~I know me own works, I do. The door will open for me, mirror or no—the mirror was for ye, an' for her.~ */
  IF ~~ THEN REPLY #2757 /* ~Why?~ */ GOTO 40
END

IF ~~ THEN BEGIN 40 // from: 39.0
  SAY #24519 /* ~I don't know. She said I'd need to make a mirror for ye, an' I had to make it in yer presence. I... hmm.~ */
  IF ~~ THEN REPLY #24520 /* ~What is it?~ */ GOTO 41
END

IF ~~ THEN BEGIN 41 // from: 40.0
  SAY #24521 /* ~Might be she wanted to trick ye into seein' yerself in it. Maybe that was important to her, to ye... an' maybe whoever ye're going to share that mirror with.~ */
  IF ~~ THEN GOTO 42
END

IF ~~ THEN BEGIN 42 // from: 41.0
  SAY #24522 /* ~But I couldn't tell ye true, stranger. The Seer be the one with the knowing, not I.~ */
  IF ~  PartyHasItem("Mirror")
~ THEN REPLY #24523 /* ~I'm sure you let on more than you know, Tiernon. So out with it: What else can this mirror do?~ */ DO ~SetGlobal("Mirror_Tiernon","GLOBAL",1)
~ GOTO 43
  IF ~  !PartyHasItem("Mirror")
~ THEN REPLY #24524 /* ~I'm sure you let on more than you know, Tiernon. So out with it: What else can the mirror do?~ */ GOTO 44
END

IF ~~ THEN BEGIN 43 // from: 42.0
  SAY #24525 /* ~Heh. Like a winter wolf on a tundra rabbit about this, are ye? All right, let me show ye a trick with it—hand me that serpent twine cord from the table.~ */
  IF ~~ THEN REPLY #24526 /* ~All right. Here you are.~ */ DO ~TakePartyItem("Mirror")
DestroyItem("Mirror")
GiveItemCreate("Mirror2",LastTalkedToBy,1,1,1)
~ GOTO 45
END

IF ~~ THEN BEGIN 44 // from: 42.1
  SAY #24527 /* ~Heh. Like a winter wolf on a tundra rabbit about this, are ye? Bring the mirror to me, an' maybe I'll show ye.~ */
  IF ~  Global("Know_Tiernon_Store","GLOBAL",0)
~ THEN REPLY #24409 /* ~Do you have any supplies, Tiernon?~ */ GOTO 13
  IF ~  Global("Know_Tiernon_Store","GLOBAL",1)
~ THEN REPLY #24410 /* ~Do you have any more supplies we might buy from you?~ */ DO ~StartStore("Tiernon",LastTalkedToBy)
~ EXIT
  IF ~  PartyHasItem("JhoSwd2")
~ THEN REPLY #24530 /* ~All right, I will. Farewell.~ */ GOTO 64
  IF ~  !PartyHasItem("JhoSwd2")
~ THEN REPLY #24530 /* ~All right, I will. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 45 // from: 43.0
  SAY #24532 /* ~Now loop it through the nicks there, tap it on the corners... an' ye'll find it a charm worth its weight in mithral. Good enough for ye?~ */
  IF ~~ THEN REPLY #24533 /* ~Quite. Thanks, Tiernon.~ */ GOTO 46
  IF ~~ THEN REPLY #24534 /* ~For now, Tiernon. Don't think about pulling one over on me again, all right?~ */ GOTO 46
END

IF ~~ THEN BEGIN 46 // from: 35.0 35.1 45.0 45.1 50.0 50.1 52.1 62.0 62.1
  SAY #24535 /* ~Aye... so anything *else* ye be wanting?~ */
  IF ~  Global("Know_Tiernon_Store","GLOBAL",0)
~ THEN REPLY #24409 /* ~Do you have any supplies, Tiernon?~ */ GOTO 13
  IF ~  Global("Know_Tiernon_Store","GLOBAL",1)
~ THEN REPLY #24410 /* ~Do you have any more supplies we might buy from you?~ */ DO ~StartStore("Tiernon",LastTalkedToBy)
~ EXIT
  IF ~  Global("Made_Tiernon_Weapon","GLOBAL",0)
~ THEN REPLY #24493 /* ~What are you doing here in the Gloomfrost?~ */ GOTO 18
  IF ~  Global("Tiernon_Rep","GLOBAL",0)
Class(LastTalkedToBy,BARD_ALL)
~ THEN REPLY #24494 /* ~Are you Tiernon Denthelm, the famed dwarven weaponsmith?~ */ DO ~SetGlobal("Tiernon_Rep","GLOBAL",1)
~ GOTO 47
  IF ~  Global("Tiernon_Rep","GLOBAL",0)
Race(LastTalkedToBy,DWARF)
~ THEN REPLY #24540 /* ~Tiernon, you're a member of the Hearthstone Clan, aren't you? Word is you'd vanished from their settlement down south.~ */ DO ~SetGlobal("Tiernon_Rep","GLOBAL",1)
~ GOTO 50
  IF ~  Global("Know_Rose","GLOBAL",1)
~ THEN REPLY #24541 /* ~You can make a mirror of ice... could you make a rose?~ */ DO ~SetGlobal("Know_Rose","GLOBAL",2)
~ GOTO 60
  IF ~  PartyHasItem("Dntshd1")
~ THEN REPLY #24408 /* ~Is this dented shield yours?~ */ GOTO 51
  IF ~  PartyHasItem("JhoSwd2")
~ THEN REPLY #24543 /* ~Nothing at the moment. Farewell, Tiernon.~ */ GOTO 64
  IF ~  !PartyHasItem("JhoSwd2")
~ THEN REPLY #24543 /* ~Nothing at the moment. Farewell, Tiernon.~ */ EXIT
END

IF ~~ THEN BEGIN 47 // from: 1.0 33.4 46.3 78.4
  SAY #24545 /* ~Eh... now, Denthelm isn't a name I'm fond of, stranger. Just Tiernon will do.~ */
  IF ~~ THEN REPLY #24546 /* ~Denthelm's nothing to be ashamed of. How were you to know the returning enchantment you inscribed on the throwing hammer worked unless you tr—~ */ GOTO 48
END

IF ~~ THEN BEGIN 48 // from: 47.0
  SAY #24547 /* ~At the risk o' echoing meself, stranger, just *Tiernon* will do.~ */
  IF ~  NumberOfTimesTalkedTo(1)
~ THEN REPLY #24548 /* ~But what happened to you? Your weapons are practically legendary... but your own people don't even know where you vanished to.~ */ DO ~AddXP2DA("Level_8_Easy")
DisplayStringNoNameDlg(Myself,18517)
AddJournalEntry(23538,INFO)
~ GOTO 49
  IF ~  NumTimesTalkedToGT(1)
~ THEN REPLY #24548 /* ~But what happened to you? Your weapons are practically legendary... but your own people don't even know where you vanished to.~ */ DO ~AddXP2DA("Level_8_Easy")
DisplayStringNoNameDlg(Myself,18517)
AddJournalEntry(23538,INFO)
~ GOTO 50
END

IF ~~ THEN BEGIN 49 // from: 1.1 1.2 48.0
  SAY #24550 /* ~Aye, me business here is me own, stranger. But ye've found me, ye have. If ye want, ye can tell the fellows down in the Sunset Mountains I'm well an' good, making trouble as always. Now who are ye an' what do ye want?~ */
  IF ~~ THEN REPLY #514 /* ~Travelers, in search of the Seer of these caves. Have you seen her?~ */ GOTO 2
END

IF ~~ THEN BEGIN 50 // from: 33.5 46.4 48.1 78.5
  SAY #24553 /* ~Aye, ye've found me, ye have. If ye want, ye can tell the fellows down in the Sunset Mountains I'm well an' good, making trouble as always.~ */
  IF ~  Race(LastTalkedToBy,DWARF)
~ THEN REPLY #24554 /* ~I'll let them know should I be traveling that way. They'll be pleased to hear you're still alive.~ */ DO ~AddXP2DA("Level_8_Easy")
DisplayStringNoNameDlg(Myself,18517)
AddJournalEntry(23537,INFO)
~ GOTO 46
  IF ~  !Race(LastTalkedToBy,DWARF)
~ THEN REPLY #24554 /* ~I'll let them know should I be traveling that way. They'll be pleased to hear you're still alive.~ */ GOTO 46
END

IF ~~ THEN BEGIN 51 // from: 12.3 16.3 17.2 26.2 27.2 28.3 33.7 46.6 78.7
  SAY #24555 /* ~I can't tell it by sight—let me hold it... heh. I'd almost forgotten about this little piece. The enchantment's nearly fallen asleep, though... let me see if I can wake it up...~ */
  IF ~~ THEN REPLY #24556 /* ~All right.~ */ DO ~StartCutSceneMode()
StartCutScene("scTieShl")
~ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 62 69 68 even though they appear after this state */
~  Global("Tiernon_Makes_Shield","GLOBAL",2)
~ THEN BEGIN 52 // from:
  SAY #24557 /* ~There ye are... it's breathing steady as a winter's snow now. Shouldn't be any more trouble.~ */
  IF ~  PartyHasItem("JhoSwd2")
~ THEN REPLY #24558 /* ~All right, then. I'll put it to the test soon enough.~ */ DO ~SetGlobal("Tiernon_Makes_Shield","GLOBAL",1)
~ GOTO 53
  IF ~  !PartyHasItem("JhoSwd2")
~ THEN REPLY #24559 /* ~I'll put it to the test soon enough, then.~ */ DO ~SetGlobal("Tiernon_Makes_Shield","GLOBAL",1)
~ GOTO 46
END

IF ~~ THEN BEGIN 53 // from: 52.0
  SAY #24560 /* ~Wait. Ye have something else o' mine, ye do. That sword ye're carrying, the one that looks like it's been dredged from Dinneshere. Where did ye come by it?~ */
  IF ~~ THEN REPLY #24561 /* ~Aihonen's Blade? I got it from a fisherman in Easthaven.~ */ GOTO 54
END

IF ~~ THEN BEGIN 54 // from: 53.0 64.0
  SAY #24562 /* ~Well, it wasn't meant for ye, it wasn't. Must have been some fool that gave it to ye. Its singing's off.~ */
  IF ~~ THEN REPLY #24563 /* ~"Its singing..."? Did you make this?~ */ GOTO 55
END

IF ~~ THEN BEGIN 55 // from: 54.0
  SAY #24564 /* ~Aye, long ago I may have—for some poor fool that thought he'd take all o' Faerûn on his shoulders. Pah! That damn thing's singing is making me ears bleed! Hand it over!~ */
  IF ~~ THEN REPLY #24565 /* ~Uh, all right.~ */ GOTO 56
END

IF ~~ THEN BEGIN 56 // from: 55.0
  SAY #24566 /* ~Damnable metal... wail curses at *me*, will ye?! I'll fix ye! Not me fault yer master was a thrice-damned fool, not me fault he died... now, hold still, damn blade...~ */
  IF ~~ THEN REPLY #24567 /* ~Tiernon, what are you d—?~ */ GOTO 57
END

IF ~~ THEN BEGIN 57 // from: 56.0
  SAY #24568 /* ~Ye be quiet! Give me a moment...~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("scTieSwd")
AddJournalEntry(23536,INFO)
~ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 62 69 68 even though they appear after this state */
~  Global("Tiernon_Makes_Sword","GLOBAL",2)
~ THEN BEGIN 58 // from:
  SAY #24569 /* ~Last time I give a blade a woman's temperament—there, the lass is all better now, just needed a little comforting hand to smooth out the rough edges. Keep her close, an' she'll watch out for ye.~ */
  IF ~~ THEN REPLY #24570 /* ~Thanks, Tiernon. I'll wield this blade with honor.~ */ DO ~SetGlobal("Tiernon_Makes_Sword","GLOBAL",1)
~ GOTO 59
END

IF ~~ THEN BEGIN 59 // from: 58.0
  SAY #24571 /* ~That's what I'm afraid of, stranger—that's what the last one who held her did. Best ye be gone, now.~ */
  IF ~  Global("Know_Tiernon_Store","GLOBAL",0)
~ THEN REPLY #24409 /* ~Do you have any supplies, Tiernon?~ */ GOTO 13
  IF ~  Global("Know_Tiernon_Store","GLOBAL",1)
~ THEN REPLY #24410 /* ~Do you have any more supplies we might buy from you?~ */ DO ~StartStore("Tiernon",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #24574 /* ~Farewell then, Tiernon.~ */ EXIT
END

IF ~~ THEN BEGIN 60 // from: 12.2 16.2 17.1 26.1 27.1 28.2 33.6 46.5 78.6
  SAY #24575 /* ~Aye, perhaps I could... Why would ye want such a thing?~ */
  IF ~~ THEN REPLY #24576 /* ~My reasons are my own, dwarf. Can you make it or not?~ */ GOTO 61
  IF ~~ THEN REPLY #24577 /* ~I know of a man who spent his life in search of one... and it ruined him. Perhaps it is not too late for him to find it, and his life, again.~ */ GOTO 61
END

IF ~~ THEN BEGIN 61 // from: 60.0 60.1
  SAY #24578 /* ~Hmm. It'd be difficult... but a challenge, an' I'll not duck a challenge. Hand me the small block of ice from the bench, an' let yer eyes guide me hands...~ */
  IF ~~ THEN REPLY #24476 /* ~All right, then.~ */ DO ~StartCutSceneMode()
StartCutScene("scTieRos")
AddJournalEntry(23534,QUEST)
~ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 69 68 even though they appear after this state */
~  Global("Tiernon_Makes_Rose","GLOBAL",2)
~ THEN BEGIN 62 // from:
  SAY #24580 /* ~Hmph. Didn't know I had it in me. Here ye are, then. How does it look to ye?~ */
  IF ~~ THEN REPLY #24581 /* ~It's beautiful, Tiernon. It was as if it grew from the ice as you carved it.~ */ DO ~SetGlobal("Tiernon_Makes_Rose","GLOBAL",1)
~ GOTO 46
  IF ~~ THEN REPLY #24582 /* ~It will suffice. I'm sure the one I intend it for would accept anything vaguely shaped like a rose.~ */ DO ~SetGlobal("Tiernon_Makes_Rose","GLOBAL",1)
~ GOTO 46
END

IF ~~ THEN BEGIN 63 // from: 1.4
  SAY #24583 /* ~Maybe ye share yer tale o' how ye came to be here *first*, then I'll share me tales with ye. Now who be ye?~ */
  IF ~~ THEN REPLY #514 /* ~Travelers, in search of the Seer of these caves. Have you seen her?~ */ GOTO 2
END

IF ~~ THEN BEGIN 64 // from: 12.5 13.1 16.6 17.5 22.2 26.5 27.5 28.6 32.2 33.13 44.2 46.7 78.10
  SAY #24585 /* ~Wait. That sword ye're carrying, the one that looks like it's been dredged from Dinneshere. Where did ye come by it?~ */
  IF ~~ THEN REPLY #24561 /* ~Aihonen's Blade? I got it from a fisherman in Easthaven.~ */ GOTO 54
END

IF ~~ THEN BEGIN 65 // from: 29.0
  SAY #26675 /* ~Here's the most important bit—me hands'll be doing the making of it, but what I make rests on what ye see inside yer skull.~ */
  IF ~~ THEN GOTO 66
END

IF ~~ THEN BEGIN 66 // from: 65.0
  SAY #26676 /* ~Close yer eyes, and *listen* to the ice around ye... what do ye see when the black ice speaks to ye?~ */
  IF ~  Race(LastTalkedToBy,DWARF)
~ THEN REPLY #26685 /* ~A hammer, but black veins run through it—I can feel the ice within it, pounding, like a heartbeat... nay, like a dwarven drumbeat.~ */ DO ~SetGlobal("Set_Tiernon_Weapon","GLOBAL",1)
~ GOTO 67
  IF ~  Class(LastTalkedToBy,DRUID_ALL)
!Class(LastTalkedToBy,SHAMAN)
~ THEN REPLY #26686 /* ~I see a finger beckoning me to step closer—yet the finger is a wicked blade, curved and sharp, like a talon.~ */ DO ~SetGlobal("Set_Tiernon_Weapon","GLOBAL",2)
~ GOTO 67
  IF ~~ THEN REPLY #26687 /* ~My eyes see a huge sword, its edges of ice, that can freeze an opponent's breath in his throat.~ */ DO ~SetGlobal("Set_Tiernon_Weapon","GLOBAL",3)
~ GOTO 67
  IF ~~ THEN REPLY #26688 /* ~A blade like an icicle, which melts into my grip as if born there, and can kiss its opponents with its chill.~ */ DO ~SetGlobal("Set_Tiernon_Weapon","GLOBAL",4)
~ GOTO 67
  IF ~~ THEN REPLY #26689 /* ~I see the ice stretch forth its black fingers into a balled-up fist, fracturing any creature touched by it as if they were ice.~ */ DO ~SetGlobal("Set_Tiernon_Weapon","GLOBAL",5)
~ GOTO 67
  IF ~~ THEN REPLY #26690 /* ~A small black dagger, which strikes with a winter's bite, yet can make the user like the wind against magic, shielding them from harm.~ */ DO ~SetGlobal("Set_Tiernon_Weapon","GLOBAL",6)
~ GOTO 67
  IF ~~ THEN REPLY #26691 /* ~A pillar of ice, massive, like a halberd—it seems to try to speak, trying to give all of the Gloomfrost a voice.~ */ DO ~SetGlobal("Set_Tiernon_Weapon","GLOBAL",7)
~ GOTO 67
END

IF ~~ THEN BEGIN 67 // from: 66.0 66.1 66.2 66.3 66.4 66.5 66.6
  SAY #26684 /* ~Aye, yer eyes see the Gloomfrost's nature true... there's no time's to waste! Fetch me the tools from the table, an' we'll set to work!~ */
  IF ~~ THEN DO ~SetGlobal("Made_Tiernon_Weapon","GLOBAL",1)
AddXP2DA("Level_10_Average")
DisplayStringNoNameDlg(Myself,18520)
StartCutSceneMode()
StartCutScene("gnFdeDlg")
AddJournalEntry(23543,INFO)
~ EXIT
END

IF WEIGHT #0 ~  Global("CDYoung","GLOBAL",7)
~ THEN BEGIN 68 // from:
  SAY #40583 /* ~Aye, thanks for yer help with the spirits. The rage trapped in the axe has been put to rest.~ */
  IF ~~ THEN DO ~TakePartyItem("young")
DestroyItem("young")
GiveItemCreate("cdyoung",LastTalkedToBy,0,0,0)
SetGlobal("CDYoung","GLOBAL",8)
~ GOTO 78
END

IF WEIGHT #1 ~  Global("CDYoung","GLOBAL",3)
~ THEN BEGIN 69 // from:
  SAY #40570 /* ~There we go. I've done me part, now ye need to take this to Edion.~ */
  IF ~~ THEN GOTO 70
END

IF ~~ THEN BEGIN 70 // from: 69.0
  SAY #40571 /* ~This scroll explains what he has to do.~ */
  IF ~~ THEN DO ~GiveItemCreate("cdyoungn",LastTalkedToBy,0,0,0)
SetGlobal("CDYoung","GLOBAL",4)
~ GOTO 78
END

IF ~~ THEN BEGIN 71 // from: 33.10
  SAY #40560 /* ~Can't say I've heard o' it, laddie. Let me hold it for a moment.~ */
  IF ~~ THEN GOTO 73
END

IF ~~ THEN BEGIN 72 // from: 33.12
  SAY #40574 /* ~Take that note to your necromancer friend over on the Burial Isle so he can put the spirits in the axe to rest.~ */
  IF ~~ THEN GOTO 78
END

IF ~~ THEN BEGIN 73 // from: 33.11 71.0
  SAY #40561 /* ~Aye, I can feel the rage of my kin again't the one who forced them to make it.~ */
  IF ~~ THEN GOTO 74
END

IF ~~ THEN BEGIN 74 // from: 73.0
  SAY #40562 /* ~'Tis a terrible thing, but ye need more 'en me. Ye need the help of a necromancer.~ */
  IF ~  Global("Know_Edion_Wizard","GLOBAL",1)
!Dead("edion")
~ THEN REPLY #40563 /* ~Edion, over on the barbarians' burial isle, is a necromancer.~ */ DO ~SetGlobal("CDYoung","GLOBAL",2)
~ GOTO 75
  IF ~  OR(6)
Kit(Player1,MAGESCHOOL_NECROMANCER)
Kit(Player2,MAGESCHOOL_NECROMANCER)
Kit(Player3,MAGESCHOOL_NECROMANCER)
Kit(Player4,MAGESCHOOL_NECROMANCER)
Kit(Player5,MAGESCHOOL_NECROMANCER)
Kit(Player6,MAGESCHOOL_NECROMANCER)
~ THEN REPLY #40564 /* ~We have a necromancer in our party.~ */ DO ~SetGlobal("CDYoung","GLOBAL",6)
~ GOTO 77
  IF ~~ THEN REPLY #40565 /* ~If I meet one, I'll come back.~ */ GOTO 78
END

IF ~~ THEN BEGIN 75 // from: 74.0
  SAY #40567 /* ~Do ye now? Well, I can do my part. Once we're done here, take the axe to 'im.~ */
  IF ~~ THEN GOTO 76
END

IF ~~ THEN BEGIN 76 // from: 75.0
  SAY #40568 /* ~He'll need to put their spirits to rest.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("cdyoung")
~ EXIT
END

IF ~~ THEN BEGIN 77 // from: 74.1
  SAY #40569 /* ~Lend me your necromancer and let's get started.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("cdyoung")
~ EXIT
END

IF ~~ THEN BEGIN 78 // from: 68.0 70.0 72.0 74.2
  SAY #40566 /* ~Anything else ye be wantin'?~ */
  IF ~  Global("Know_Tiernon_Store","GLOBAL",0)
~ THEN REPLY #24409 /* ~Do you have any supplies, Tiernon?~ */ GOTO 13
  IF ~  Global("Know_Tiernon_Store","GLOBAL",1)
~ THEN REPLY #24410 /* ~Do you have any more supplies we might buy from you?~ */ DO ~StartStore("Tiernon",LastTalkedToBy)
~ EXIT
  IF ~  Global("Made_Tiernon_Weapon","GLOBAL",0)
~ THEN REPLY #24493 /* ~What are you doing here in the Gloomfrost?~ */ GOTO 18
  IF ~~ THEN REPLY #24343 /* ~What happened to your eyes?~ */ GOTO 14
  IF ~  Global("Tiernon_Rep","GLOBAL",0)
Class(LastTalkedToBy,BARD_ALL)
~ THEN REPLY #24494 /* ~Are you Tiernon Denthelm, the famed dwarven weaponsmith?~ */ DO ~SetGlobal("Tiernon_Rep","GLOBAL",1)
~ GOTO 47
  IF ~  Global("Tiernon_Rep","GLOBAL",0)
Race(LastTalkedToBy,DWARF)
~ THEN REPLY #24495 /* ~Tiernon, you're a member of the Hearthstone Clan, aren't you?~ */ DO ~SetGlobal("Tiernon_Rep","GLOBAL",1)
~ GOTO 50
  IF ~  Global("Know_Rose","GLOBAL",1)
~ THEN REPLY #24496 /* ~You made a mirror from ice... could you make a rose?~ */ DO ~SetGlobal("Know_Rose","GLOBAL",2)
~ GOTO 60
  IF ~  PartyHasItem("Dntshd1")
~ THEN REPLY #24408 /* ~Is this dented shield yours?~ */ GOTO 51
  IF ~  CheckStatGT(LastTalkedToBy,14,INT)
Global("Mirror_Tiernon","GLOBAL",0)
GlobalGT("Found_Seer","GLOBAL",0)
~ THEN REPLY #24498 /* ~I've been thinking. When you gave me the mirror to the Seer's cave, you said I'd need to see the door's reflection in it to open it... but you're blind, which means it wouldn't work for you.~ */ GOTO 38
  IF ~  CheckStatGT(LastTalkedToBy,14,WIS)
CheckStatLT(LastTalkedToBy,15,INT)
Global("Mirror_Tiernon","GLOBAL",0)
GlobalGT("Found_Seer","GLOBAL",0)
~ THEN REPLY #24498 /* ~I've been thinking. When you gave me the mirror to the Seer's cave, you said I'd need to see the door's reflection in it to open it... but you're blind, which means it wouldn't work for you.~ */ GOTO 38
  IF ~  PartyHasItem("JhoSwd2")
~ THEN REPLY #24500 /* ~Just checking on you, Tiernon. Farewell.~ */ GOTO 64
  IF ~  !PartyHasItem("JhoSwd2")
~ THEN REPLY #24500 /* ~Just checking on you, Tiernon. Farewell.~ */ EXIT
END
