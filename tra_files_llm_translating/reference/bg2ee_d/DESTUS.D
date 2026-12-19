// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DESTUS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DESTUS~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #20324 /* ~I wasn't always, my dear. You changed that, Aerie. But I can't keep you here for myself forever.~ */
  IF ~~ THEN REPLY #20325 /* ~Then you shall have to come and visit me from time to time and tell me what you've learned. Go... go with my blessing, girl.~ */ JOURNAL #20365 /* ~The hunt for Valygar Corthala

Hervo mentioned that Valygar had numerous friends in the Amnian military, as he was a scout for them at one point. He remembered one friend in particular... a woman by the name of Suna Seni... but he has no idea where she might be found, as she works as a mercenary.~ */ GOTO 1
  IF ~~ THEN REPLY #20326 /* ~Oh, don't worry about me. If you find happiness, maybe the pain of losing your wings will be lessened... nothing would please me more. Be well, my Aerie.~ */ JOURNAL #20365 /* ~The hunt for Valygar Corthala

Hervo mentioned that Valygar had numerous friends in the Amnian military, as he was a scout for them at one point. He remembered one friend in particular... a woman by the name of Suna Seni... but he has no idea where she might be found, as she works as a mercenary.~ */ GOTO 2
  IF ~~ THEN REPLY #20327 /* ~Oh, Quayle! What would I ever do without you?~ */ JOURNAL #20365 /* ~The hunt for Valygar Corthala

Hervo mentioned that Valygar had numerous friends in the Amnian military, as he was a scout for them at one point. He remembered one friend in particular... a woman by the name of Suna Seni... but he has no idea where she might be found, as she works as a mercenary.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #20328 /* ~You... you're the wisest and the smartest and the kindest man I'll ever know.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #20329 /* ~Oh, Quayle, I would miss you!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #20330 /* ~...All right. Take—take care of the circus while I'm away.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
