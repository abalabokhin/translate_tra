// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KAYPAL03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KAYPAL03~

IF ~RandomNum(3,1)
~ THEN BEGIN 0 // from:
  SAY #31702 /* ~Those fools of the Most Noble Order of the Radiant Heart are so full of themselves.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,2)
~ THEN BEGIN 1 // from:
  SAY #31706 /* ~Finally, I can enjoy life without those oppressive paladins breathing down my neck.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,3)
~ THEN BEGIN 2 // from:
  SAY #31708 /* ~The Most Noble Order of Radiant Farts are pathetic.~ */
  IF ~~ THEN REPLY #31709 /* ~Yes, I've never seen such a clumsy bunch of morons in my life.~ */ GOTO 3
  IF ~~ THEN REPLY #31710 /* ~They're not that bad.~ */ GOTO 4
  IF ~~ THEN REPLY #31711 /* ~Hold your tongue or you might risk losing it!~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #31713 /* ~Morons indeed!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #31714 /* ~To each his own, I guess.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.2
  SAY #31715 /* ~Be wary of whom you threaten.~ */
  IF ~~ THEN EXIT
END
