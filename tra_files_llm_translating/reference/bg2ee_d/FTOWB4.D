// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FTOWB4.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FTOWB4~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8807 /* ~On the Map screen, you can add a note by right-clicking on the place that you wish to mark.~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #8808 /* ~ 'Tis obvious, dwarf, that you speak out of jealousy. So too would I, in your position.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #8809 /* ~I am sorry... It appears we have run into some skeletons of mine. I am sure this will be straightened out in time, so if we could make haste to my old home, I would appreciate it.~ [CERND74] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #8810 /* ~Hypocrite. Ye've no faith beyond that which brings you personal pleasure. A pig in filth. Wallow elsewhere, boy.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #8994 /* ~Ha ha! I buy the guards when I need to! Besides, how sure are you? Perhaps she took her own life, pining for your return, weeping over your picture...~ */
  IF ~~ THEN EXIT
END
