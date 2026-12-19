// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SARDW05.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SARDW05~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #71422 /* ~Them tree-huggers really tangle my beard! I'd like to take 'em all and bury 'em somewhere they'd never be found!~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #71423 /* ~I heard there used to be some underground prison here that they've boarded up fer some reason. Maybe they could reopen that place and stash these elves in there!~ */
  IF ~~ THEN EXIT
END
