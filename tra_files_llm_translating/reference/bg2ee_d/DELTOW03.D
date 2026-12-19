// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DELTOW03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DELTOW03~

IF ~RandomNum(4,1)~ THEN BEGIN 0 // from:
  SAY #28988 /* ~*mumble* ...mmm... where be the lil serving wench?...~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,2)~ THEN BEGIN 1 // from:
  SAY #28990 /* ~*mumble* ...eh? Who be you? You nar be me wife, are ye? ...*shudder*... I nay'er want t' see that battleaxe tonight, aye?...~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,3)~ THEN BEGIN 2 // from:
  SAY #28992 /* ~*mumble* ...have a seat if ye likes...~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,4)~ THEN BEGIN 3 // from:
  SAY #28993 /* ~*mumble* ...buy me an ale, aye? ...~ */
  IF ~~ THEN EXIT
END
