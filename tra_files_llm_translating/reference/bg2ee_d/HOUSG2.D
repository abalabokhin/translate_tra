// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HOUSG2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HOUSG2~

IF ~~ THEN BEGIN 0 // from:
  SAY #8119 /* ~Well, no need to be rude about it. I shall take my leave and go to the grove where I may be of some use. If you have a change of heart, you may find me there.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #8120 /* ~Excellent, Squire Anomen. The prelate waits within. May Torm be with you on this day.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #8121 /* ~Staff of Power~ */
  IF ~~ THEN EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #8126 /* ~Meet with Tolgerias the Cowled Wizard

Tolgerias, the Cowled Wizard in the government building, has promised to find out some information on Imoen if I perform the service that he is asking of me.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #9249 /* ~She is a Shadow Druid, and very... violent. She also... bonded with the grove. She is invulnerable outside of challenges, and those must be one-on-one battles.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #112 /* ~Aye, here it is, safely delivered.~ */
  IF ~~ THEN DO ~~ EXIT
END
