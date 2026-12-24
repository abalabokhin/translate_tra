// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDDOGW01.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDDOGW01~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #50805 /* ~Гаф!~ [WADOG01] */
  IF ~~ THEN GOTO 1
  IF ~  IsValidForPartyDialogue("KHALID")
~ THEN EXTERN ~BDKHALIJ~ 84
  IF ~  IsValidForPartyDialogue("JAHEIRA")
~ THEN EXTERN ~BDJAHEIJ~ 29
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #50808 /* ~Гаф!~ [WADOG08] */
  IF ~~ THEN GOTO 2
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN EXTERN ~BDMINSCJ~ 61
  IF ~  IsValidForPartyDialogue("MKHIIN")
~ THEN EXTERN ~BDMKHIIJ~ 70
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #50811 /* ~Гаф гаф!~ [WADOG04] */
  IF ~~ THEN GOTO 3
  IF ~  IsValidForPartyDialogue("DYNAHEIR")
~ THEN EXTERN ~BDDYNAHJ~ 96
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN EXTERN ~BDCORWIJ~ 73
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #50805 /* ~Гаф!~ [WADOG01] */
  IF ~~ THEN GOTO 4
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN EXTERN ~BDDORNJ~ 11
  IF ~  IsValidForPartyDialogue("SAFANA")
~ THEN EXTERN ~BDSAFANJ~ 54
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #50816 /* ~Р-р-р-р!~ [WADOG09] */
  IF ~~ THEN GOTO 5
  IF ~  IsValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~BDVICONJ~ 14
  IF ~  IsValidForPartyDialogue("BAELOTH")
~ THEN EXTERN ~BDBAELOJ~ 23
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #50808 /* ~Гаф!~ [WADOG08] */
  IF ~~ THEN GOTO 6
  IF ~  IsValidForPartyDialogue("GLINT")
~ THEN EXTERN ~BDGLINTJ~ 59
  IF ~  IsValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~BDRASAAJ~ 19
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #50811 /* ~Гаф гаф!~ [WADOG04] */
  IF ~~ THEN GOTO 7
  IF ~  IsValidForPartyDialogue("VOGHILN")
~ THEN EXTERN ~BDVOGHIJ~ 8
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #50816 /* ~Р-р-р-р!~ [WADOG09] */
  IF ~~ THEN DO ~AddexperienceParty(3000)
CreateCreature("bdchickw",[795.735],NW)
ActionOverride("bdchickw",PlaySound("amb_e39b"))
ActionOverride("bdchickw",EscapeAreaObject("sdd224"))
EscapeAreaObject("sdd224")
~ EXIT
END
