// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DCRIECK.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DCRIECK~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #27309 /* ~Who are you?~ */
  IF ~~ THEN REPLY #27316 /* ~I am <GABBER>. Well met, friend.~ */ GOTO 1
  IF ~~ THEN REPLY #27317 /* ~Who are *you*?~ */ GOTO 2
  IF ~~ THEN REPLY #27318 /* ~My name is not for you. Stand aside.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #27310 /* ~Do you know the way out of this miserable ruin? How did you get here? Tell me now or we'll kill you.~ */
  IF ~~ THEN REPLY #27319 /* ~No, I don't know the way out. We came here with Hobart.~ */ GOTO 2
  IF ~~ THEN REPLY #27320 /* ~I'm not telling you anything. You would be wise to get out of my way.~ */ GOTO 2
  IF ~~ THEN REPLY #27321 /* ~Still your tongue, or we'll still it for you.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.1 0.2 1.0 1.1
  SAY #27311 /* ~I am Crieck of Bane, and these are my associates. We are searching for a way out of this castle. If you do not help us, we will crush you into the desert sand. Do I make myself clear?~ */
  IF ~~ THEN REPLY #27322 /* ~Look, friend, we don't want any trouble.~ */ GOTO 3
  IF ~~ THEN REPLY #27323 /* ~As clear as the waters on the Unicorn Run. That doesn't mean I'm going to help you, though.~ */ GOTO 4
  IF ~~ THEN REPLY #27324 /* ~I'm done talking to you.~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #27312 /* ~You've found trouble, weakling! Adran, Shelhai, kill them. If they don't have anything worthwhile on them, we can use their bodies to set off traps.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.2 2.1
  SAY #27313 /* ~I see talking with you is pointless. Some people only understand how to work with others when their head is under a steel mace. I hope your goods are worth the trouble of killing you. Adran, Shelhai... kill them.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.2
  SAY #27314 /* ~The end of our discussion is the end of your life. You are obviously useless. Adran, Shelhai, kill them. If they don't have anything worthwhile on them, we can use their bodies to set off traps.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
