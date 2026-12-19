// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AMMERC01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AMMERC01~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #66565 /* ~So you thought your smugglers could sell our stolen gear and get away with it, eh, Esamon?~ [1AMERC06] */
  IF ~~ THEN EXTERN ~AMMERC02~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #66568 /* ~Save it, you weasel. We know you run the smugglers here in Amkethran, so you're the one to blame.~ [1AMERC07] */
  IF ~~ THEN EXTERN ~AMMERC02~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #66576 /* ~You a friend of this double-crossing rat?~ [1AMERC08] */
  IF ~~ THEN REPLY #66577 /* ~I wouldn't say friend, exactly.~ */ EXTERN ~AMMERC02~ 2
  IF ~~ THEN REPLY #66578 /* ~Saemon and I go way back.~ */ EXTERN ~AMMERC02~ 2
  IF ~~ THEN REPLY #66579 /* ~Never seen this guy before in my life. Kill him if you want to.~ */ EXTERN ~AMMERC02~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #66582 /* ~You? You bought our stuff?~ */
  IF ~~ THEN REPLY #66583 /* ~Of course not! Saemon's lying!~ */ EXTERN ~AMSAEMON~ 5
END

IF ~~ THEN BEGIN 4 // from:
  SAY #66585 /* ~Hey, yeah... those weapons look mighty familiar to me.~ */
  IF ~~ THEN EXTERN ~AMMERC02~ 3
END

IF ~~ THEN BEGIN 5 // from:
  SAY #66596 /* ~So you're looking for a fight? Well, you've got one!~ [1AMERC11] */
  IF ~~ THEN EXTERN ~AMMERC02~ 4
END
