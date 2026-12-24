// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDTSMESS.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDTSMESS~

IF ~  Global("bd_123_delivery_progress","locals",0)
~ THEN BEGIN 0 // from:
  SAY #43080 /* ~<CHARNAME>? У меня сообщение для <CHARNAME>.~ */
  IF ~~ THEN REPLY #43081 /* ~Это я.~ */ GOTO 1
  IF ~~ THEN REPLY #43082 /* ~Что за сообщение?~ */ GOTO 1
  IF ~~ THEN REPLY #43083 /* ~Что ж, передай его мне.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #43084 /* ~Цолак благодарит тебя за помощь и попросил меня отдать тебе эту брошь в качестве награды.~ */
  IF ~~ THEN DO ~AddJournalEntry(61715,QUEST_DONE)
GiveItem("bdioun01",LastTalkedToBy)
SetGlobal("bd_123_delivery_progress","locals",1)
AddexperienceParty(9000)
EscapeArea()
~ EXIT
END
