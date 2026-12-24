// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCHICKW.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCHICKW~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #11737 /* ~Куд-кудах, ко-ко-ко.~ [AMB_E39A] */
  IF ~~ THEN DO ~GiveItemCreate("bdchickn",LastTalkedToBy(Myself),0,0,0)
DestroySelf()
~ EXIT
END
