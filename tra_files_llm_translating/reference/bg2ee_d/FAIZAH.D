// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FAIZAH.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FAIZAH~

IF ~Global("Baldurian","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #10533 /* ~Yes... that is the <CHARNAME> I now expect. Brush me off, refuse to meet a challenge; you are unworthy... like a worm, you meet your destiny on your belly.~ */
  IF ~~ THEN REPLY #10534 /* ~Enough! The next time I want to hear from you, drow, I shall ask for your opinion!~ */ GOTO 1
  IF ~~ THEN REPLY #10535 /* ~Why are you saying all this, Viconia?~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #10536 /* ~Knight of the Order~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #10537 /* ~Do not stand so close to me. It is bad enough that I have to smell your stench on the occasional breeze... must I also bask in your rancid aura?~ [VICONI90] */
  IF ~~ THEN EXIT
END

IF ~True()
~ THEN BEGIN 3 // from:
  SAY #10595 /* ~Trust is death. I have been betrayed again and again, and yet I began to trust in you. I... I could not allow it to happen. I was confused; I tried to drive you away.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
