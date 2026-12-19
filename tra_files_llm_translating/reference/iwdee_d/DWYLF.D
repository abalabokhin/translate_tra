// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DWYLF.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DWYLF~

IF ~~ THEN BEGIN 0 // from:
  SAY #23108 /* ~Enough... Your words honor me, but they are wasted on these outlanders. They know nothing of our ways and must surely find such things... tedious.~ [WYLF001] */
  IF ~~ THEN REPLY #23274 /* ~I would be honored to hear of your deeds, Wylfdene.~ */ DO ~SetGlobal("Know_Wylfdene","GLOBAL",1)
~ GOTO 1
  IF ~  Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #23275 /* ~Braggart's words do not interest me. If these are the deeds of a true warrior, then I will hear them.~ */ DO ~SetGlobal("Know_Wylfdene","GLOBAL",1)
~ GOTO 1
  IF ~~ THEN REPLY #23276 /* ~I must take my leave of you. Farewell.~ */ DO ~SetGlobal("Know_Wylfdene","GLOBAL",1)
~ GOTO 21
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #23277 /* ~Then perhaps at another time you shall. For now, however, I would know why you have come before me.~ [WYLF002] */
  IF ~~ THEN REPLY #23278 /* ~I'm a delegate from the Ten Towns. They wish to sue for peace.~ */ GOTO 2
  IF ~~ THEN REPLY #23279 /* ~Your announcer said that you are blessed and guided by the spirit of Jerrod. What did he mean by that?~ */ DO ~AddXP2DA("Level_9_Hard")
DisplayStringNoNameDlg(Myself,26704)
~ GOTO 22
  IF ~~ THEN REPLY #23276 /* ~I must take my leave of you. Farewell.~ */ GOTO 21
END

IF ~~ THEN BEGIN 2 // from: 1.0 21.0 39.0
  SAY #23281 /* ~I was not aware that our peoples were at war. Perhaps the fact that *savages* have gathered at your doorstep prompted your visit?~ [WYLF003] */
  IF ~~ THEN REPLY #23282 /* ~With respect, Wylfdene. The tribes have gathered and attacked the Ten Towns before. The people of the Ten Towns wish to avoid any future confrontation.~ */ GOTO 3
  IF ~~ THEN REPLY #23283 /* ~I don't think of your people as savages, Wylfdene.~ */ GOTO 26
  IF ~  Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #23284 /* ~The tribes have caused trouble in the past. It looks like they may be preparing to do so again.~ */ GOTO 36
  IF ~~ THEN REPLY #23276 /* ~I must take my leave of you. Farewell.~ */ GOTO 28
END

IF ~~ THEN BEGIN 3 // from: 2.0 27.0 28.0
  SAY #23286 /* ~"With respect"? An interesting word for an outlander to use. Is this the same respect shown to us when the Ten Towns stole our lands?~ [WYLF004] */
  IF ~~ THEN REPLY #23287 /* ~The Ten Towns are small and the tundra is large. Surely there is room enough for all to coexist in peace.~ */ GOTO 4
  IF ~~ THEN REPLY #23288 /* ~Perhaps, because of the nomadic nature of the tribes, they didn't know they were taking your land.~ */ GOTO 29
  IF ~~ THEN REPLY #23276 /* ~I must take my leave of you. Farewell.~ */ GOTO 30
END

IF ~~ THEN BEGIN 4 // from: 3.0 29.0 30.0 36.0
  SAY #23290 /* ~Room for all? Your *civilization* has spread across Faerûn[Fay Roon] like a plague of locusts. To the east, west, and south, the land reeks with the stench of your cities.~ [WYLF005] */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #23291 /* ~Here in the north, the land remained pure... until your people discovered the fish of the lakes. Now your pestilence strikes here as well.~ [WYLF006] */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #23292 /* ~What new discovery will lead your people even further into our lands? What other treasures will you steal from us?~ [WYLF007] */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #23293 /* ~No, there will be no room for my people here. You will press on, driving us further north, until the land ends and the cold kills us.~ [WYLF008] */
  IF ~~ THEN REPLY #23294 /* ~It is not the intention of the Ten Towns to drive your people away, Wylfdene.~ */ GOTO 8
  IF ~~ THEN REPLY #23295 /* ~You could formalize a treaty with the Ten Towns, setting limits on any future expansion.~ */ GOTO 31
  IF ~  Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #23296 /* ~The people of the Ten Towns are fishermen, Wylfdene, not warriors. They haven't the steel to drive you from your lands.~ */ GOTO 8
  IF ~~ THEN REPLY #23276 /* ~I must take my leave of you. Farewell.~ */ GOTO 32
END

IF ~~ THEN BEGIN 8 // from: 7.0 7.2 31.0 32.0
  SAY #23309 /* ~So you say, outlander, but you know nothing of what you speak. My people have already been driven far from their ancestral lands.~ [WYLF009] */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #23310 /* ~One only needs to look at a map to see the truth of my words. Our tribes once roamed freely from the Spine of the World in the south to the Endless Sea in the north.~ [WYLF010] */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #23311 /* ~Now, we cannot travel south beyond Kelvin's Cairn without your leave. Fully half of our ancestral lands are denied us.~ [WYLF011] */
  IF ~~ THEN REPLY #23312 /* ~I cannot deny your words, Wylfdene. I can only ask that our two peoples find some common ground to build a foundation of peace upon.~ */ GOTO 11
  IF ~~ THEN REPLY #23313 /* ~What if the Ten Towns were to concede some of the land back to your people?~ */ GOTO 33
  IF ~  Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #23314 /* ~That's all in the past, Wylfdene. In the here and now, the Ten Towns are worried. Deal with them and you'll come out ahead.~ */ GOTO 37
  IF ~~ THEN REPLY #23276 /* ~I must take my leave of you. Farewell.~ */ GOTO 34
END

IF ~~ THEN BEGIN 11 // from: 10.0 33.0 34.0 37.0
  SAY #23316 /* ~Well said, outlander. So what common ground should we build this foundation upon?~ [WYLF012] */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #23317 /* ~Would trade suffice? No, we are a simple people with nothing that you would find of value.~ [WYLF013] */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #23318 /* ~Cultural ties perhaps? No, we are nomadic in nature and cannot abide the confining cities in which you thrive.~ [WYLF014] */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #23319 /* ~Spiritually? No, even now our most holy site, Jerrod's Stone, is denied to us, sealed away beneath an outlander temple.~ [WYLF015] */
  IF ~~ THEN REPLY #23321 /* ~Outlander temple? Jerrod's Stone lies beneath the temple of Tempus. Is he not your deity as well?~ */ GOTO 15
  IF ~~ THEN REPLY #23322 /* ~Jerrod's Stone has been sealed away for its own protection.~ */ GOTO 35
END

IF ~~ THEN BEGIN 15 // from: 14.0 35.0
  SAY #23324 /* ~We worship Tempos[Tem Pos as in posse], not Tempus[Tem Pus as in puss]. Your people have even gone so far as to change His name and deny us even that small link.~ [WYLF016] */
  IF ~  !Kit(LastTalkedToBy,OHTEMPUS)
~ THEN REPLY #23327 /* ~It's only a name, Wylfdene. He's still the same god, and He is still revered by both peoples.~ */ GOTO 16
  IF ~  Kit(LastTalkedToBy,OHTEMPUS)
~ THEN REPLY #40804 /* ~My faith in Tempus is the same as yours, regardless of what we choose to call Him.~ */ GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0 15.1
  SAY #23328 /* ~So you feel names and titles have no value, outlander? To us, a name defines us as a people, and carries with it honor and respect—yet you would dare to make light of it, even when a god's name is concerned? You insult us.~ [WYLF017] */
  IF ~~ THEN REPLY #23329 /* ~Wylfdene, I've tried to reason with you, but you persist in twisting my words. Is there no way we can bring peace between our people?~ */ DO ~AddXP2DA("Level_9_Hard")
DisplayStringNoNameDlg(Myself,26588)
~ GOTO 17
  IF ~  Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #23330 /* ~I insult you? You insult *me*, Wylfdene. You have twisted all I have said. Why don't you and I settle this right now?~ */ DO ~AddXP2DA("Level_9_Hard")
DisplayStringNoNameDlg(Myself,26699)
~ GOTO 38
END

IF ~~ THEN BEGIN 17 // from: 16.0 38.0
  SAY #23331 /* ~If I believed you to be a delegate of the Ten Towns that you claim to be, then we could come to terms. However, you are not what you seem, outlander.~ [WYLF018] */
  IF ~~ THEN REPLY #988 /* ~What do you mean?~ */ GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #23335 /* ~Look at you. Are armor and blades the trappings of a diplomat? I think not.~ [WYLF019] */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #23336 /* ~It is more likely that you are an assassin sent to slay me, just like the last *delegate* sent by the Ten Towns. You will find his head outside my tent.~ [WYLF020] */
  IF ~  !Kit(LastTalkedToBy,ASSASIN)
~ THEN REPLY #23342 /* ~I'm not an assassin, Wylfdene.~ */ DO ~SetGlobal("Know_Assassin","GLOBAL",2)
~ GOTO 20
  IF ~  Kit(LastTalkedToBy,ASSASIN)
~ THEN REPLY #40732 /* ~If I'd been sent to slay you, Wylfdene, you would already be dead. That is not why I'm here.~ */ DO ~SetGlobal("Know_Assassin","GLOBAL",2)
~ GOTO 20
  IF ~  !Kit(LastTalkedToBy,ASSASIN)
~ THEN REPLY #23343 /* ~I know nothing of an assassin, Wylfdene.~ */ DO ~SetGlobal("Know_Assassin","GLOBAL",2)
SetGlobal("Know_Plot","GLOBAL",1)
AddXP2DA("Level_9_Hard")
DisplayStringNoNameDlg(Myself,26703)
~ GOTO 40
  IF ~  Kit(LastTalkedToBy,ASSASIN)
~ THEN REPLY #40733 /* ~I know nothing of a contract against you, Wylfdene.~ */ DO ~SetGlobal("Know_Assassin","GLOBAL",2)
SetGlobal("Know_Plot","GLOBAL",1)
AddXP2DA("Level_9_Hard")
DisplayStringNoNameDlg(Myself,26703)
~ GOTO 40
END

IF ~~ THEN BEGIN 20 // from: 19.0 19.1 40.0 40.1
  SAY #23344 /* ~Then you are a spy sent by the Ten Towns to learn of our strengths and weaknesses. In either case, I cannot let you leave this tent alive...~ [WYLF021] */
  IF ~~ THEN EXTERN ~DHJOLLDE~ 28
END

IF ~~ THEN BEGIN 21 // from: 0.2 1.2 39.1
  SAY #23345 /* ~No. You may not leave. You came here for a reason, and I will hear it.~ [WYLF022] */
  IF ~~ THEN REPLY #23278 /* ~I'm a delegate from the Ten Towns. They wish to sue for peace.~ */ GOTO 2
END

IF ~~ THEN BEGIN 22 // from: 1.1
  SAY #23361 /* ~The one known as Wylfdene[Wolf Dayne] died and was laid to rest. As his spirit prepared to leave the shell of his body, he had a vision. Jerrod, the savior of old, appeared before him.~ [WYLF023] */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #23362 /* ~He asked that Wylfdene[Wolf Dayne] join with him. He said that together they could return the tribes to their former glory. It was an honor that Wylfdene[Wolf Dayne] could not refuse.~ [WYLF024] */
  IF ~~ THEN GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #23363 /* ~I awoke that day. I am neither Wylfdene[Wolf Dayne] nor Jerrod, but both joined as one. It is through me that the tribes have come together.~ [WYLF025] */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #23364 /* ~And through me, my people shall rule the North once more.~ [WYLF026] */
  IF ~~ THEN GOTO 39
END

IF ~~ THEN BEGIN 26 // from: 2.1 28.1
  SAY #23365 /* ~Your people refer to us as "barbarians," outlander. In your language does not the word "barbarian" refer to a savage, primitive people?~ [WYLF027] */
  IF ~  !Kit(LastTalkedToBy,BARBARIAN)
~ THEN REPLY #23366 /* ~Yes, but I do not view your people as such.~ */ GOTO 27
  IF ~  Kit(LastTalkedToBy,BARBARIAN)
~ THEN REPLY #40809 /* ~To me, the word "barbarian" means freedom and the wind on my face. I do not see your people as savages.~ */ GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 26.0 26.1
  SAY #23367 /* ~Your personal view hardly outweighs the view of the Ten Towns... whom you represent. Your people see that the savages have come calling and immediately fear the worst.~ [WYLF028] */
  IF ~~ THEN REPLY #23368 /* ~With respect, Wylfdene. The tribes have gathered and attacked the Ten Towns before. The people of the Ten Towns wish to avoid any future confrontation.~ */ GOTO 3
END

IF ~~ THEN BEGIN 28 // from: 2.3
  SAY #23369 /* ~No. You may not leave. You will answer the question I have put before you.~ [WYLF029] */
  IF ~~ THEN REPLY #23282 /* ~With respect, Wylfdene. The tribes have gathered and attacked the Ten Towns before. The people of the Ten Towns wish to avoid any future confrontation.~ */ GOTO 3
  IF ~~ THEN REPLY #23283 /* ~I don't think of your people as savages, Wylfdene.~ */ GOTO 26
END

IF ~~ THEN BEGIN 29 // from: 3.1 30.1
  SAY #23374 /* ~Our peoples have known of each other for centuries, outlander. When the Ten Towns decided to settle here, they knew full well what they were doing. You cannot claim ignorance in this affair.~ [WYLF030] */
  IF ~~ THEN REPLY #23287 /* ~The Ten Towns are small and the tundra is large. Surely there is room enough for all to coexist in peace.~ */ GOTO 4
END

IF ~~ THEN BEGIN 30 // from: 3.2
  SAY #23376 /* ~No. You may not leave. We will finish our conversation.~ [WYLF031] */
  IF ~~ THEN REPLY #23287 /* ~The Ten Towns are small and the tundra is large. Surely there is room enough for all to coexist in peace.~ */ GOTO 4
  IF ~~ THEN REPLY #23288 /* ~Perhaps, because of the nomadic nature of the tribes, they didn't know they were taking your land.~ */ GOTO 29
END

IF ~~ THEN BEGIN 31 // from: 7.1 32.1
  SAY #23381 /* ~We have no interest in treaties or in setting limits. Instead we will take back what is rightfully ours. Only then will we be safe.~ [WYLF032] */
  IF ~~ THEN REPLY #23294 /* ~It is not the intention of the Ten Towns to drive your people away, Wylfdene.~ */ GOTO 8
END

IF ~~ THEN BEGIN 32 // from: 7.3
  SAY #23345 /* ~No. You may not leave. You came here for a reason, and I will hear it.~ [WYLF022] */
  IF ~~ THEN REPLY #23294 /* ~It is not the intention of the Ten Towns to drive your people away, Wylfdene.~ */ GOTO 8
  IF ~~ THEN REPLY #23385 /* ~You can formalize a treaty with the Ten Towns, setting limits on any future expansion.~ */ GOTO 31
END

IF ~~ THEN BEGIN 33 // from: 10.1 34.1
  SAY #23386 /* ~Gift us with what is rightfully ours to begin with? Why should we accept such a proposal when we can take all of what was ours by force?~ [WYLF034] */
  IF ~~ THEN REPLY #23387 /* ~Because a war is a senseless waste of life, Wylfdene. Both our peoples would suffer needlessly. Why not find some common ground instead?~ */ GOTO 11
END

IF ~~ THEN BEGIN 34 // from: 10.3
  SAY #23376 /* ~No. You may not leave. We will finish our conversation.~ [WYLF031] */
  IF ~~ THEN REPLY #23389 /* ~I cannot deny your words, Wylfdene. I can only ask that our two peoples find some common ground to build a foundation of peace upon.~ */ GOTO 11
  IF ~~ THEN REPLY #23313 /* ~What if the Ten Towns were to concede some of the land back to your people?~ */ GOTO 33
END

IF ~~ THEN BEGIN 35 // from: 14.1
  SAY #23391 /* ~Who better to protect Jerrod's Stone than Jerrod's people, outlander? We, the faithful, should hold that site. Not an outlander temple.~ [WYLF036] */
  IF ~~ THEN REPLY #23321 /* ~Outlander temple? Jerrod's Stone lies beneath the temple of Tempus. Is he not your deity as well?~ */ GOTO 15
END

IF ~~ THEN BEGIN 36 // from: 2.2
  SAY #23393 /* ~And what if we *are* about to cause trouble, outlander?~ [WYLF037] */
  IF ~~ THEN REPLY #23394 /* ~The people of the Ten Towns have no stomach for war. They're hoping there's room for both peoples here.~ */ GOTO 4
END

IF ~~ THEN BEGIN 37 // from: 10.2
  SAY #23410 /* ~Why should I *deal* with them when I can take what was ours by force?~ [WYLF038] */
  IF ~~ THEN REPLY #23413 /* ~Why lose good warriors when there is no need? Why not find some common ground instead?~ */ GOTO 11
END

IF ~~ THEN BEGIN 38 // from: 16.1
  SAY #23414 /* ~By the laws of the tribes none may challenge me save by blood or by deed. You are not of our blood, and as an outlander we care nothing of your deeds.~ [WYLF039] */
  IF ~~ THEN REPLY #23415 /* ~Then there is no hope of our reaching an understanding?~ */ GOTO 17
END

IF ~~ THEN BEGIN 39 // from: 25.0
  SAY #23416 /* ~Now... I want to know why you have come to me. Speak, outlander.~ [WYLF040] */
  IF ~~ THEN REPLY #23278 /* ~I'm a delegate from the Ten Towns. They wish to sue for peace.~ */ GOTO 2
  IF ~~ THEN REPLY #23276 /* ~I must take my leave of you. Farewell.~ */ GOTO 21
END

IF ~~ THEN BEGIN 40 // from: 19.2 19.3
  SAY #23419 /* ~I *questioned* the assassin before he died, outlander. The council of the Ten Towns paid him. Specifically, the Lonelywood representative.~ [WYLF041] */
  IF ~  !Kit(LastTalkedToBy,ASSASIN)
~ THEN REPLY #23420 /* ~I am not an assassin, Wylfdene.~ */ GOTO 20
  IF ~  Kit(LastTalkedToBy,ASSASIN)
~ THEN REPLY #40732 /* ~If I'd been sent to slay you, Wylfdene, you would already be dead. That is not why I'm here.~ */ GOTO 20
END

IF ~~ THEN BEGIN 41 // from:
  SAY #23421 /* ~I see... Tell me, Hjollder[Yole-dare]. Why would you do such a thing?~ [WYLF042] */
  IF ~~ THEN EXTERN ~DHJOLLDE~ 30
END

IF ~~ THEN BEGIN 42 // from:
  SAY #23422 /* ~Very well... If it is the will of Tempos, then I will hear more of it. Tell me of your vision, Hjollder[Yole-dare]. Why are these outlanders among our people?~ [WYLF043] */
  IF ~~ THEN EXTERN ~DHJOLLDE~ 32
END

IF ~~ THEN BEGIN 43 // from:
  SAY #23423 /* ~Unclear? You dare to stand before me, speak the will of Tempos[Tem Pos as in posse], and yet you are *unclear* as to what our Lord demands of us?~ [WYLF044] */
  IF ~~ THEN GOTO 44
END

IF ~~ THEN BEGIN 44 // from: 43.0
  SAY #23425 /* ~How can you wear the mantle of a *shaman* if His voice does not ring true throughout your very being...?~ [WYLF045] */
  IF ~~ THEN GOTO 45
END

IF ~~ THEN BEGIN 45 // from: 44.0
  SAY #23426 /* ~I will hear nothing more from you, Hjollder[Yole-dare]. You have failed your people... and me.~ [WYLF046] */
  IF ~~ THEN GOTO 46
END

IF ~~ THEN BEGIN 46 // from: 45.0
  SAY #23427 /* ~From this day forward you shall be exiled to the Burial Isle. Contemplate your failure until you join with our ancestors.~ [WYLF047] */
  IF ~~ THEN GOTO 47
END

IF ~~ THEN BEGIN 47 // from: 46.0
  SAY #23428 /* ~As for these outlanders... I will not contest even the flawed vision of a shaman. If it is the will of Tempos[Tem Pos as in posse] that they live, then so be it. Remove them from my sight!~ [WYLF048] */
  IF ~~ THEN DO ~StartCutSceneMode()
SetGlobal("Ordered_Death","GLOBAL",1)
SetGlobal("Hjollder_Banished","GLOBAL",1)
StartCutScene("bcHjoBan")
~ EXIT
END

IF ~  PartyHasItem("Mirror")
~ THEN BEGIN 48 // from:
  SAY #23429 /* ~Why are you here, outlander? I see no shaman for you to hide behind this time.~ [WYLF049] */
  IF ~~ THEN REPLY #23430 /* ~I have been to the Seer of the ice caverns. She has sent me to you.~ */ GOTO 49
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ GOTO 65
END

IF ~~ THEN BEGIN 49 // from: 48.0 65.0 68.0
  SAY #23432 /* ~I see. You lose one shaman who shielded you, and now you hide behind another... So tell me, why did she send you?~ [WYLF050] */
  IF ~~ THEN REPLY #23433 /* ~To bring you a gift, Wylfdene. A mirror of ice.~ */ GOTO 50
  IF ~  Class(LastTalkedToBy,PALADIN_ALL)
!Kit(LastTalkedToBy,Blackguard)
~ THEN REPLY #23434 /* ~To end this charade, Wylfdene. All shall know the truth.~ */ GOTO 66
END

IF ~~ THEN BEGIN 50 // from: 49.0 67.0
  SAY #23435 /* ~Gift me a mirror? You humor me, outlander. Neither I, nor my people, have use of such a thing.~ [WYLF051] */
  IF ~~ THEN GOTO 51
END

IF ~~ THEN BEGIN 51 // from: 50.0
  SAY #23436 /* ~It is a toy of your people. It plays upon the vanity of fools and females. Why would she gift me such a thing?~ [WYLF052] */
  IF ~~ THEN GOTO 52
END

IF ~~ THEN BEGIN 52 // from: 51.0
  SAY #23437 /* ~No, more likely this is some outlander trick designed to slay me. You seek to succeed where your previous assassin failed.~ [WYLF053] */
  IF ~~ THEN REPLY #23438 /* ~You say that I hide behind a shaman and all the while you hide behind a curtain of words. What is it that you fear?~ */ GOTO 53
END

IF ~~ THEN BEGIN 53 // from: 52.0
  SAY #23439 /* ~I am Wylfdene[Wolf Dayne], blessed and guided by the spirit of Jerrod! I fear nothing, outlander.~ [WYLF054] */
  IF ~  Gender(LastTalkedToBy,MALE)
~ THEN REPLY #23450 /* ~So you say, and yet you find a simple mirror to be daunting. I will gaze into the mirror without fear... See?~ */ GOTO 54
  IF ~  Gender(LastTalkedToBy,FEMALE)
~ THEN REPLY #23450 /* ~So you say, and yet you find a simple mirror to be daunting. I will gaze into the mirror without fear... See?~ */ GOTO 55
END

IF ~~ THEN BEGIN 54 // from: 53.0
  SAY #23452 /* ~[Disdainful]Hmph. And what is it that you see? What truth is revealed to you?~ [WYLF055] */
  IF ~~ THEN REPLY #23453 /* ~I see a man who accepts what he is, good or ill. A man who does not fear the *truth* of his own reflection. I wonder... What would the mighty Wylfdene see?~ */ GOTO 56
END

IF ~~ THEN BEGIN 55 // from: 53.1
  SAY #23452 /* ~[Disdainful]Hmph. And what is it that you see? What truth is revealed to you?~ [WYLF055] */
  IF ~~ THEN REPLY #23455 /* ~I see a woman who accepts what she is, good or ill. A woman who does not fear the *truth* of her own reflection. I wonder... What would the mighty Wylfdene see?~ */ GOTO 56
END

IF ~~ THEN BEGIN 56 // from: 54.0 55.0
  SAY #23456 /* ~What indeed... Wylfdene[Wolf Dayne] shall see the truth of his reflection, outlander.~ [WYLF057] */
  IF ~~ THEN GOTO 57
END

IF ~~ THEN BEGIN 57 // from: 56.0
  SAY #23457 /* ~[Proud]He shall see a king raised from the dead, the forming of a great nation, and the triumph of his people as the Ten Towns are erased from the face of Faerûn![Fay Roon]~ [WYLF058] */
  IF ~~ THEN GOTO 58
END

IF ~~ THEN BEGIN 58 // from: 57.0
  SAY #23460 /* ~[Proud]Hold forth your mirror and behold such a king among men!~ [WYLF059] */
  IF ~  Global("SPRITE_IS_DEADSeer","GLOBAL",0)
~ THEN REPLY #23464 /* ~Gaze deep, Wylfdene. Reveal to us the truth of your words...~ */ DO ~TakePartyItem("Mirror")
TakePartyItem("Mirror2")
DestroyItem("Mirror")
DestroyItem("Mirror2")
SetGlobal("Looked_Mirror","GLOBAL",1)
~ GOTO 59
  IF ~  Global("SPRITE_IS_DEADSeer","GLOBAL",1)
~ THEN REPLY #23464 /* ~Gaze deep, Wylfdene. Reveal to us the truth of your words...~ */ DO ~TakePartyItem("Mirror")
TakePartyItem("Mirror2")
DestroyItem("Mirror")
DestroyItem("Mirror2")
SetGlobal("Looked_Mirror","GLOBAL",1)
~ GOTO 69
END

IF ~~ THEN BEGIN 59 // from: 58.0
  SAY #23465 /* ~...Bah. Your mirror is nothing more than I expected. A simple toy that... No... No! It cannot be!~ [WYLF060] */
  IF ~~ THEN DO ~SetGlobal("Seer_Ghost_State","GLOBAL",1)
SetGlobal("Wylf_Seer_Showdown","GLOBAL",1)
SetGlobal("Hjollder_Quest","GLOBAL",11)
AddXP2DA("Level_9_Hard")
DisplayStringNoNameDlg(Myself,18522)
AddJournalEntry(23527,QUEST)
EraseJournalEntry(26329)
EraseJournalEntry(23533)
EraseJournalEntry(26333)
~ GOTO 60
END

IF ~~ THEN BEGIN 60 // from: 59.0
  SAY #23466 /* ~What have I done? [Shocked]This hideous form defiles the majesty of my being! Enough! Put away your mirror!~ [WYLF061] */
  IF ~~ THEN REPLY #26542 /* ~"Majesty of your being..."? Wh—~ */ DO ~StartCutSceneMode()
StartCutScene("bcSCut1A")
~ EXIT
END

IF ~~ THEN BEGIN 61 // from:
  SAY #23467 /* ~[Anger/hatred]What do you know of pain, *hag*?! I held the North in my claws! When I spread my wings, I shadowed the face of the world! I was a GODDESS!~ [WYLF062] */
  IF ~~ THEN DO ~SetGlobal("Struck_Seer","GLOBAL",1)
~ GOTO 62
END

IF ~~ THEN BEGIN 62 // from: 61.0
  SAY #23468 /* ~[Hatred]One man... One man took it all from me! My life... My love... Everything that I was!~ [WYLF063] */
  IF ~~ THEN GOTO 63
END

IF ~~ THEN BEGIN 63 // from: 62.0
  SAY #23469 /* ~[Anger/hatred]Aihonen![Ay-oh-nin] I curse you and all your kind! I will yet see the day that I eradicate all humans!~ [WYLF064] */
  IF ~~ THEN DO ~SetGlobal("Wylf_Seer_Showdown","GLOBAL",2)
~ GOTO 64
END

IF ~~ THEN BEGIN 64 // from: 63.0
  SAY #23470 /* ~[Spiteful]... And I shall start with you, hag!~ [WYLF065] */
  IF ~~ THEN REPLY #26543 /* ~Wait, Wylfdene! St—~ */ DO ~StartCutSceneMode()
StartCutScene("bcSCut2A")
~ EXIT
END

IF ~~ THEN BEGIN 65 // from: 48.1 68.1
  SAY #23345 /* ~No. You may not leave. You came here for a reason, and I will hear it.~ [WYLF022] */
  IF ~~ THEN REPLY #23568 /* ~I have been to the Seer of the ice caverns. She has sent me to you, Wylfdene.~ */ GOTO 49
END

IF ~~ THEN BEGIN 66 // from: 49.1
  SAY #23569 /* ~I see. And what is this *truth* that you speak of?~ [WYLF067] */
  IF ~~ THEN REPLY #23570 /* ~You are an imposter, Wylfdene. You deceive the tribes by playing upon their hopes and desires.~ */ GOTO 67
END

IF ~~ THEN BEGIN 67 // from: 66.0
  SAY #23572 /* ~Your accusations carry no weight *here*, outlander. So tell me, how is this *truth* to be revealed?~ [WYLF068] */
  IF ~~ THEN REPLY #23574 /* ~The Seer asked me to give you this. A mirror of ice.~ */ GOTO 50
END

IF ~  PartyHasItem("Mirror2")
~ THEN BEGIN 68 // from:
  SAY #23429 /* ~Why are you here, outlander? I see no shaman for you to hide behind this time.~ [WYLF049] */
  IF ~~ THEN REPLY #23430 /* ~I have been to the Seer of the ice caverns. She has sent me to you.~ */ GOTO 49
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ GOTO 65
END

IF ~~ THEN BEGIN 69 // from: 58.1
  SAY #23465 /* ~...Bah. Your mirror is nothing more than I expected. A simple toy that... No... No! It cannot be!~ [WYLF060] */
  IF ~~ THEN DO ~SetGlobal("Hjollder_Quest","GLOBAL",11)
AddXP2DA("Level_9_Hard")
DisplayStringNoNameDlg(Myself,18522)
AddJournalEntry(23527,QUEST)
EraseJournalEntry(26329)
EraseJournalEntry(23533)
EraseJournalEntry(26333)
~ GOTO 70
END

IF ~~ THEN BEGIN 70 // from: 69.0
  SAY #23466 /* ~What have I done? [Shocked]This hideous form defiles the majesty of my being! Enough! Put away your mirror!~ [WYLF061] */
  IF ~~ THEN REPLY #516 /* ~"Your being"? Wh—~ */ DO ~StartCutSceneMode()
SetGlobal("Seer_Ghost_State","GLOBAL",2)
SetGlobal("Wylf_Seer_Showdown","GLOBAL",1)
StartCutScene("bcSCut1D")
~ EXIT
END

IF ~~ THEN BEGIN 71 // from:
  SAY #23467 /* ~[Anger/hatred]What do you know of pain, *hag*?! I held the North in my claws! When I spread my wings, I shadowed the face of the world! I was a GODDESS!~ [WYLF062] */
  IF ~~ THEN GOTO 72
END

IF ~~ THEN BEGIN 72 // from: 71.0
  SAY #23468 /* ~[Hatred]One man... One man took it all from me! My life... My love... Everything that I was!~ [WYLF063] */
  IF ~~ THEN GOTO 73
END

IF ~~ THEN BEGIN 73 // from: 72.0
  SAY #23469 /* ~[Anger/hatred]Aihonen![Ay-oh-nin] I curse you and all your kind! I will yet see the day that I eradicate all humans!~ [WYLF064] */
  IF ~~ THEN REPLY #515 /* ~Wylfdene, no, st—!~ */ DO ~StartCutSceneMode()
SetGlobal("Struck_Seer","GLOBAL",2)
StartCutScene("bcSCut2D")
~ EXIT
END
