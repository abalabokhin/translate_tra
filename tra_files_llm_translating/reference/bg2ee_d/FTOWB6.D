// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FTOWB6.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FTOWB6~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8814 /* ~I need to know who captured me, for what purpose, and what they have in mind for Imoen.~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #8815 /* ~Why would you be so concerned over a prattling and addled teenager?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #8816 /* ~Annoying or not, she's the little sister I never had, and I love her like one.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #8817 /* ~Well, she has been my closest friend since childhood and a loyal companion. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #8996 /* ~Crying for the day her brave Cernd would return and take her away...~ */
  IF ~~ THEN EXIT
END
