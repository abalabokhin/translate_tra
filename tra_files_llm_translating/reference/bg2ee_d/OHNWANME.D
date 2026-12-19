// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNWANME.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNWANME~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #91678 /* ~You can't wave away your troubles with a magic wand—or can you?~ */
  IF ~~ THEN REPLY #91679 /* ~You sell wands, I take it. I'd like to see them.~ */ DO ~StartStore("OHNWANME",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #91680 /* ~I don't need any wands, thanks.~ */ EXIT
END
