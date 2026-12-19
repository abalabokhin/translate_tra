// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DACOLYTE.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DACOLYTE~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8150 /* ~Defilers! Again you profane this temple with your murderous presence!~ */
  IF ~~ THEN REPLY #8154 /* ~There must be some mistake... we've never set foot in this temple before now.~ */ GOTO 2
  IF ~~ THEN REPLY #8155 /* ~Calm yourself, friend. We mean you no harm. We've come from the beleaguered town of Kuldahar on a mission of great importance.~ */ GOTO 1
  IF ~~ THEN REPLY #34558 /* ~Stand aside, priest. We've come for the Heartstone Gem.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #8151 /* ~Silence! Think you that the children of the Forgotten God are fools enough to be deceived by such lies twice in one day? Now you shall pay for your trespasses! Guards! Guards! The intruders have returned!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #8152 /* ~There is no mistake! The bodies of my slain brothers are not even cold, and yet more intruders arrive... no doubt to finish us off. Well, you'll find that this time we shall not fall so easily! Guards! Guards! The intruders have returned!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #8153 /* ~So, you admit you are thieves! Well, you'll find that this time we shall not fall so easily! Guards! Guards! The intruders have returned!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
