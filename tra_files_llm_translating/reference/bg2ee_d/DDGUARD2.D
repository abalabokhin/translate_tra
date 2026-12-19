// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DDGUARD2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DDGUARD2~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #40991 /* ~Come! Come and listen to my damnable speech. Hear what I must say due to terms of service. Then you shall die out of duty and out of hate.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #40992 /* ~I am a guardian of the king that has fallen. Here lies he that cleared the air, that pulled the scale with his life and limb. Here lies he that saw the fire, and here lies ye that would disturb his rest!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
