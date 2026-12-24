// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MONKTB11.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MONKTB11~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #31116 /* ~Барды могут вдохновлять союзников в бою при помощи своей песни. Они способны передвигаться во время пения, но любое другое действие прекратит ее. Несмотря на то, что барды тоже мошенники, они в основном ориентированы на работу с разумными созданиями. Поэтому они могут воровать, но остальные воровские навыки им недоступны.~ */
  IF ~~ THEN EXIT
END
