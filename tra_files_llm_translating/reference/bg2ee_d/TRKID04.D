// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRKID04.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRKID04~

IF ~!Dead("cefald01")~ THEN BEGIN 0 // from:
  SAY #44420 /* ~Eeek!~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
Global("geniesgone","GLOBAL",0)
RandomNum(2,1)~ THEN BEGIN 1 // from:
  SAY #44421 /* ~Are you a genie? The genies are rich and powerful, you know.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
Global("geniesgone","GLOBAL",0)
RandomNum(2,2)~ THEN BEGIN 2 // from:
  SAY #44422 /* ~Did you know that the High Merchant is scared of the genies? I did.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
Global("geniesgone","GLOBAL",1)
RandomNum(2,1)~ THEN BEGIN 3 // from:
  SAY #44423 /* ~Wow... you saved Trademeet, didn't you? Didn't you?~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
Global("geniesgone","GLOBAL",1)
RandomNum(2,2)~ THEN BEGIN 4 // from:
  SAY #44424 /* ~*giggle*~ */
  IF ~~ THEN EXIT
END
