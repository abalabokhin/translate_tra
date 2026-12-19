// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KAGAIJ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KAGAIJ~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from:
  SAY #16782 /* ~*sniff* I'm sorry, <SIRMAAM>. I d-didn't mean to bother you.~ */
  IF ~~ THEN REPLY #16783 /* ~You will cease all hostilities! This is your only warning!~ */ JOURNAL #7045 /* ~Escaping the asylum

After the maze, I encountered Saemon Havarian again. I don't know if I can trust him, but he seemed genuine in abandoning Irenicus's unprofitable plans. He offered advice: If I am to challenge Irenicus, I will need an army, and there is one to be had in the asylum... the captive mages. Of course, I would be mad to free them, but he may have a point. Saemon left before I could question him further.~ */ GOTO 1
  IF ~~ THEN REPLY #16784 /* ~Who were you sent to find? Perhaps I can help.~ */ JOURNAL #7045 /* ~Escaping the asylum

After the maze, I encountered Saemon Havarian again. I don't know if I can trust him, but he seemed genuine in abandoning Irenicus's unprofitable plans. He offered advice: If I am to challenge Irenicus, I will need an army, and there is one to be had in the asylum... the captive mages. Of course, I would be mad to free them, but he may have a point. Saemon left before I could question him further.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #16785 /* ~That's terrible! Here, take 5 gold pieces. That should help you out a little.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 6 5 4 even though they appear after this state */
~HappinessLT(Myself,0)
~ THEN BEGIN 2 // from:
  SAY #16787 /* ~That's very sad, but I'm afraid I can't help you out. Excuse me.~ */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()~ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 6 5 4 even though they appear after this state */
~True()
~ THEN BEGIN 3 // from:
  SAY #16788 /* ~I've no interest in whiny brats or their petty problems.~ */
  IF ~~ THEN DO ~LeaveParty()
SetDialog("KagaiP")
~ EXIT
END

IF WEIGHT #0 ~GlobalTimerExpired("Kagain","GLOBAL")
Global("KagainCaravan","GLOBAL",0)
~ THEN BEGIN 4 // from:
  SAY #17227 /* ~Oh, very well. I will do what I can to assist you, Hendak, and free these slaves from their miserable existence.~ */
  IF ~~ THEN DO ~SetGlobalTimer("Kagain","GLOBAL",SEVEN_DAYS)
SetGlobal("KagainCaravan","GLOBAL",1)
~ EXIT
END

IF WEIGHT #1 ~GlobalTimerExpired("Kagain","GLOBAL")
Global("KagainCaravan","GLOBAL",1)
~ THEN BEGIN 5 // from:
  SAY #17228 /* ~I grow weary of your mewling, Hendak. Hopefully, I'll be out of earshot soon.~ */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
END

IF WEIGHT #2 ~Global("KagainCaravan","GLOBAL",2)
~ THEN BEGIN 6 // from:
  SAY #20686 /* ~Oh, is it that time already? I'm afraid I have to take point now. You know how <CHARNAME> is with keeping on schedule.~ */
  IF ~~ THEN DO ~SetGlobal("KagainCaravan","GLOBAL",3)
~ EXIT
END
