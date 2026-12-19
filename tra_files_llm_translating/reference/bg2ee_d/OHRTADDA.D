// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRTADDA.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRTADDA~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #82809 /* ~Eat quickly, filth. There's work to be done.~ */
  IF ~~ THEN EXTERN ~OHRFIDDI~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #82811 /* ~Insolent guttersnipe! You'll feel the lash for that.~ */
  IF ~~ THEN GOTO 2
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN DO ~Enemy()
~ EXTERN ~RASAA25J~ 233
END

IF ~  See([PC])
~ THEN BEGIN 2 // from: 1.0
  SAY #82813 /* ~What—who are you?~ */
  IF ~  CheckStatGT(Player1,14,CHR)
CheckStatGT(Player1,15,STR)
~ THEN REPLY #82814 /* ~I am <CHARNAME>. And you have one chance to leave this room alive.~ */ DO ~SetGlobal("OHR_Taddaus_Done","OH4210",1)
EscapeArea()
~ EXIT
  IF ~  OR(2)
CheckStatLT(Player1,15,CHR)
CheckStatLT(Player1,16,STR)
~ THEN REPLY #82814 /* ~I am <CHARNAME>. And you have one chance to leave this room alive.~ */ GOTO 3
  IF ~~ THEN REPLY #82815 /* ~Nobody you ever wanted to meet.~ */ GOTO 3
  IF ~~ THEN REPLY #82816 /* ~I am the death of the Dark Moon order.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.1 2.2
  SAY #82817 /* ~You threaten one of Shar's chosen, <PRO_SIRMAAM>. For that, you will die.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.3
  SAY #82818 /* ~The Dark Moon will never die!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
