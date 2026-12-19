// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNAVRUM.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNAVRUM~

IF ~  Global("OHN_wraith","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #98997 /* ~Neera!~ */
  IF ~~ THEN EXTERN ~NEERA25J~ 118
END

IF ~~ THEN BEGIN 1 // from:
  SAY #98998 /* ~Dearest Neera, how would you know? You left without a word the night after I gave you my heart.~ */
  IF ~~ THEN EXTERN ~NEERA25J~ 119
END

IF ~~ THEN BEGIN 2 // from:
  SAY #98999 /* ~Is it? I ask again—how do you know? You felt nothing for me. You did not want to know what became of me. You wanted me dead.~ */
  IF ~~ THEN EXTERN ~NEERA25J~ 120
END

IF ~~ THEN BEGIN 3 // from:
  SAY #99000 /* ~You never take anyone seriously but yourself and your own whims and pleasures, Neera. Through magic or callousness, you have destroyed many; it is that cruel indifference to the lives of others that draws you to <CHARNAME>.~ */
  IF ~~ THEN EXTERN ~NEERA25J~ 121
END
