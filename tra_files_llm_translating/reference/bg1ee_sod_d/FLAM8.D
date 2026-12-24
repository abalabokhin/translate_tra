// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FLAM8.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FLAM8~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7524 /* ~Лазутчики! В самом дворце. Никакого милосердия к таким дерзким ворюгам!~ */
  IF ~~ THEN EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 1 // from:
  SAY #7525 /* ~Могу сказать тебе лишь одно, <GIRLBOY>, тебе нужно как можно скорее покинуть дворец. С пришлыми здесь расправляются быстро и довольно жестко.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9013 /* ~Тебе здесь не место!~ */
  IF ~~ THEN EXIT
END
