// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : NALIA25J.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~NALIA25J~

IF ~~ THEN BEGIN 0 // from:
  SAY #67765 /* ~I applaud her efforts. It's the duty and privilege of us of the upper classes to aid the less fortunate by taking them under our protection.~ */
  IF ~~ THEN EXTERN ~SARBAR01~ 8
END

IF ~~ THEN BEGIN 1 // from:
  SAY #67909 /* ~Hm. You would be powerful, <CHARNAME>, but what would you use the power for? What will it use *you* for?~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #67910 /* ~I might accept the power of an evil god if I thought I could help people... but I won't fool myself. I would be tempted by the taint just like anyone else. But you know more about yourself than I do.~ */
  IF ~True()~ THEN EXTERN ~FINSOL01~ 28
  IF ~IsValidForPartyDialog("Valygar")
Global("ValygarRomanceActive","GLOBAL",2)~ THEN EXTERN ~VALYG25J~ 3
  IF ~IsValidForPartyDialog("Anomen")
Global("AnomenRomanceActive","GLOBAL",2)~ THEN EXTERN ~ANOME25J~ 11
  IF ~IsValidForPartyDialog("Viconia")
Global("ViconiaRomanceActive","GLOBAL",2)~ THEN EXTERN ~VICON25J~ 8
  IF ~IsValidForPartyDialog("Aerie")
Global("AerieRomanceActive","GLOBAL",2)~ THEN EXTERN ~AERIE25J~ 9
  IF ~IsValidForPartyDialog("Jaheira")
Global("JaheiraRomanceActive","GLOBAL",2)~ THEN EXTERN ~JAHEI25J~ 9
  IF ~IsValidForPartyDialog("Valygar")
!Global("ValygarRomanceActive","GLOBAL",2)~ THEN EXTERN ~VALYG25J~ 2
  IF ~IsValidForPartyDialog("Anomen")
!Global("AnomenRomanceActive","GLOBAL",2)~ THEN EXTERN ~ANOME25J~ 10
  IF ~IsValidForPartyDialog("Viconia")
!Global("ViconiaRomanceActive","GLOBAL",2)~ THEN EXTERN ~VICON25J~ 6
  IF ~IsValidForPartyDialog("Aerie")
!Global("AerieRomanceActive","GLOBAL",2)~ THEN EXTERN ~AERIE25J~ 7
  IF ~IsValidForPartyDialog("Jaheira")
!Global("JaheiraRomanceActive","GLOBAL",2)~ THEN EXTERN ~JAHEI25J~ 7
  IF ~IsValidForPartyDialog("Imoen2")~ THEN EXTERN ~IMOEN25J~ 15
  IF ~IsValidForPartyDialog("Sarevok")
!Alignment("Sarevok",MASK_EVIL)~ THEN EXTERN ~SAREV25J~ 2
  IF ~IsValidForPartyDialog("Sarevok")
Alignment("Sarevok",MASK_EVIL)~ THEN EXTERN ~SAREV25J~ 3
  IF ~IsValidForPartyDialog("Minsc")~ THEN EXTERN ~MINSC25J~ 0
END

IF ~~ THEN BEGIN 3 // from:
  SAY #70378 /* ~Well, that's hardly the kind of gratitude I would have expected! Sometimes, helping people just doesn't seem worth the effort.~ */
  IF ~~ THEN EXTERN ~YAGCON~ 8
  IF ~IsValidForPartyDialog("HaerDalis")~ THEN EXTERN ~HAERD25J~ 3
END

IF ~~ THEN BEGIN 4 // from:
  SAY #70382 /* ~Stealing isn't right, but she couldn't just let those people starve!~ */
  IF ~~ THEN EXTERN ~AMMAYOR~ 6
END

IF ~~ THEN BEGIN 5 // from:
  SAY #70417 /* ~What a gruesome fate! It's madmen like Carston that give all us magic-users a bad name.~ */
  IF ~~ THEN EXTERN ~GORAPR~ 11
  IF ~IsValidForPartyDialog("Valygar")~ THEN EXTERN ~VALYG25J~ 13
  IF ~IsValidForPartyDialog("Edwin")~ THEN EXTERN ~EDWIN25J~ 2
END

IF ~~ THEN BEGIN 6 // from:
  SAY #70473 /* ~A deal? Be careful, <CHARNAME>. There is no telling what kind of deal may be offered by the dead... and this is no ordinary ghost, now, is it?~ */
  IF ~~ THEN EXTERN ~SAREV25A~ 14
END

IF ~~ THEN BEGIN 7 // from:
  SAY #70491 /* ~I'd suspect that Sarevok tells the truth. About the power of an oath spoken to you in this place that you created, at any rate. I think we can trust him... for what it's worth.~ */
  IF ~True()~ THEN EXIT
  IF ~IsValidForPartyDialog("Mazzy")~ THEN EXTERN ~MAZZY25J~ 4
  IF ~IsValidForPartyDialog("Edwin")~ THEN EXTERN ~EDWIN25J~ 4
  IF ~IsValidForPartyDialog("Cernd")~ THEN EXTERN ~CERND25J~ 5
END

IF ~~ THEN BEGIN 8 // from:
  SAY #70509 /* ~I would expect that you would treat the lives of those who may be affected by this decision with a bit more weight, bard. Is it truly such a laughing matter?~ */
  IF ~~ THEN EXTERN ~HAERD25J~ 8
END

IF ~~ THEN BEGIN 9 // from:
  SAY #70516 /* ~Oh, you have a bad feeling now, do you? It's a little late for that. It may be a little late for anything.~ */
  IF ~~ THEN EXTERN ~IMOEN25J~ 28
END

IF ~~ THEN BEGIN 10 // from:
  SAY #70556 /* ~Careful, <CHARNAME>. This old woman is no ordinary hermit... I can sense her power even from here. Perhaps she can help us, but be cautious still.~ */
  IF ~~ THEN EXTERN ~HGNYA01~ 7
END

IF ~~ THEN BEGIN 11 // from:
  SAY #71312 /* ~This girl cannot like what she is doing! This siege has forced her into this horrible life!~ */
  IF ~~ THEN EXTERN ~SARPRO01~ 2
  IF ~IsValidForPartyDialog("HaerDalis")~ THEN EXTERN ~HAERD25J~ 14
END

IF ~~ THEN BEGIN 12 // from:
  SAY #71637 /* ~Oh, good grief. You *must* be kidding me.~ */
  IF ~~ THEN EXTERN ~SARVOLO~ 9
END

IF ~~ THEN BEGIN 13 // from:
  SAY #72573 /* ~Even if we intend to perform this wizard's task ourselves, we should still restore these unfortunate adventurers to life.~ */
  IF ~~ THEN EXTERN ~BAZEYE01~ 27
END

IF ~  Global("OHD_homeagain","OH5400",1)
~ THEN BEGIN 14 // from:
  SAY #92239 /* ~That was— I mean, it's just— Lunia, you know? WOW.~ */
  IF ~~ THEN DO ~SetGlobal("OHD_homeagain","OH5400",2)
~ EXIT
  IF ~  IfValidForPartyDialogue("jan")
~ THEN EXTERN ~JAN25J~ 22
  IF ~  IfValidForPartyDialogue("valygar")
~ THEN EXTERN ~VALYG25J~ 27
END
