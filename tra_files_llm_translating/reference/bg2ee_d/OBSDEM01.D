// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OBSDEM01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OBSDEM01~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #33145 /* ~Another mortal for me to play with. How precious! Will you tremble and cry in fear as I flay you?~ */
  IF ~~ THEN REPLY #33148 /* ~You'll have to get your hands on me first.~ */ GOTO 1
  IF ~~ THEN REPLY #33149 /* ~That depends. Will you tremble and cry as I tear your heart from you?~ */ GOTO 2
  IF ~~ THEN REPLY #33150 /* ~Shut up and fight.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.2
  SAY #33151 /* ~Very well. My minions and I shall rend you limb from limb.~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #33152 /* ~So it is my heart that you want? Hmmm. This shall prove very interesting, I think.~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END
