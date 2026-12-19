// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KALWRK01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KALWRK01~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #50174 /* ~Please, friend! If you be not an illusion, help me!~ */
  IF ~~ THEN EXIT
END

IF ~HP(Myself,1)
~ THEN BEGIN 1 // from:
  SAY #50177 /* ~All is madness! Most of these beasts are not even real. The darkness is what harms you! The darkness! The rest have no substance unless you allow them to have it! Ignore them!~ */
  IF ~~ THEN DO ~DestroyItem("MINHP1")
Kill(Myself)
~ EXIT
END
