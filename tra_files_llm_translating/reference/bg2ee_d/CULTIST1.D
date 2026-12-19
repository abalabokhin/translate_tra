// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CULTIST1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CULTIST1~

IF ~RandomNum(8,1)~ THEN BEGIN 0 // from:
  SAY #23193 /* ~Praise be to the Unseeing Eye!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(8,2)~ THEN BEGIN 1 // from:
  SAY #23194 /* ~The Eye is the true god who exists among us! I have witnessed his coming, and he is beautiful!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(8,3)~ THEN BEGIN 2 // from:
  SAY #23195 /* ~Many have gone to the lower places and attempted to retrieve the Holy Artifact for the Unseeing Eye... but they were found to be unfaithful. I hope I am selected next! I will not fail my god!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(8,4)~ THEN BEGIN 3 // from:
  SAY #23196 /* ~My former life no longer has any meaning. I have devoted myself utterly to the service of the True God.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(8,5)~ THEN BEGIN 4 // from:
  SAY #23197 /* ~You should be wary not to go into the great cave of the god, fellow believer. It is a dangerous place, even to the faithful! Only Gaal may go there.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(8,6)~ THEN BEGIN 5 // from:
  SAY #23198 /* ~The faithless who cannot endure the removal of their eyes are thrown into the Pit of the Faithless... there, the demons consume them and they writhe in pain forever!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(8,7)~ THEN BEGIN 6 // from:
  SAY #23199 /* ~ 'Ware the Pit of the Faithless! Those who are unworthy are thrown down to be consumed by the demons!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(8,8)~ THEN BEGIN 7 // from:
  SAY #23200 /* ~I... my eyes... they hurt...~ */
  IF ~~ THEN EXIT
END
