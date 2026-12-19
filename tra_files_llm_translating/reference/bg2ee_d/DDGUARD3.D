// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DDGUARD3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DDGUARD3~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #40993 /* ~I am a guardian; I rot with the bones of a king. His rule pulled the Scale, for he alone saw the coming fire. He gave his life to the fire, to weaken the Scale and triumph in death.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #41006 /* ~None shall follow, save those that see as far and as clear as he.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
