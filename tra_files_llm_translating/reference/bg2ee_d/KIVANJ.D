// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KIVANJ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KIVANJ~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 3 2 even though they appear after this state */
~HappinessLT(Myself,0)
~ THEN BEGIN 0 // from:
  SAY #16635 /* ~Oh... I see. Of course, my lord. I... hope my companionship will please you.~ */
  IF ~~ THEN DO ~LeaveParty()
Enemy()
~ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 3 2 even though they appear after this state */
~True()
~ THEN BEGIN 1 // from:
  SAY #16636 /* ~Bless you, my lord. It is too much to hope for, but I wish you well.~ */
  IF ~~ THEN DO ~LeaveParty()
SetDialog("KivanP")
~ EXIT
END

IF WEIGHT #0 ~GlobalTimerExpired("Kivan","GLOBAL")
Global("FindBandits","GLOBAL",0)
~ THEN BEGIN 2 // from:
  SAY #17225 /* ~Green is my preference.~ */
  IF ~~ THEN DO ~SetGlobalTimer("Kivan","GLOBAL",FIVE_DAYS)
SetGlobal("FindBandits","GLOBAL",1)
~ EXIT
END

IF WEIGHT #1 ~GlobalTimerExpired("Kivan","GLOBAL")
Global("FindBandits","GLOBAL",1)
~ THEN BEGIN 3 // from:
  SAY #17226 /* ~Black is preferable to any other.~ */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
END
