// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRCOLLU.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRCOLLU~

IF ~  NumberOfTimesTalkedTo(0)
IfValidForPartyDialogue("RASAAD")
AreaCheck("OH4101")
Global("OHR_COLLUS_OUT","LOCALS",0)
~ THEN BEGIN 0 // from:
  SAY #79468 /* ~Welcome, followers! Welcome to this house of truth, the temple of the Twofold Goddess.~ [OH79468] */
  IF ~~ THEN EXTERN ~RASAADJ~ 514
  IF ~  IfValidForPartyDialogue("MINSC")
~ THEN EXTERN ~MINSCJ~ 246
END

IF ~~ THEN BEGIN 1 // from:
  SAY #79475 /* ~You have traveled far, endured much to feel the ecstasy of the Twofold revelation.~ [OH79475] */
  IF ~~ THEN REPLY #79476 /* ~I've a feeling we'll endure much more before this is over.~ */ GOTO 6
  IF ~~ THEN REPLY #79477 /* ~Revelatory ecstasy. My least favorite kind.~ */ GOTO 6
  IF ~~ THEN REPLY #79478 /* ~Well, there is your quarry, Rasaad. Let's finish this.~ */ EXTERN ~RASAADJ~ 516
END

IF ~~ THEN BEGIN 2 // from:
  SAY #79480 /* ~Who speaks the name of the accursed Alorgoth here in the temple of the Twofold?~ [OH79480] */
  IF ~~ THEN EXTERN ~RASAADJ~ 517
END

IF ~~ THEN BEGIN 3 // from:
  SAY #79486 /* ~I know you, Rasaad yn Bashir. How far you have fallen.~ [OH79486] */
  IF ~~ THEN REPLY #79487 /* ~The farther you fall, the higher you rise again.~ */ GOTO 4
  IF ~~ THEN REPLY #79488 /* ~It's not too late to run, Rasaad.~ */ EXTERN ~RASAADJ~ 518
  IF ~~ THEN REPLY #79489 /* ~Not as far as you're about to.~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #79490 /* ~If you do rise again. Which I promise you shall not.~ [OH79490] */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 3.2 4.0
  SAY #79492 /* ~Kill them. Kill them all!~ [OH79492] */
  IF ~~ THEN DO ~SetGlobal("OHR_COLLUS_PROVOKED","GLOBAL",1)
SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",1)
EscapeArea()
~ EXTERN ~RASAADJ~ 519
END

IF ~~ THEN BEGIN 6 // from: 1.0 1.1
  SAY #79496 /* ~But only the strongest, most hearty, most faithful and loyal Twofold disciples can be allowed into the Trust. Your trials have just begun.~ [OH79496] */
  IF ~~ THEN REPLY #79497 /* ~Are you sure you want to go through with this, Rasaad?~ */ EXTERN ~RASAADJ~ 521
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #79498 /* ~I don't like the sound of this...~ */ EXTERN ~VICONIJ~ 313
  IF ~  !IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #79498 /* ~I don't like the sound of this...~ */ GOTO 7
  IF ~~ THEN REPLY #79499 /* ~Your trials near an end, Rasaad. Strike now, before it's too late.~ */ EXTERN ~RASAADJ~ 516
END

IF ~~ THEN BEGIN 7 // from: 6.2
  SAY #79500 /* ~Four tests you must undergo. Four trials to face. To become one of the Trust, you must experience pain and penance, the Blinding Sun and the Bright Moon. All can be found within the walls of this temple. May the Twofold smile on your efforts. ~ [OH79500] */
  IF ~~ THEN REPLY #79501 /* ~Pain, penance, blinding sun, bright moon. We can do this.~ */ GOTO 8
  IF ~~ THEN REPLY #79502 /* ~Four tests? Oh, see now that's just excessive. Three tests I can see, but four? Who needs followers that mindlessly loyal?~ */ EXTERN ~RASAADJ~ 520
  IF ~~ THEN REPLY #79503 /* ~Take him now, Rasaad. You'll never have a better chance than this.~ */ EXTERN ~RASAADJ~ 516
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #79509 /* ~If... WHEN you've passed the trials, you will see me again. Farewell.~ [OH79509] */
  IF ~~ THEN REPLY #79510 /* ~Let's get these tests over with.~ */ DO ~SetInterrupt(FALSE)
SetGlobal("OHR_TRIAL_SPAWN","OH4101",1)
SetGlobal("ohr_collus_leaves","oh4101",1)
AddJournalEntry(85057,INFO)
AddJournalEntry(85058,QUEST)
MoveToPointNoInterrupt([1280.1365])
DestroySelf()
~ EXIT
  IF ~~ THEN REPLY #79511 /* ~Great. We had a shot at him, and we blew it. Now we have no choice but to play his games...~ */ DO ~SetInterrupt(FALSE)
SetGlobal("OHR_TRIAL_SPAWN","OH4101",1)
SetGlobal("ohr_collus_leaves","oh4101",1)
AddJournalEntry(85057,INFO)
AddJournalEntry(85058,QUEST)
MoveToPointNoInterrupt([1280.1365])
DestroySelf()
~ EXIT
  IF ~~ THEN REPLY #79512 /* ~We will see you again, monster. You can count on that.~ */ DO ~SetInterrupt(FALSE)
SetGlobal("OHR_TRIAL_SPAWN","OH4101",1)
SetGlobal("ohr_collus_leaves","oh4101",1)
AddJournalEntry(85057,INFO)
AddJournalEntry(85058,QUEST)
MoveToPointNoInterrupt([1280.1365])
DestroySelf()
~ EXIT
END

IF ~  NumberOfTimesTalkedTo(0)
!IfValidForPartyDialogue("RASAAD")
AreaCheck("OH4101")
Global("OHR_COLLUS_OUT","LOCALS",0)
~ THEN BEGIN 9 // from:
  SAY #79522 /* ~Welcome, followers! Welcome to this house of truth, the temple of the Twofold Goddess.~ [OH79522] */
  IF ~~ THEN GOTO 10
  IF ~  IfValidForPartyDialogue("MINSC")
~ THEN EXTERN ~MINSCJ~ 247
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 315
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #79524 /* ~You have traveled far, endured much to feel the ecstasy of the Twofold revelation.~ [OH79524] */
  IF ~~ THEN GOTO 11
  IF ~  IfValidForPartyDialogue("EDWIN")
~ THEN EXTERN ~EDWINJ~ 192
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #79527 /* ~But only the strongest, most hearty, most faithful and loyal Twofold disciples can be allowed into the Trust. Your trials have just begun.~ [OH79527] */
  IF ~~ THEN REPLY #79528 /* ~Tell us more of these tests, Master Darathon.~ */ GOTO 12
  IF ~~ THEN REPLY #79529 /* ~Why do secret orders of monks always insist on such stringent criteria? They'd have more members if they were just a little bit less... fanatical about the whole thing.~ */ GOTO 17
  IF ~~ THEN REPLY #79530 /* ~I've a trial for you to endure, villain!~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0 11.2
  SAY #79531 /* ~Who speaks? Identify yourself, <PRO_SIRMAAM>. Why have you come to this house of truth?~ [OH79531] */
  IF ~  CheckStatGT(Player1,14,CHR)
~ THEN REPLY #79532 /* ~My name is <CHARNAME>. I've come seeking the Twofold Truth, and to expose a villain.~ */ GOTO 16
  IF ~  CheckStatLT(Player1,15,CHR)
~ THEN REPLY #79532 /* ~My name is <CHARNAME>. I've come seeking the Twofold Truth, and to expose a villain.~ */ GOTO 15
  IF ~~ THEN REPLY #79533 /* ~You know, I'm not entirely clear on that anymore. I'll just be going now.~ */ GOTO 14
  IF ~~ THEN REPLY #79534 /* ~I am <CHARNAME>. I've come to your house of lies to burn it to the ground—and its creator along with it!~ */ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.3
  SAY #79535 /* ~The Trust is stronger than any one member, even me. Easily strong enough to deal with the likes of you. Kill <PRO_HIMHER>!~ [OH79535] */
  IF ~~ THEN DO ~SetGlobal("OHR_COLLUS_PROVOKED","GLOBAL",1)
SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",1)
EscapeArea()
~ EXIT
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN DO ~SetGlobal("OHR_COLLUS_PROVOKED","GLOBAL",1)
SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",1)
EscapeArea()
~ EXTERN ~VICONIJ~ 316
END

IF ~~ THEN BEGIN 14 // from: 12.2
  SAY #79536 /* ~You spy on us for our enemies! Kill <PRO_HIMHER>!~ [OH79536] */
  IF ~~ THEN DO ~SetGlobal("OHR_COLLUS_PROVOKED","GLOBAL",1)
SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",1)
EscapeArea()
~ EXIT
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN DO ~SetGlobal("OHR_COLLUS_PROVOKED","GLOBAL",1)
SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",1)
EscapeArea()
~ EXTERN ~VICONIJ~ 316
END

IF ~~ THEN BEGIN 15 // from: 12.1
  SAY #79537 /* ~You claim to seek the truth, yet you call me villain. Your arrogance has betrayed you, <PRO_RACE>. Kill <PRO_HIMHER>!~ [OH79537] */
  IF ~~ THEN DO ~SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",1)
EscapeArea()
~ EXIT
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN DO ~SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",1)
EscapeArea()
~ EXTERN ~VICONIJ~ 316
END

IF ~~ THEN BEGIN 16 // from: 12.0
  SAY #79538 /* ~You would join the Trust? Very well. But it will not be easy.~ [OH79538] */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 11.1 16.0
  SAY #79539 /* ~Four tests you must undergo. Four trials to face. To become one of the Trust, you must experience pain and penance, the Blinding Sun and the Bright Moon. All can be found within the walls of this temple. May the Twofold smile on your efforts. ~ [OH79539] */
  IF ~~ THEN REPLY #79540 /* ~Pain, penance, blinding sun, bright moon. I can do this.~ */ GOTO 19
  IF ~~ THEN REPLY #79541 /* ~Four tests? Oh, see now that's just excessive. Three tests I can see, but four? Who needs followers that mindlessly loyal?~ */ GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.1
  SAY #79543 /* ~You presume to judge the Twofold Goddess?~ [OH79543] */
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #79544 /* ~I would never, mighty Darathon. Forgive my impertinence.~ */ GOTO 19
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #79544 /* ~I would never, mighty Darathon. Forgive my impertinence.~ */ GOTO 21
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #79545 /* ~Sorry, did I say that out loud? I meant to mutter. Please go on.~ */ GOTO 19
  IF ~  CheckStatLT(Player1,16,CHR)
~ THEN REPLY #79545 /* ~Sorry, did I say that out loud? I meant to mutter. Please go on.~ */ GOTO 21
  IF ~~ THEN REPLY #79546 /* ~I presume to judge you, charlatan.~ */ GOTO 20
END

IF ~~ THEN BEGIN 19 // from: 17.0 18.0 18.2
  SAY #79547 /* ~If... WHEN you've passed the Trials, you will see me again. Farewell.~ */
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #79548 /* ~I look forward to it.~ */ DO ~SetGlobal("OHR_TRIAL_SPAWN","OH4101",1)
AddJournalEntry(85059,INFO)
EscapeArea()
~ EXTERN ~RASAADJ~ 526
  IF ~  IfValidForPartyDialogue("VICONIA")
!IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #79548 /* ~I look forward to it.~ */ DO ~SetGlobal("OHR_TRIAL_SPAWN","OH4101",1)
AddJournalEntry(85059,INFO)
EscapeArea()
~ EXTERN ~VICONIJ~ 316
  IF ~  !IfValidForPartyDialogue("VICONIA")
!IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #79548 /* ~I look forward to it.~ */ DO ~SetGlobal("OHR_TRIAL_SPAWN","OH4101",1)
EscapeArea()
~ EXIT
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #79549 /* ~Great. We had a shot at him, and we blew it. Now we have no choice but to play his games...~ */ DO ~SetGlobal("OHR_TRIAL_SPAWN","OH4101",1)
AddJournalEntry(85059,INFO)
EscapeArea()
~ EXTERN ~RASAADJ~ 527
  IF ~  IfValidForPartyDialogue("VICONIA")
!IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #79549 /* ~Great. We had a shot at him, and we blew it. Now we have no choice but to play his games...~ */ DO ~SetGlobal("OHR_TRIAL_SPAWN","OH4101",1)
AddJournalEntry(85059,INFO)
EscapeArea()
~ EXTERN ~VICONIJ~ 319
  IF ~  !IfValidForPartyDialogue("VICONIA")
!IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #79549 /* ~Great. We had a shot at him, and we blew it. Now we have no choice but to play his games...~ */ DO ~SetGlobal("OHR_TRIAL_SPAWN","OH4101",1)
EscapeArea()
~ EXIT
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #79550 /* ~We will see you again, monster. You can count on that.~ */ DO ~SetGlobal("OHR_TRIAL_SPAWN","OH4101",1)
AddJournalEntry(85059,INFO)
EscapeArea()
~ EXTERN ~RASAADJ~ 527
  IF ~  IfValidForPartyDialogue("VICONIA")
!IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #79550 /* ~We will see you again, monster. You can count on that.~ */ DO ~SetGlobal("OHR_TRIAL_SPAWN","OH4101",1)
AddJournalEntry(85059,INFO)
EscapeArea()
~ EXTERN ~VICONIJ~ 319
  IF ~  !IfValidForPartyDialogue("VICONIA")
!IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #79550 /* ~We will see you again, monster. You can count on that.~ */ DO ~SetGlobal("OHR_TRIAL_SPAWN","OH4101",1)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 20 // from: 18.4
  SAY #79551 /* ~They are an assassin! Kill them!~ [OH79551] */
  IF ~~ THEN DO ~SetGlobal("OHR_COLLUS_PROVOKED","GLOBAL",1)
SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",1)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 21 // from: 18.1 18.3
  SAY #79552 /* ~You need to learn respect, <PRO_RACE>. Guards, please cut <PRO_HISHER> tongue from <PRO_HISHER> mouth.~ [OH79552] */
  IF ~~ THEN DO ~SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",1)
EscapeArea()
~ EXIT
END

IF ~  AreaCheck("OH4100")
Global("OHR_COLLUS_OUT","OH4100",1)
IfValidForPartyDialogue("RASAAD")
Global("OHR_RASAAD_TFT","GLOBAL",1)
~ THEN BEGIN 22 // from:
  SAY #80325 /* ~THE BATTLE IS LOST, HERETICS! LAY DOWN YOUR ARMS AND THROW YOURSELVES ON THE MERCY OF SHAR!~ [OH80325] */
  IF ~~ THEN DO ~SetGlobal("OHR_COLLUS_OUT","OH4100",2)
~ EXTERN ~OHRDMH1~ 0
END

IF ~~ THEN BEGIN 23 // from:
  SAY #80338 /* ~HEED MY WORDS, HERETICS! COLLUS DARATHON COMMANDS YOU!~ [OH80338] */
  IF ~~ THEN EXTERN ~RASAADJ~ 633
END

IF ~~ THEN BEGIN 24 // from:
  SAY #80340 /* ~Is that your voice I hear, Rasaad yn Bashir?~ [OH80340] */
  IF ~~ THEN EXTERN ~RASAADJ~ 634
END

IF ~~ THEN BEGIN 25 // from:
  SAY #80342 /* ~Heh. You are too clever by half, Bashir. Far too clever to live.~ [OH80342] */
  IF ~~ THEN DO ~SetGlobal("OHR_COLLUS_CHANGE","OH4100",1)
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHRCUT04")
~ EXIT
END

IF ~  AreaCheck("OH4100")
Global("OHR_COLLUS_OUT","OH4100",1)
IfValidForPartyDialogue("RASAAD")
Global("OHR_RASAAD_TFT","GLOBAL",2)
~ THEN BEGIN 26 // from:
  SAY #80369 /* ~THE BATTLE IS LOST, HERETICS! LAY DOWN YOUR ARMS AND THROW YOURSELVES ON THE MERCY OF SHAR!~ [OH80369] */
  IF ~~ THEN DO ~SetGlobal("OHR_COLLUS_OUT","OH4100",2)
~ EXTERN ~OHRMOCOM~ 62
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 333
END

IF ~~ THEN BEGIN 27 // from:
  SAY #80373 /* ~Is that your voice I hear, Rasaad yn Bashir?~ [OH80373] */
  IF ~~ THEN EXTERN ~RASAADJ~ 641
END

IF ~~ THEN BEGIN 28 // from:
  SAY #80342 /* ~Heh. You are too clever by half, Bashir. Far too clever to live.~ [OH80342] */
  IF ~~ THEN DO ~SetGlobal("OHR_COLLUS_CHANGE","OH4100",1)
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHRCUT04")
~ EXIT
END

IF ~  AreaCheck("OH4100")
Global("OHR_COLLUS_OUT","OH4100",1)
!IfValidForPartyDialogue("RASAAD")
OR(2)
Global("OHR_RASAAD_TFT","GLOBAL",1)
Global("OHR_RASAAD_TFT","GLOBAL",2)
~ THEN BEGIN 29 // from:
  SAY #80870 /* ~THE BATTLE IS LOST, HERETICS! LAY DOWN YOUR ARMS AND THROW YOURSELVES ON THE MERCY OF SHAR!~ [OH80870] */
  IF ~~ THEN DO ~SetGlobal("OHR_COLLUS_OUT","OH4100",2)
~ EXTERN ~OHRMOCOM~ 65
END

IF ~~ THEN BEGIN 30 // from:
  SAY #80872 /* ~You'll never know, monk. Now, in the name of Shar, the one true goddess of the night—die!~ [OH80872] */
  IF ~~ THEN DO ~AddJournalEntry(85087,INFO)
SetGlobal("OHR_PLOT","GLOBAL",5)
UnhideGUI()
EndCutSceneMode()
EscapeArea()
~ EXIT
END

IF ~  AreaCheck("OH4100")
Global("OHR_COLLUS_OUT","OH4100",1)
IfValidForPartyDialogue("RASAAD")
Global("OHR_RASAAD_TFT","GLOBAL",3)
~ THEN BEGIN 31 // from:
  SAY #80404 /* ~FOLLOWERS OF THE TWOFOLD TRUST! REJOICE! COLLUS DARATHON IS HERE! YOUR MASTER HAS RETURNED!~ [OH80404] */
  IF ~~ THEN DO ~SetGlobal("OHR_COLLUS_OUT","OH4100",2)
~ EXTERN ~RASAADJ~ 644
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN DO ~SetGlobal("OHR_COLLUS_OUT","OH4100",2)
~ EXTERN ~VICONIJ~ 351
END

IF ~~ THEN BEGIN 32 // from:
  SAY #80401 /* ~Is that your voice I hear, Rasaad yn Bashir?~ [OH80401] */
  IF ~~ THEN EXTERN ~RASAADJ~ 647
END

IF ~~ THEN BEGIN 33 // from:
  SAY #80404 /* ~FOLLOWERS OF THE TWOFOLD TRUST! REJOICE! COLLUS DARATHON IS HERE! YOUR MASTER HAS RETURNED!~ [OH80404] */
  IF ~~ THEN REPLY #80405 /* ~Why do you stand with the Sharrans, Darathon?~ */ EXTERN ~RASAADJ~ 649
  IF ~~ THEN REPLY #80406 /* ~Yay! Darathon is back! I don't know why he's standing under the banner of Shar, but I'm sure everything will be revealed in due course!~ */ EXTERN ~RASAADJ~ 646
  IF ~~ THEN REPLY #80407 /* ~There is no rejoicing in the place we've sent the heretics, Darathon!~ */ EXTERN ~RASAADJ~ 645
END

IF ~~ THEN BEGIN 34 // from:
  SAY #80415 /* ~Is that your voice I hear, Rasaad yn Bashir?~ [OH80415] */
  IF ~~ THEN EXTERN ~RASAADJ~ 650
END

IF ~~ THEN BEGIN 35 // from:
  SAY #80417 /* ~Alorgoth? Where is Alorgoth? I am Collus Darathon!~ [OH80417] */
  IF ~~ THEN EXTERN ~RASAADJ~ 651
END

IF ~~ THEN BEGIN 36 // from:
  SAY #80419 /* ~Very well!~ [OH80419] */
  IF ~~ THEN DO ~SetGlobal("OHR_COLLUS_CHANGE","OH4100",1)
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHRCUT04")
~ EXIT
END

IF ~  AreaCheck("OH4100")
Global("OHR_COLLUS_OUT","OH4100",1)
!IfValidForPartyDialogue("RASAAD")
Global("OHR_RASAAD_TFT","GLOBAL",3)
~ THEN BEGIN 37 // from:
  SAY #80432 /* ~FOLLOWERS OF THE TWOFOLD TRUST! REJOICE! COLLUS DARATHON IS HERE! YOUR MASTER HAS RETURNED!~ [OH80432] */
  IF ~~ THEN REPLY #80433 /* ~Why do you stand with the Sharrans, Darathon?~ */ GOTO 39
  IF ~~ THEN REPLY #80434 /* ~This can't be good.~ */ DO ~SetGlobal("OHR_PLOT","GLOBAL",5)
UnhideGUI()
EndCutSceneMode()
EscapeArea()
~ EXIT
  IF ~~ THEN REPLY #80435 /* ~Yay! Darathon is back! I don't know why he's standing under the banner of Shar, but I'm sure everything will be revealed in due course!~ */ GOTO 46
  IF ~~ THEN REPLY #80436 /* ~There is no rejoicing in the place we've sent the heretics, Darathon!~ */ GOTO 38
END

IF ~~ THEN BEGIN 38 // from: 37.3 41.0
  SAY #80437 /* ~You say my followers are dead?~ [OH80437] */
  IF ~  CheckStatGT(Player1,15,STR)
~ THEN REPLY #80438 /* ~You stand beneath Shar's banner, but if you refer to the Twofold Trust, then yes, they are dead.~ */ GOTO 48
  IF ~  CheckStatLT(Player1,16,STR)
NumInPartyAliveLT(2)
~ THEN REPLY #80438 /* ~You stand beneath Shar's banner, but if you refer to the Twofold Trust, then yes, they are dead.~ */ GOTO 44
  IF ~  CheckStatLT(Player1,16,STR)
NumInPartyAliveGT(1)
~ THEN REPLY #80438 /* ~You stand beneath Shar's banner, but if you refer to the Twofold Trust, then yes, they are dead.~ */ GOTO 45
  IF ~  !NumInPartyAliveGT(1)
~ THEN REPLY #80439 /* ~Yeah. Sorry about that.~ */ GOTO 44
  IF ~  NumInPartyAliveGT(1)
~ THEN REPLY #80439 /* ~Yeah. Sorry about that.~ */ GOTO 45
  IF ~  CheckStatGT(Player1,15,STR)
~ THEN REPLY #80440 /* ~Every last one of them.~ */ GOTO 48
  IF ~  CheckStatLT(Player1,16,STR)
NumInPartyAliveLT(2)
~ THEN REPLY #80440 /* ~Every last one of them.~ */ GOTO 44
  IF ~  CheckStatLT(Player1,16,STR)
NumInPartyAliveGT(1)
~ THEN REPLY #80440 /* ~Every last one of them.~ */ GOTO 45
END

IF ~~ THEN BEGIN 39 // from: 37.0
  SAY #80441 /* ~Who are you, <PRO_SIRMAAM>? Where are my followers?~ [OH80441] */
  IF ~~ THEN REPLY #80442 /* ~You mean the Twofold Trust? They could not be your followers; you stand beneath the banner of Shar.~ */ GOTO 41
  IF ~~ THEN REPLY #80443 /* ~They stand all around you, from the look of it.~ */ GOTO 40
  IF ~  NumInPartyAliveGT(1)
~ THEN REPLY #80444 /* ~They're dead, but don't be sad—I'll send you to join them.~ */ GOTO 42
  IF ~  NumInPartyAliveLT(2)
~ THEN REPLY #80444 /* ~They're dead, but don't be sad—I'll send you to join them.~ */ GOTO 43
END

IF ~~ THEN BEGIN 40 // from: 39.1
  SAY #80445 /* ~Most amusing. I meant, where are the Twofold Heretics?~ [OH80445] */
  IF ~~ THEN GOTO 41
END

IF ~~ THEN BEGIN 41 // from: 39.0 40.0
  SAY #80446 /* ~Answer my question.~ [OH80446] */
  IF ~~ THEN REPLY #80447 /* ~They are dead.~ */ GOTO 38
  IF ~  NumInPartyAliveGT(1)
~ THEN REPLY #80448 /* ~After you answer mine: What was the point of all this? You clearly follow Shar—why all this Twofold nonsense?~ */ GOTO 42
  IF ~  NumInPartyAliveLT(2)
~ THEN REPLY #80448 /* ~After you answer mine: What was the point of all this? You clearly follow Shar—why all this Twofold nonsense?~ */ GOTO 43
  IF ~  NumInPartyAliveGT(1)
~ THEN REPLY #80449 /* ~No. I am no Twofold sheep, Darathon. You hold no sway over me.~ */ GOTO 42
  IF ~  NumInPartyAliveLT(2)
~ THEN REPLY #80449 /* ~No. I am no Twofold sheep, Darathon. You hold no sway over me.~ */ GOTO 43
END

IF ~~ THEN BEGIN 42 // from: 39.2 41.1 41.3
  SAY #80450 /* ~Kill them!~ [OH80450] */
  IF ~~ THEN DO ~SetGlobal("OHR_PLOT","GLOBAL",5)
UnhideGUI()
EndCutSceneMode()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 43 // from: 39.3 41.2 41.4
  SAY #80451 /* ~Kill them!~ [OH80451] */
  IF ~~ THEN DO ~SetGlobal("OHR_PLOT","GLOBAL",5)
UnhideGUI()
EndCutSceneMode()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 44 // from: 38.1 38.3 38.6 46.1 46.4 47.1 47.4 47.7
  SAY #80452 /* ~Well. I must admit you've taken the wind from my sails somewhat. It was a major effort, luring my enemies into view, and then you go and kill them all before I can arrange to have them all slain. Ah well... I'll take what solace I can in watching you die in their place. Kill <PRO_HIMHER>!~ [OH80452] */
  IF ~~ THEN DO ~SetGlobal("OHR_PLOT","GLOBAL",5)
UnhideGUI()
EndCutSceneMode()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 45 // from: 38.2 38.4 38.7 46.2 46.5 47.2 47.5 47.8
  SAY #80453 /* ~Well. I must admit you've taken the wind from my sails somewhat. It was a major effort, luring my enemies into view, and then you go and kill them all before I can arrange to have them all slain. Ah well... I'll take what solace I can in watching you die in their place. Kill them!~ [OH80453] */
  IF ~~ THEN DO ~SetGlobal("OHR_PLOT","GLOBAL",5)
UnhideGUI()
EndCutSceneMode()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 46 // from: 37.2
  SAY #80454 /* ~Who are you, <PRO_SIRMAAM>? Where are the rest of the Twofold Heretics?~ [OH80454] */
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #80455 /* ~My name is <CHARNAME>. The heretics are dead.~ */ GOTO 48
  IF ~  CheckStatLT(Player1,14,CHR)
NumInPartyAliveLT(2)
~ THEN REPLY #80455 /* ~My name is <CHARNAME>. The heretics are dead.~ */ GOTO 44
  IF ~  CheckStatLT(Player1,14,CHR)
NumInPartyAliveGT(1)
~ THEN REPLY #80455 /* ~My name is <CHARNAME>. The heretics are dead.~ */ GOTO 45
  IF ~~ THEN REPLY #80456 /* ~They're all dead, and I'll thank you not to include me in their number.~ */ GOTO 47
  IF ~  CheckStatLT(Player1,14,CHR)
NumInPartyAliveLT(2)
~ THEN REPLY #80457 /* ~I slew them.~ */ GOTO 44
  IF ~  CheckStatLT(Player1,14,CHR)
NumInPartyAliveGT(1)
~ THEN REPLY #80457 /* ~I slew them.~ */ GOTO 45
END

IF ~~ THEN BEGIN 47 // from: 46.3
  SAY #80458 /* ~You did not come here in pursuit of the "Twofold Truth"?~ [OH80458] */
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #80459 /* ~I knew better than to fall for your deception.~ */ GOTO 48
  IF ~  CheckStatLT(Player1,14,CHR)
NumInPartyAliveLT(2)
~ THEN REPLY #80459 /* ~I knew better than to fall for your deception.~ */ GOTO 44
  IF ~  CheckStatLT(Player1,14,CHR)
NumInPartyAliveGT(1)
~ THEN REPLY #80459 /* ~I knew better than to fall for your deception.~ */ GOTO 45
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #80460 /* ~I came here on a whim. Didn't like it. Killed everyone. Now I'm leaving.~ */ GOTO 48
  IF ~  CheckStatLT(Player1,14,CHR)
NumInPartyAliveLT(2)
~ THEN REPLY #80460 /* ~I came here on a whim. Didn't like it. Killed everyone. Now I'm leaving.~ */ GOTO 44
  IF ~  CheckStatLT(Player1,14,CHR)
NumInPartyAliveGT(1)
~ THEN REPLY #80460 /* ~I came here on a whim. Didn't like it. Killed everyone. Now I'm leaving.~ */ GOTO 45
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #80461 /* ~I have what I came for. Now I shall leave.~ */ GOTO 48
  IF ~  CheckStatLT(Player1,14,CHR)
NumInPartyAliveLT(2)
~ THEN REPLY #80461 /* ~I have what I came for. Now I shall leave.~ */ GOTO 44
  IF ~  CheckStatLT(Player1,14,CHR)
NumInPartyAliveGT(1)
~ THEN REPLY #80461 /* ~I have what I came for. Now I shall leave.~ */ GOTO 45
END

IF ~~ THEN BEGIN 48 // from: 38.0 38.5 46.0 47.0 47.3 47.6
  SAY #80462 /* ~You have saved me the trouble of dispatching these traitors myself, <PRO_SIRMAAM>! Go now, with my thanks.~ [OH80462] */
  IF ~~ THEN REPLY #80463 /* ~Fare thee well, Collus Darathon.~ */ DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("OHRCUT4A")
~ EXIT
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #80464 /* ~Before I go, I've got one question. What was the point of all this? I mean, you're clearly with the Dark Moon order—why indulge in all the Twofold nonsense?~ */ EXTERN ~VICONIJ~ 360
  IF ~  !IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #80464 /* ~Before I go, I've got one question. What was the point of all this? I mean, you're clearly with the Dark Moon order—why indulge in all the Twofold nonsense?~ */ GOTO 49
  IF ~~ THEN REPLY #80465 /* ~No. I like it here. I think I'll stay.~ */ GOTO 50
END

IF ~~ THEN BEGIN 49 // from: 48.2
  SAY #80466 /* ~That is no concern of yours. Go now before I change my mind about killing you.~ [OH80466] */
  IF ~~ THEN REPLY #80467 /* ~Very well.~ */ DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("OHRCUT4A")
~ EXIT
  IF ~~ THEN REPLY #80468 /* ~You don't have to tell me twice. Well, you did tell me twice. But you won't have to do it a third time! I'm going now.~ */ DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("OHRCUT4A")
~ EXIT
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #80469 /* ~I think I'll stay just a while longer. Long enough to see you die!~ */ EXTERN ~VICONIJ~ 361
  IF ~  !IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #80469 /* ~I think I'll stay just a while longer. Long enough to see you die!~ */ GOTO 50
END

IF ~~ THEN BEGIN 50 // from: 48.3 49.3
  SAY #80470 /* ~Impetuous fool! Kill <PRO_HIMHER>!~ [OH80470] */
  IF ~~ THEN DO ~SetGlobal("OHR_PLOT","GLOBAL",5)
UnhideGUI()
EndCutSceneMode()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 51 // from:
  SAY #87297 /* ~A poor choice, drow! Kill her!~ [OH87297] */
  IF ~~ THEN EXIT
END
