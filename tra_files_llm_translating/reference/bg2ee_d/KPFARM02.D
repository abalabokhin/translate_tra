// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KPFARM02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KPFARM02~

IF ~~ THEN BEGIN 0 // from:
  SAY #40583 /* ~My son was killed! The water came so quickly... it was all we could do to get away with our lives!~ */
  IF ~~ THEN EXTERN ~KPFARM04~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #40586 /* ~Oh, there's no need to talk like that... I'm sure <PRO_LADYLORD> <CHARNAME> is willing to help us, to do what's right...~ */
  IF ~~ THEN EXTERN ~KPFARM03~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #40595 /* ~Thank you...~ */
  IF ~~ THEN EXTERN ~KPFARM04~ 1
END

IF ~~ THEN BEGIN 3 // from:
  SAY #40603 /* ~You have been more than fair with us, my <PRO_LADYLORD>. How can we ever thank you for all that you have done?~ */
  IF ~~ THEN EXTERN ~KPFARM01~ 3
END

IF ~~ THEN BEGIN 4 // from:
  SAY #40607 /* ~I... I just want you to know, <PRO_LADYLORD> <CHARNAME>, that I think you've done... a fine job. Better than we thought you would...~ */
  IF ~~ THEN EXTERN ~KPFARM04~ 3
END
