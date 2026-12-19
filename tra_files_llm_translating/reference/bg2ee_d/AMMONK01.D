// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AMMONK01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AMMONK01~

IF ~~ THEN BEGIN 0 // from:
  SAY #66653 /* ~Balthazar is concerned with greater matters, old man.~ [1AMONK07] */
  IF ~~ THEN EXTERN ~AMCLER01~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #66655 /* ~You have no idea of the events that the monastery has set in motion. Go back to your prayers and leave me alone.~ [1AMONK08] */
  IF ~~ THEN EXTERN ~AMCLER01~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #66661 /* ~You make no demands of me or the monastery! Balthazar cares nothing about this pathetic town. Go beg your dead god to feed these people!~ [1AMONK09] */
  IF ~~ THEN EXTERN ~AMCLER01~ 3
END

IF ~~ THEN BEGIN 3 // from:
  SAY #66670 /* ~You dare attack me, old man? Your death shall be quick and painful!~ [1AMONK10] */
  IF ~~ THEN DO ~SetGlobal("AMTemplePlotFight","AR5500",1)
ActionOverride("CUTSPY",DestroySelf())
~ EXIT
END
