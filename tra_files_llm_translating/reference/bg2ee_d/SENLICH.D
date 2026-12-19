// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SENLICH.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SENLICH~

IF ~~ THEN BEGIN 0 // from:
  SAY #67547 /* ~Welcome, <CHARNAME>... I have been expecting you. Sendai is a fool if she thinks her petty minions can defeat the likes of you. I, however, shall delight in your destruction.~ */
  IF ~~ THEN REPLY #67548 /* ~Your arrogance is matched only by your evil, lich!~ */ GOTO 2
  IF ~~ THEN REPLY #67549 /* ~Many have tried before you, and all have failed. Prepare to die!~ */ GOTO 2
  IF ~~ THEN REPLY #67550 /* ~How many more of Sendai's lapdogs must I kill before she comes to meet me herself?~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #67551 /* ~I do not serve Sendai... I merely tolerate her existence for my own profit! Perhaps once I have disposed of you, I will reevaluate my relationship with Sendai.~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 0.1
  SAY #67552 /* ~I have no need of allies who cannot deal with their own problems. Perhaps once I have squashed you, I will have to reevaluate my relationship with Sendai.~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END
