// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DHARKEN.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DHARKEN~

IF ~  NumberOfTimesTalkedTo(0)
GlobalLT("Voice_Quest","GLOBAL",2)
~ THEN BEGIN 0 // from:
  SAY #9178 /* ~Gauntlet, vambrace, couter, rerebrace, pauldron, tasset, greave, poleyn, sallet...~ */
  IF ~~ THEN REPLY #10432 /* ~What are you doing?~ */ GOTO 1
  IF ~~ THEN REPLY #1428 /* ~Who are you?~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0 2.0
  SAY #10434 /* ~I am partaking in the ritual of obedience. It is how I issue commands to the beloved servant of our church, the Voice of Durdel Anatha. You experienced his blessings earlier... gauntlet, vambrace, couter...~ */
  IF ~~ THEN REPLY #10437 /* ~I demand that you stop this at once. You cannot torment his soul any longer.~ */ GOTO 3
  IF ~~ THEN REPLY #10438 /* ~Yes, I remember. I wasn't too happy about it, either. Why don't you stop making him attack me before I have to cut you in half?~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #10439 /* ~I am Brother Harken, humbly blessed by Revered Brother Poquelin with the power of control over his creation... greave, poleyn, sallet...~ */
  IF ~~ THEN REPLY #10440 /* ~What are you doing?~ */ GOTO 1
END

IF ~~ THEN BEGIN 3 // from: 1.0 1.1
  SAY #10441 /* ~Blasphemer! The holy litany which I recite comes straight from the mouth of Poquelin himself. If his word is not law, what is law? Visor, helm...~ */
  IF ~  Class(LastTalkedToBy,PALADIN_ALL)
!Kit(LastTalkedToBy,Blackguard)
~ THEN REPLY #10442 /* ~The word of Ilmater is your law. You follow the words of a man. Can you even recite the prayers of your faith?~ */ DO ~SetGlobal("Harken_Quest","GLOBAL",1)
~ GOTO 4
  IF ~  Class(LastTalkedToBy,CLERIC_ALL)
~ THEN REPLY #10442 /* ~The word of Ilmater is your law. You follow the words of a man. Can you even recite the prayers of your faith?~ */ DO ~SetGlobal("Harken_Quest","GLOBAL",1)
~ GOTO 4
  IF ~  OR(2)
!Class(LastTalkedToBy,PALADIN_ALL)
Kit(LastTalkedToBy,Blackguard)
!Class(LastTalkedToBy,CLERIC_ALL)
~ THEN REPLY #10444 /* ~Well, I'm no religious expert, but wouldn't Ilmater's word be law? Or are you now a priest of Poquelin?~ */ DO ~SetGlobal("Harken_Quest","GLOBAL",1)
~ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 3.0 3.1
  SAY #10445 /* ~Of course! How dare you question my faith? Beloved Ilmater, we... int... Hold on... We ask your bless... up... Damn it! Intercede on beha... ha... Lord of Mercy, grant clemen... mmm... men... *DIE!*~ */
  IF ~~ THEN DO ~SetGlobalTimer("CD_voice_tax_purposes","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.2
  SAY #10446 /* ~In Ilmater's absence, we serve only Poquelin! His word supercedes the gospel. Now, blasphemers, you will suffer under the blade of the Voice!~ */
  IF ~~ THEN DO ~SetGlobalTimer("CD_voice_tax_purposes","GLOBAL",1)
~ EXIT
END

IF ~  NumTimesTalkedToGT(0)
GlobalLT("Voice_Quest","GLOBAL",2)
~ THEN BEGIN 6 // from:
  SAY #10447 /* ~Blasphemers, suffer again under the blade of the Voice! Suffer!~ */
  IF ~~ THEN REPLY #10448 /* ~We shall see about that.~ */ DO ~SetGlobalTimer("CD_voice_tax_purposes","GLOBAL",1)
~ EXIT
END

IF ~  GlobalGT("Voice_Quest","GLOBAL",1)
~ THEN BEGIN 7 // from:
  SAY #10449 /* ~Cou... cout-t-ter... v-vam... b-brace...~ */
  IF ~~ THEN EXIT
END
