// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OGRMA3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OGRMA3~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8014 /* ~Boy, you've fallen in with evil! Step back from the line and honor your family before it's too late.~ */
  IF ~~ THEN REPLY #8018 /* ~You are nothing, boy! Nothing!~ */ GOTO 1
  IF ~~ THEN REPLY #8019 /* ~A woman named Faldorn has taken over. She is a Shadow Druid at heart.~ */ GOTO 2
  IF ~~ THEN REPLY #8020 /* ~Patricia~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #8015 /* ~Again I say, obey me, Anomen!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #8016 /* ~If you step out that door, then you must never come within again.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #8017 /* ~Shut your mouth! If you leave now, you are forever banished from this place. You will be cast from this family and become a nameless dog, not fit to cower at my feet.~ [COR08] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
