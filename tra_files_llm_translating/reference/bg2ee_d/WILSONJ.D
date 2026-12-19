// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : WILSONJ.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~WILSONJ~

IF ~~ THEN BEGIN 0 // from:
  SAY #102287 /* ~Roar!~ */
  IF ~~ THEN EXTERN ~TRGYP02~ 30
END

IF ~~ THEN BEGIN 1 // from:
  SAY #102286 /* ~GROWL.~ */
  IF ~True()~ THEN EXTERN ~PLAYER1~ 53
  IF ~IsValidForPartyDialog("Anomen")
Global("AnomenRomanceActive","GLOBAL",2)~ THEN EXTERN ~PLAYER1~ 52
  IF ~IsValidForPartyDialog("Aerie")
Global("AerieRomanceActive","GLOBAL",2)~ THEN EXTERN ~PLAYER1~ 51
  IF ~IsValidForPartyDialog("Viconia")
Global("ViconiaRomanceActive","GLOBAL",2)~ THEN EXTERN ~PLAYER1~ 50
  IF ~IsValidForPartyDialog("Jaheira")
Global("JaheiraRomanceActive","GLOBAL",2)~ THEN EXTERN ~PLAYER1~ 49
  IF ~IsValidForPartyDialog("Anomen")
!Global("AnomenRomanceActive","GLOBAL",2)~ THEN EXTERN ~PLAYER1~ 48
  IF ~IsValidForPartyDialog("Aerie")
!Global("AerieRomanceActive","GLOBAL",2)~ THEN EXTERN ~PLAYER1~ 47
  IF ~IsValidForPartyDialog("Viconia")
!Global("ViconiaRomanceActive","GLOBAL",2)~ THEN EXTERN ~PLAYER1~ 46
  IF ~IsValidForPartyDialog("Jaheira")
!Global("JaheiraRomanceActive","GLOBAL",2)~ THEN EXTERN ~PLAYER1~ 45
  IF ~IsValidForPartyDialog("Cernd")~ THEN EXTERN ~PLAYER1~ 44
  IF ~IsValidForPartyDialog("Nalia")~ THEN EXTERN ~PLAYER1~ 43
  IF ~IsValidForPartyDialog("Korgan")~ THEN EXTERN ~PLAYER1~ 42
  IF ~IsValidForPartyDialog("Keldorn")~ THEN EXTERN ~PLAYER1~ 41
  IF ~IsValidForPartyDialog("HaerDalis")~ THEN EXTERN ~PLAYER1~ 40
  IF ~IsValidForPartyDialog("Edwin")~ THEN EXTERN ~PLAYER1~ 39
  IF ~IsValidForPartyDialog("Jan")~ THEN EXTERN ~PLAYER1~ 38
  IF ~IsValidForPartyDialog("Mazzy")~ THEN EXTERN ~PLAYER1~ 37
  IF ~IsValidForPartyDialog("Valygar")~ THEN EXTERN ~PLAYER1~ 36
  IF ~IsValidForPartyDialog("Minsc")~ THEN EXTERN ~PLAYER1~ 35
  IF ~IsValidForPartyDialog("Imoen2")~ THEN EXTERN ~PLAYER1~ 34
  IF ~  InParty("rasaad")
IsValidForPartyDialogue("rasaad")
InMyArea("rasaad")
!Global("RasaadRomanceActive","GLOBAL",2)
Global("OHR_TreeofLife","GLOBAL",0)
~ THEN EXTERN ~PLAYER1~ 55
  IF ~  InParty("rasaad")
IsValidForPartyDialogue("rasaad")
InMyArea("rasaad")
Global("RasaadRomanceActive","GLOBAL",2)
Global("OHR_TreeofLife","GLOBAL",0)
~ THEN EXTERN ~PLAYER1~ 56
END

IF ~~ THEN BEGIN 2 // from:
  SAY #102290 /* ~Snort.~ */
  IF ~~ THEN EXTERN ~PPDESH~ 36
END

IF ~~ THEN BEGIN 3 // from:
  SAY #102292 /* ~Snuffle snuffle growl.~ */
  IF ~~ THEN REPLY #102295 /* ~Yes, I agree completely. And the shirt? Far too much.~ */ EXTERN ~PPDESH~ 37
END

IF ~~ THEN BEGIN 4 // from:
  SAY #102276 /* ~Snort snrff roar!~ */
  IF ~~ THEN EXTERN ~SARVOLO~ 45
END

IF ~~ THEN BEGIN 5 // from:
  SAY #102280 /* ~Snuffle snuffle growl.~ */
  IF ~~ THEN EXTERN ~SARVOLO~ 48
END

IF ~~ THEN BEGIN 6 // from:
  SAY #89477 /* ~Grrrrargh!~ */
  IF ~~ THEN EXTERN ~OHNZAVIA~ 14
END

IF ~~ THEN BEGIN 7 // from:
  SAY #89479 /* ~Groooargh! Grrr!~ */
  IF ~~ THEN EXTERN ~OHNZAVIA~ 15
END

IF ~~ THEN BEGIN 8 // from:
  SAY #89486 /* ~Grrrowl!~ */
  IF ~~ THEN EXTERN ~OHNZAVIA~ 18
END

IF ~~ THEN BEGIN 9 // from:
  SAY #93115 /* ~Grrrr! Grrrrrragh!~ */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN EXTERN ~NEERAJ~ 92
END

IF ~~ THEN BEGIN 10 // from:
  SAY #93567 /* ~Grrrrragh!~ */
  IF ~~ THEN EXIT
END
