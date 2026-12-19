// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GUARD1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GUARD1~

IF ~Global("Backroom","GLOBAL",1)~ THEN BEGIN 0 // from:
  SAY #16187 /* ~Lehtinan is lettin' you into the back, eh? That's just fine. Be no trouble an' I won't hafta break yer head, aye?~ */
  IF ~~ THEN EXIT
END

IF ~Global("Backroom","GLOBAL",0)~ THEN BEGIN 1 // from:
  SAY #16188 /* ~Beat it. I ain't here t' chat up the customers. If you want somethin', go speak to Lehtinan.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("Lehtinan")
~ THEN BEGIN 2 // from:
  SAY #16191 /* ~I'm just here to watch over the place, now, an' make sure things don't get outta hand. Don't bother me none who's in charge.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #24947 /* ~Er... ah... yes, ma'am. Right away, ma'am...~ */
  IF ~~ THEN DO ~SetGlobal("TianaMove","GLOBAL",2)
OpenDoor("DOOR25")
~ EXIT
END
