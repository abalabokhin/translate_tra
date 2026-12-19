// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRSEPHO.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRSEPHO~

IF ~~ THEN BEGIN 0 // from:
  SAY #82777 /* ~Shani, bar the door!~ [OH82777] */
  IF ~~ THEN DO ~Enemy()
Shout(ALERT)
~ EXIT
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~RASAA25J~ 196
END

IF ~~ THEN BEGIN 1 // from:
  SAY #82779 /* ~You'll never know, dead man.~ [OH82779] */
  IF ~~ THEN DO ~Enemy()
Shout(ALERT)
~ EXIT
END
