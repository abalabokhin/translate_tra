// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRDMH2.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRDMH2~

IF ~~ THEN BEGIN 0 // from:
  SAY #80327 /* ~What madness is this?~ */
  IF ~~ THEN REPLY #80328 /* ~Who is that?~ */ EXTERN ~OHRDMH1~ 1
  IF ~~ THEN REPLY #80329 /* ~Meet the new lunacy, same as the old lunacy.~ */ EXTERN ~OHRMOCOM~ 61
  IF ~~ THEN REPLY #80330 /* ~Still your wagging tongue, monk! I would know who addresses us.~ */ EXTERN ~OHRDMH1~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #80343 /* ~No! NO!~ */
  IF ~~ THEN EXTERN ~OHRDMH1~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #80348 /* ~Please, no, this cannot be happening... O Twofold Goddess, please, protect your humble servants...~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 635
END

IF ~~ THEN BEGIN 3 // from:
  SAY #80364 /* ~For the Twofold!~ */
  IF ~~ THEN EXTERN ~OHRALOR~ 2
END

IF ~~ THEN BEGIN 4 // from:
  SAY #80388 /* ~For the Twofold!~ */
  IF ~~ THEN EXTERN ~OHRALOR~ 8
END

IF ~  OR(2)
Global("ohr_watch_rasaad_mocom","oh4100",1)
Global("ohr_watch_rasaad_mocom","oh4100",4)
Dead("ohrmocom")
~ THEN BEGIN 5 // from:
  SAY #80618 /* ~The Master of Combat is slain!~ */
  IF ~~ THEN DO ~SetGlobal("ohr_watch_rasaad_mocom","oh4100",0)
ClearAllActions()
ActionOverride(Player1,MakeUnselectable(0))
ActionOverride(Player2,MakeUnselectable(0))
ActionOverride(Player3,MakeUnselectable(0))
ActionOverride(Player4,MakeUnselectable(0))
ActionOverride(Player5,MakeUnselectable(0))
ActionOverride(Player6,MakeUnselectable(0))
~ EXTERN ~RASAADJ~ 694
END

IF ~~ THEN BEGIN 6 // from:
  SAY #80617 /* ~He must be avenged! Death to the unbelievers!~ */
  IF ~~ THEN DO ~SetGlobal("ohr_watch_rasaad_mocom","oh4100",3)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #80620 /* ~I will follow you, Rasaad.~ */
  IF ~~ THEN EXTERN ~OHRDMH1~ 5
END

IF ~~ THEN BEGIN 8 // from:
  SAY #80623 /* ~All hail Rasaad! All hail Rasaad! All hail Rasaad!~ */
  IF ~~ THEN DO ~AddJournalEntry(85090,INFO)
AddJournalEntry(85091,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #80625 /* ~He must be avenged! Death to the unbelievers!~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 695
END

IF ~  AreaCheck("OH4100")
Global("OHR_PLOT","GLOBAL",5)
Global("ohr_sharrans_dead","oh4100",1)
Dead("ohrmocom")
~ THEN BEGIN 10 // from:
  SAY #80644 /* ~The Twofold Trust has prevailed! The goddess smiles twice upon us!~ */
  IF ~~ THEN DO ~ClearAllActions()
SetGlobal("OHR_PLOT","GLOBAL",6)
~ EXIT
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN DO ~ClearAllActions()
SetGlobal("OHR_PLOT","GLOBAL",6)
~ EXTERN ~RASAADJ~ 701
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN DO ~ClearAllActions()
SetGlobal("OHR_PLOT","GLOBAL",6)
~ EXTERN ~VICONIJ~ 371
END

IF ~  AreaCheck("OH4100")
Global("OHR_PLOT","GLOBAL",5)
Global("ohr_sharrans_dead","oh4100",1)
!Dead("ohrmocom")
~ THEN BEGIN 11 // from:
  SAY #80644 /* ~The Twofold Trust has prevailed! The goddess smiles twice upon us!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #80717 /* ~I will follow you, Rasaad.~ */
  IF ~~ THEN EXTERN ~OHRDMH1~ 9
END

IF ~~ THEN BEGIN 13 // from:
  SAY #80720 /* ~All hail Rasaad! All hail Rasaad! All hail Rasaad!~ */
  IF ~~ THEN DO ~AddJournalEntry(85089,INFO)
AddJournalEntry(85092,QUEST_DONE)
~ EXIT
END

IF ~  RandomNum(5,1)
GlobalLT("OHR_PLOT","GLOBAL",5)
~ THEN BEGIN 14 // from:
  SAY #95145 /* ~Be vigilant. The Dark Moon has eyes and ears everywhere.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,2)
GlobalLT("OHR_PLOT","GLOBAL",5)
~ THEN BEGIN 15 // from:
  SAY #95146 /* ~A pity that so many cannot see past the folly of their ways, refusing to bathe in the glory of the Twofold Goddess.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,3)
GlobalLT("OHR_PLOT","GLOBAL",5)
~ THEN BEGIN 16 // from:
  SAY #95147 /* ~The former Sun Soul disciples among us still have so much to learn. Their... convictions do not sway easily.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,4)
GlobalLT("OHR_PLOT","GLOBAL",5)
~ THEN BEGIN 17 // from:
  SAY #95149 /* ~These former Sun Soul monks... their combat training is pitiful. What use is someone that cannot take a simple beating?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,5)
GlobalLT("OHR_PLOT","GLOBAL",5)
~ THEN BEGIN 18 // from:
  SAY #95155 /* ~All these people, milling about. New faces every day. I don't like it. We were safer in the shadows.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,1)
GlobalGT("OHR_PLOT","GLOBAL",5)
~ THEN BEGIN 19 // from:
  SAY #95151 /* ~The Trust prevails over its enemies!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,2)
GlobalGT("OHR_PLOT","GLOBAL",5)
~ THEN BEGIN 20 // from:
  SAY #95152 /* ~Misguided faith has spelled their defeat.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,3)
GlobalGT("OHR_PLOT","GLOBAL",5)
~ THEN BEGIN 21 // from:
  SAY #95153 /* ~Together we have stood strong. Perhaps there is a truth to be gleaned from this.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,4)
GlobalGT("OHR_PLOT","GLOBAL",5)
~ THEN BEGIN 22 // from:
  SAY #95154 /* ~How long before another attack comes, and then another? We must be vigilant.~ */
  IF ~~ THEN EXIT
END
