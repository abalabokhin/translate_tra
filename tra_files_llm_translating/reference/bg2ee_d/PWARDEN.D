// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PWARDEN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PWARDEN~

IF ~GlobalLT("ThrallOrb","GLOBAL",2)
NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #37073 /* ~Ah... you are the pitiful group of fools from the Prime Material Plane, I see. Well, you will disturb my prison no further. No one escapes this place... no one.~ */
  IF ~~ THEN DO ~Shout(89)
Enemy()
~ EXIT
END

IF ~Global("ThrallOrb","GLOBAL",2)
NumTimesTalkedTo(0)
~ THEN BEGIN 1 // from:
  SAY #37074 /* ~Guards! Guards! The thralls are escaping! The fools!~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #37075 /* ~Call on the Master of Thralls... I wish to know what is occurring here. I will tear this plane apart to have those filthy slaves returned! I will flay the skin from their...~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #37076 /* ~...what is this? You are not my guards! It... it is you! You are causing these problems! I shall take the rest of eternity to make you suffer!~ */
  IF ~~ THEN DO ~Shout(89)
Enemy()
~ EXIT
END
