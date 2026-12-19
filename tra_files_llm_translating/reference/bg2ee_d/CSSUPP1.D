// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CSSUPP1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CSSUPP1~

IF ~~ THEN BEGIN 0 // from:
  SAY #20831 /* ~Quiet! Listen to what he has t' say!~ [CSSUP101] */
  IF ~~ THEN EXTERN ~CSGAAL~ 6
END

IF ~~ THEN BEGIN 1 // from:
  SAY #20838 /* ~Bah! What has your god ever done for me, eh? Eh?! I'm poorer and no better off than I ever was!~ [CSSUP102] */
  IF ~~ THEN EXTERN ~CSHECK1~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #20846 /* ~Yes! Show me!~ [CSSUP103] */
  IF ~~ THEN EXTERN ~CSGAAL~ 10
END
