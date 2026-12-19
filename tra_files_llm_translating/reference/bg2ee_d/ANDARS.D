// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ANDARS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ANDARS~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #18749 /* ~Actually, I am a friend of Valygar's. Do you know where I might find him?~ */
  IF ~~ THEN REPLY #18751 /* ~Yes, well, I'm a friend of Valygar's, and he said I could look around.~ */ GOTO 1
  IF ~~ THEN REPLY #18753 /* ~I doubt that, my <LADYLORD>. The young master has not been in the city for a couple of weeks. Please leave or I shall call the garrison.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18754 /* ~Good. Then you won't mind if I look about.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18756 /* ~Thank you, I'll be on my way, then.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
