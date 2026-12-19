// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BFISHER1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BFISHER1~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #4 /* Triggers after states #: 7 6 5 4 even though they appear after this state */
~RandomNum(4,1)
~ THEN BEGIN 0 // from:
  SAY #26245 /* ~The catch has been mighty poor around here o' late. Makes it hard for a poor fisherman to earn a living, it does.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 7 6 5 4 even though they appear after this state */
~RandomNum(4,2)
~ THEN BEGIN 1 // from:
  SAY #26246 /* ~Don't mind the smell... it's just a bit o' the last catch rubbed off on me.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 /* Triggers after states #: 7 6 5 4 even though they appear after this state */
~RandomNum(4,3)
~ THEN BEGIN 2 // from:
  SAY #26247 /* ~Out on the boats all day... I think I'll be headin' down to the Five Flagons for a pint or two, aye?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #7 /* Triggers after states #: 7 6 5 4 even though they appear after this state */
~RandomNum(4,4)
~ THEN BEGIN 3 // from:
  SAY #26248 /* ~Does ye know we encountered a huge beastie on me fishing boat last week? Survived it, we did. Helm must be watchin' over us.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~Global("InteractAerie","LOCALS",0)
InParty("Aerie")
!StateCheck("Aerie",STATE_SLEEPING)
RandomNum(2,1)
~ THEN BEGIN 4 // from:
  SAY #26251 /* ~Aye now... why are ye looking so crossed-eye at me, hm?~ */
  IF ~~ THEN DO ~SetGlobal("InteractAerie","LOCALS",1)
~ EXTERN ~AERIEJ~ 31
END

IF WEIGHT #1 ~Global("InteractCernd","LOCALS",0)
InParty("Cernd")
!StateCheck("Cernd",STATE_SLEEPING)
RandomNum(2,1)
~ THEN BEGIN 5 // from:
  SAY #26254 /* ~I don't know where all the bloody fish have gone. Nets have been empty o' late.~ */
  IF ~~ THEN DO ~SetGlobal("InteractCernd","LOCALS",1)
~ EXTERN ~CERNDJ~ 77
END

IF WEIGHT #2 ~Global("InteractEdwin","LOCALS",0)
IsValidForPartyDialog("Edwin")
RandomNum(2,1)~ THEN BEGIN 6 // from:
  SAY #48689 /* ~*sigh* I tells ye, what I wouldn't give t' be able to just twiddle me fingers and conjure up some fish. The fishin's just been too bloody hard lately.~ */
  IF ~~ THEN DO ~SetGlobal("InteractEdwin","LOCALS",1)~ EXTERN ~EDWINJ~ 54
END

IF WEIGHT #3 ~Global("InteractAnomen","LOCALS",0)
IsValidForPartyDialog("Anomen")
RandomNum(2,1)~ THEN BEGIN 7 // from:
  SAY #48695 /* ~Aaaah, the gods must have somethin' against me, truly. I work an' work, but we be nothin' ever but poor, poor, poor! Bloody gods!~ */
  IF ~~ THEN DO ~SetGlobal("InteractAnomen","LOCALS",1)~ EXTERN ~ANOMENJ~ 191
END
