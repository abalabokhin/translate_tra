// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : HULL3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~HULL3~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #20523 /* ~Украсть особый эликсир Халла, да? А потом скормить его коровам! Ты будешь проклинать тот день, когда мы встретились, <CHARNAME>!~ */
  IF ~~ THEN DO ~ApplySpell(Myself,DOPPLEGANGER_CHANGE_DEFAULT_LESSER)
~ EXIT
END
