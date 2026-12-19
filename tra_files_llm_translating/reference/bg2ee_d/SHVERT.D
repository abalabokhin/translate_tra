// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SHVERT.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SHVERT~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #19878 /* ~Hmph. I was expectin' some fellows to arrive here shortly. Ye haven't seen anyone, have ye?~ */
  IF ~~ THEN REPLY #19886 /* ~Later! I'm sorry, but I'm not sure I could get loose again if he came back! My head hurts so bad...~ */ GOTO 1
  IF ~~ THEN REPLY #19894 /* ~This flask that I am bound in is a creation of magic. It is unbreakable as long as it remains apart from its twin, the real flask.~ */ GOTO 2
  IF ~~ THEN REPLY #19904 /* ~Well now, that's a mighty stumper, it is.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #19913 /* ~What? What are they doin' all the ways down 'ere? Idiots!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #19914 /* ~What?! Well, ye're in fer a world o' trouble now, you is!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #19915 /* ~It isn't like a normal pain. <CHARNAME>, it's on the inside, like my bones made a little dagger and it won't go away. ~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
