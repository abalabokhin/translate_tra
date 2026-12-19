// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CSSUPP3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CSSUPP3~

IF ~~ THEN BEGIN 0 // from:
  SAY #20841 /* ~Aye! I wish to see!~ [CSSUP301] */
  IF ~~ THEN EXTERN ~CSGAAL~ 8
END

IF ~~ THEN BEGIN 1 // from:
  SAY #20845 /* ~I'll do as I wish! I want the truth! Show me the Unseeing Eye!~ [CSSUP302] */
  IF ~~ THEN EXTERN ~CSSUPP1~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #20850 /* ~Aye, if you do not wish to see the truth, that is your business.~ [CSSUP303] */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
~ EXTERN ~CSGAAL~ 11
END
