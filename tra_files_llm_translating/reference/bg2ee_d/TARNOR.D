// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TARNOR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TARNOR~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #45840 /* ~What the what? Strangers walking in our midst! Whose blasted job was it to keep watch? Spoiled our hidin' for sure!~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #45843 /* ~Blank stares all around! All right then, I alone get the spoils! You there! Hand over your loot, or I split your skulls wide! 1,000 gold will do!~ */
  IF ~~ THEN REPLY #45844 /* ~Not a chance. I'm not paying for simply walking by!~ */ GOTO 2
  IF ~~ THEN REPLY #45845 /* ~I don't want any trouble. Can't we just part amiably?~ */ GOTO 3
  IF ~PartyGoldGT(999)
~ THEN REPLY #45846 /* ~All right, here's your damned gold. ~ */ DO ~TakePartyGold(1000)
~ GOTO 4
  IF ~~ THEN REPLY #45847 /* ~I think you had best hand over your own, or I'll end your life where you stand!~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.3 3.1 3.2
  SAY #45848 /* ~Then you will fall before the might of my axe! Maybe I'll let Gallchobhair and Draug have a piece of you as well!~ */
  IF ~~ THEN DO ~Shout(99)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #45850 /* ~The answer would be no, and I now demand a yes or no answer from you! 1,000 gold or your lives! Will you pay?~ */
  IF ~PartyGoldGT(999)
~ THEN REPLY #45852 /* ~All right, yes!~ */ DO ~TakePartyGold(1000)
~ GOTO 4
  IF ~~ THEN REPLY #45853 /* ~No, I will not!~ */ GOTO 2
  IF ~~ THEN REPLY #45854 /* ~My answer will be the heads of your friends on a pike!~ */ GOTO 2
END

IF ~~ THEN BEGIN 4 // from: 1.2 3.0
  SAY #45857 /* ~A wise move! Now run along, greener, and flee to your momma's arms! We've business to discuss!~ */
  IF ~~ THEN DO ~ActionOverride("Gall",EscapeArea())
ActionOverride("Draug",EscapeArea())
ActionOverride("Gaius",EscapeArea())
ActionOverride("Berkref",EscapeArea())
ActionOverride("Rengaa",EscapeArea())
EscapeArea()
~ EXIT
END
