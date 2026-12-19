// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRBRAIT.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRBRAIT~

IF ~~ THEN BEGIN 0 // from:
  SAY #84870 /* ~You'll get your money, Torcadahl. You don't need to be concerned about that.~ */
  IF ~~ THEN EXTERN ~OHRTORCA~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #84872 /* ~How did you find out about the crystals?~ */
  IF ~~ THEN EXTERN ~OHRTORCA~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #84874 /* ~Alorgoth's plans are no concern of yours, mercenary.~ */
  IF ~~ THEN GOTO 3
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~RASAA25J~ 186
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #84876 /* ~Only the true servants of Shar are permitted into the mines. You just do your job and keep the dwarves from reclaiming their home.~ */
  IF ~~ THEN EXTERN ~OHRTORCA~ 3
END

IF ~~ THEN BEGIN 4 // from:
  SAY #84878 /* ~Your job is to do as Alorgoth commands—~ */
  IF ~~ THEN EXTERN ~OHRTORCA~ 4
END

IF ~~ THEN BEGIN 5 // from:
  SAY #84880 /* ~You know full well you're not permitted in the mine.~ */
  IF ~~ THEN EXTERN ~OHRTORCA~ 5
END

IF ~~ THEN BEGIN 6 // from:
  SAY #84887 /* ~Kill <PRO_HIMHER>! Kill <PRO_HIMHER> now!~ */
  IF ~~ THEN DO ~SetGlobal("OHR_TOB_SHRN_ALARM","GLOBAL",1)
Enemy()
PlaySound("ALARM1")
~ EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #84888 /* ~You, here? Kill <PRO_HIMHER>! Kill <PRO_HIMHER> now!~ */
  IF ~~ THEN DO ~SetGlobal("OHR_TOB_SHRN_ALARM","GLOBAL",1)
Enemy()
PlaySound("ALARM1")
~ EXIT
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN DO ~SetGlobal("OHR_TOB_SHRN_ALARM","GLOBAL",1)
Enemy()
PlaySound("ALARM1")
~ EXTERN ~RASAA25J~ 187
END
