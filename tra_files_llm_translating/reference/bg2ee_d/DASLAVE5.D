// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DASLAVE5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DASLAVE5~

IF ~RandomNum(2,1)~ THEN BEGIN 0 // from:
  SAY #56896 /* ~Get away from me! Get away from me, you horrible creatures!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(2,2)~ THEN BEGIN 1 // from:
  SAY #56897 /* ~You killed my husband! Damn you all to the Abyss!~ */
  IF ~~ THEN EXIT
END
