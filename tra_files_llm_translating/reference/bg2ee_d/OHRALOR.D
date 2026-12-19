// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRALOR.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRALOR~

IF ~  AreaCheck("OH4100")
IfValidForPartyDialogue("RASAAD")
Global("OHR_RASAAD_TFT","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #80353 /* ~I have many names, many faces, many secrets. Consider yourself lucky, Rasaad. You have wrested a truth from me.~ [OH80353] */
  IF ~~ THEN EXTERN ~OHRDMH2~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #80355 /* ~My followers? My followers are strong and steadfast in their faith. The Order of the Dark Moon has no place for those who would turn to heresy.~ [OH80355] */
  IF ~~ THEN REPLY #80356 /* ~What kind of villain seeks to corrupt his own followers?~ */ EXTERN ~RASAADJ~ 637
  IF ~~ THEN REPLY #80357 /* ~With a leader as lovably huggable as you, I can't imagine why they'd want to turn from the Dark Moon.~ */ GOTO 5
  IF ~~ THEN REPLY #80358 /* ~He used the Twofold Trust to lure those who would turn against him. Instead of betraying Shar, they betrayed themselves... Ingenious.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from:
  SAY #80365 /* ~Fools! There is no Twofold Goddess! There is only Shar, the one true goddess of the night! Slay them!~ [OH80365] */
  IF ~~ THEN DO ~AddJournalEntry(85085,INFO)
AddJournalEntry(85086,QUEST_DONE)
SetGlobal("OHR_PLOT","GLOBAL",5)
UnhideGUI()
EndCutSceneMode()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #80366 /* ~Slay the heretics! KILL THEM ALL!~ [OH80366] */
  IF ~~ THEN DO ~AddJournalEntry(85085,INFO)
AddJournalEntry(85086,QUEST_DONE)
SetGlobal("OHR_PLOT","GLOBAL",5)
UnhideGUI()
EndCutSceneMode()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #80367 /* ~I'm glad you think so. Now, in the name of Shar, the one true goddess of the night—die!~ [OH80367] */
  IF ~~ THEN DO ~AddJournalEntry(85085,INFO)
AddJournalEntry(85086,QUEST_DONE)
SetGlobal("OHR_PLOT","GLOBAL",5)
UnhideGUI()
EndCutSceneMode()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.1
  SAY #80368 /* ~Only fools reject the shadow queen's embrace! Fools... and corpses. Now die, for the one true goddess of the night!~ [OH80368] */
  IF ~~ THEN DO ~AddJournalEntry(85085,INFO)
AddJournalEntry(85086,QUEST_DONE)
SetGlobal("OHR_PLOT","GLOBAL",5)
UnhideGUI()
EndCutSceneMode()
EscapeArea()
~ EXIT
END

IF ~  AreaCheck("OH4100")
IfValidForPartyDialogue("RASAAD")
Global("OHR_RASAAD_TFT","GLOBAL",2)
!Dead("OHRMOCOM")
InMyArea("OHRMOCOM")
~ THEN BEGIN 6 // from:
  SAY #80377 /* ~I have many names, many faces, many secrets. Consider yourself lucky, Rasaad. You have wrested a truth from me.~ [OH80377] */
  IF ~~ THEN EXTERN ~OHRMOCOM~ 63
END

IF ~~ THEN BEGIN 7 // from:
  SAY #80379 /* ~My followers? My followers are strong and steadfast in their faith. The Order of the Dark Moon has no place for those who would turn to heresy.~ [OH80379] */
  IF ~~ THEN REPLY #80380 /* ~What kind of villain seeks to corrupt his own followers?~ */ EXTERN ~RASAADJ~ 643
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #80381 /* ~With a leader as lovably huggable as you, I can't imagine why they'd want to turn from the Dark Moon.~ */ EXTERN ~VICONIJ~ 335
  IF ~  !IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #80381 /* ~With a leader as lovably huggable as you, I can't imagine why they'd want to turn from the Dark Moon.~ */ GOTO 9
  IF ~~ THEN REPLY #80382 /* ~He used the Twofold Trust to lure those who would turn against him. Instead of betraying Shar, they betrayed themselves... Ingenious.~ */ GOTO 10
END

IF ~~ THEN BEGIN 8 // from:
  SAY #80389 /* ~Fools! There is no Twofold Goddess! There is only Shar, the one true goddess of the night! Slay them!~ [OH80389] */
  IF ~~ THEN DO ~SetGlobal("OHR_PLOT","GLOBAL",5)
UnhideGUI()
EndCutSceneMode()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.2
  SAY #80390 /* ~Slay the heretics! KILL THEM ALL!~ [OH80390] */
  IF ~~ THEN DO ~SetGlobal("OHR_PLOT","GLOBAL",5)
UnhideGUI()
EndCutSceneMode()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 7.3
  SAY #80391 /* ~I'm glad you think so. Now, in the name of Shar, the one true goddess of the night—die!~ [OH80391] */
  IF ~~ THEN DO ~SetGlobal("OHR_PLOT","GLOBAL",5)
UnhideGUI()
EndCutSceneMode()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #87264 /* ~Who is this who speaks to me now?~ [OH87264] */
  IF ~~ THEN EXTERN ~VICONIJ~ 336
END

IF ~~ THEN BEGIN 12 // from:
  SAY #87266 /* ~So you say now, but who did Viconia DeVir declare loyalty to an hour past?~ [OH87266] */
  IF ~~ THEN EXTERN ~VICONIJ~ 337
END

IF ~~ THEN BEGIN 13 // from:
  SAY #87268 /* ~Then prove your loyalty to Shar. Strike her enemies down!~ [OH87268] */
  IF ~~ THEN EXTERN ~VICONIJ~ 339
  IF ~  OR(3)
CheckStatGT(Player1,14,CHR)
Global("ViconiaRomanceActive","GLOBAL",1)
Global("ViconiaRomanceActive","GLOBAL",2)
~ THEN EXTERN ~VICONIJ~ 338
END

IF ~~ THEN BEGIN 14 // from:
  SAY #87271 /* ~Your inaction damns you, DeVir! ATTACK!~ [OH87270] */
  IF ~~ THEN DO ~SetGlobal("OHR_PLOT","GLOBAL",5)
UnhideGUI()
EndCutSceneMode()
EscapeArea()
~ EXIT
END

IF ~  AreaCheck("OH4100")
IfValidForPartyDialogue("RASAAD")
Global("OHR_RASAAD_TFT","GLOBAL",3)
~ THEN BEGIN 15 // from:
  SAY #80403 /* ~I have many names, many faces, many secrets. Consider yourself lucky, Rasaad. You have wrested a truth from me.~ [OH80403] */
  IF ~  !IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #80420 /* ~Darathon really was Alorgoth? You're kidding me.~ */ EXTERN ~RASAADJ~ 652
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #80420 /* ~Darathon really was Alorgoth? You're kidding me.~ */ EXTERN ~VICONIJ~ 353
  IF ~  !IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #80421 /* ~So Darathon actually was Alorgoth? Excellent. Let's kill him.~ */ GOTO 17
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #80421 /* ~So Darathon actually was Alorgoth? Excellent. Let's kill him.~ */ EXTERN ~VICONIJ~ 354
END

IF ~~ THEN BEGIN 16 // from:
  SAY #80409 /* ~My followers? My followers are strong and steadfast in their faith. The Order of the Dark Moon has no place for those who would turn to heresy.~ [OH80409] */
  IF ~~ THEN REPLY #80410 /* ~What manner of villain seeks to corrupt his own followers?~ */ EXTERN ~RASAADJ~ 654
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #80411 /* ~With a leader as lovably huggable as you, I can't imagine why they'd want to turn from the Dark Moon.~ */ EXTERN ~VICONIJ~ 355
  IF ~  !IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #80411 /* ~With a leader as lovably huggable as you, I can't imagine why they'd want to turn from the Dark Moon.~ */ GOTO 23
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #80412 /* ~He used the Twofold Trust to lure those who would turn against him. Instead of betraying Shar, they betrayed themselves... Ingenious.~ */ EXTERN ~VICONIJ~ 355
  IF ~  !IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #80412 /* ~He used the Twofold Trust to lure those who would turn against him. Instead of betraying Shar, they betrayed themselves... Ingenious.~ */ GOTO 24
END

IF ~~ THEN BEGIN 17 // from: 15.2
  SAY #80423 /* ~Consider yourself lucky, Rasaad. You have wrested a truth from me.~ [OH80423] */
  IF ~~ THEN EXTERN ~RASAADJ~ 653
END

IF ~~ THEN BEGIN 18 // from:
  SAY #80425 /* ~My followers? My followers are strong and steadfast in their faith. The Order of the Dark Moon has no place for those who would turn to heresy.~ [OH80425] */
  IF ~~ THEN REPLY #80426 /* ~What kind of villain seeks to corrupt his own followers?~ */ EXTERN ~RASAADJ~ 654
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #80427 /* ~With a leader as lovably huggable as you, I can't imagine why they'd want to turn from the Dark Moon.~ */ EXTERN ~VICONIJ~ 355
  IF ~  !IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #80427 /* ~With a leader as lovably huggable as you, I can't imagine why they'd want to turn from the Dark Moon.~ */ GOTO 23
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #80428 /* ~He used the Twofold Trust to lure those who would turn against him. Instead of betraying Shar, they betrayed themselves... Ingenious.~ */ EXTERN ~VICONIJ~ 355
  IF ~  !IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #80428 /* ~He used the Twofold Trust to lure those who would turn against him. Instead of betraying Shar, they betrayed themselves... Ingenious.~ */ GOTO 24
END

IF ~~ THEN BEGIN 19 // from:
  SAY #87287 /* ~Who is this who speaks to me now?~ [OH87287] */
  IF ~~ THEN EXTERN ~VICONIJ~ 356
END

IF ~~ THEN BEGIN 20 // from:
  SAY #87288 /* ~So you say now, but who did Viconia DeVir declare loyalty to an hour past?~ [OH87288] */
  IF ~~ THEN EXTERN ~VICONIJ~ 357
END

IF ~~ THEN BEGIN 21 // from:
  SAY #87290 /* ~Then prove your loyalty to Shar. Strike her enemies down!~ [OH87290] */
  IF ~~ THEN EXTERN ~VICONIJ~ 359
  IF ~  OR(3)
CheckStatGT(Player1,14,CHR)
Global("ViconiaRomanceActive","GLOBAL",1)
Global("ViconiaRomanceActive","GLOBAL",2)
~ THEN EXTERN ~VICONIJ~ 358
END

IF ~~ THEN BEGIN 22 // from:
  SAY #87293 /* ~Your inaction damns you, DeVir! ATTACK!~ [OH87293] */
  IF ~~ THEN DO ~SetGlobal("OHR_PLOT","GLOBAL",5)
UnhideGUI()
EndCutSceneMode()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 23 // from: 16.2 18.2
  SAY #80430 /* ~Slay the heretics! KILL THEM ALL!~ [OH80430] */
  IF ~~ THEN DO ~SetGlobal("OHR_PLOT","GLOBAL",5)
UnhideGUI()
EndCutSceneMode()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 24 // from: 16.4 18.4
  SAY #80431 /* ~I'm glad you think so. But I must admit you've taken the wind from my sails somewhat. It was a major effort, luring my enemies into view, and you kill them all before I can arrange to have them all killed. Ah well... I'll take what solace I can in watching you die in the heretics' place. Kill them.~ [OH80431] */
  IF ~~ THEN DO ~SetGlobal("OHR_PLOT","GLOBAL",5)
UnhideGUI()
EndCutSceneMode()
EscapeArea()
~ EXIT
END
