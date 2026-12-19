// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SCOTTY.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SCOTTY~

IF ~False()~ THEN BEGIN 0 // from:
  SAY #11300 /* ~I stand as challenge master, and all that seek ascension in the druidic order can come to me. And for you, I must formalize our thanks.~ */
  IF ~~ THEN REPLY #11301 /* ~Do you mean to say that even evil has its place and use, Lord Keldorn?~ */ GOTO 1
  IF ~~ THEN REPLY #11302 /* ~Do not be so awed that you would leave your post and make us vulnerable to renewed assault, Keldorn.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #11303 /* ~It seems we live and die by it a little more each day.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #11304 /* ~It scares me to ponder the implications of such a thought but... yes, <CHARNAME>, that maybe so. But I do not like how easily it rolls off of the tongue.~ */
  IF ~~ THEN REPLY #11305 /* ~Yes, m'<PRO_LADYLORD>, accept my apologies for the indiscretion.~ */ GOTO 3
  IF ~~ THEN REPLY #11306 /* ~Aye, and I like not the dependence that he cultivates from it, m'<PRO_LADYLORD>...~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #11307 /* ~What is the concern, wizard? I have done nothing to aggravate you.~ [KELDOR69] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #11310 /* ~Back away, you obsequious fool!~ [EDWIN70] */
  IF ~~ THEN EXIT
END
