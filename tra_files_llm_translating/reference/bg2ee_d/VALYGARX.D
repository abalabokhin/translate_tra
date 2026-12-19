// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : VALYGARX.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~VALYGARX~

IF ~False()~ THEN BEGIN 0 // from:
  SAY #19508 /* ~ 'Bout time we got t' business!~ [KORGAN11] */
  IF ~~ THEN REPLY #19515 /* ~Blood an' glory! Now ye DIE!~ [KORGAN12] */ GOTO 1
  IF ~~ THEN REPLY #19516 /* ~~ [KORGAN13] */ GOTO 3
  IF ~~ THEN REPLY #19517 /* ~~ [KORGAN14] */ GOTO 1
  IF ~~ THEN REPLY #19518 /* ~Get me some healin', ye blasted fool! Do it now!~ [KORGAN15] */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.2
  SAY #19522 /* ~*mumble* Bloody forests. *mumble* Bloody tree-huggers an' daisy-eaters. Burn 'em all...~ [KORGAN16] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.3 3.4
  SAY #19526 /* ~*mumble* An' they think t' call this "civilization"? Ha! Blasted bloody humans...~ [KORGAN17] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.1
  SAY #19528 /* ~Shoddily made. An' shoddily maintained. But good killin' grounds nevertheless.~ [KORGAN18] */
  IF ~~ THEN REPLY #19529 /* ~Arrrr! 'Tis too bright out. Where'd I put me ale?~ [KORGAN19] */ GOTO 5
  IF ~~ THEN REPLY #19530 /* ~Darkness... Good fer stalkin' and having yer way with a lass, eh?~ [KORGAN20] */ GOTO 4
  IF ~~ THEN REPLY #19533 /* ~Be quick with it!~ [KORGAN21] */ GOTO 7
  IF ~~ THEN REPLY #19534 /* ~What do ye want, groundling?~ [KORGAN22] */ GOTO 4
  IF ~~ THEN REPLY #19535 /* ~Me axe be bloody ready!~ [KORGAN23] */ GOTO 2
END

IF ~~ THEN BEGIN 4 // from: 3.1 3.3
  SAY #19537 /* ~Eh?~ [KORGAN24] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.0
  SAY #19540 /* ~Bark yer orders already!~ [KORGAN25] */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0 7.0
  SAY #19541 /* ~What gives?~ [KORGAN26] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 3.2
  SAY #19542 /* ~I best be paid well fer this!~ [KORGAN27] */
  IF ~~ THEN GOTO 6
END

IF ~False()~ THEN BEGIN 8 // from:
  SAY #19545 /* ~Hmph! I've killed fer less...~ [KORGAN28] */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 9 // from:
  SAY #19549 /* ~Aye, that be soundin' right.~ [KORGAN29] */
  IF ~~ THEN REPLY #19550 /* ~Aye, I'll do as ye wish... fer now.~ [KORGAN30] */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #19551 /* ~An' later I'll split yer gut open. Heh heh.~ [KORGAN31] */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #19552 /* ~Aye, the dwarf'll bloody do it.~ [KORGAN32] */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #19553 /* ~Fine!~ [KORGAN33] */
  IF ~~ THEN REPLY #19554 /* ~Mask of King Strohm III~ */ GOTO 13
  IF ~~ THEN REPLY #19555 /* ~It be nae the decision I'd make...~ [KORGAN34] */ GOTO 13
  IF ~~ THEN REPLY #19556 /* ~I'll do as ye tell, but only if there be a good amount o' coins awaitin'!~ [KORGAN35] */ GOTO 14
END

IF ~~ THEN BEGIN 13 // from: 12.0 12.1
  SAY #19557 /* ~A skullbreaker!~ [KORGAN36] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 14 // from: 12.2
  SAY #19558 /* ~Next swing.~ [KORGAN37] */
  IF ~~ THEN EXIT
END
