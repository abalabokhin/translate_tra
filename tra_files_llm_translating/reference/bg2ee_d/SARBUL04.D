// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SARBUL04.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SARBUL04~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #71379 /* ~What do you want? Can't you see we're busy with this cute little lass here?~ */
  IF ~~ THEN REPLY #71383 /* ~Playtime is over... leave this woman alone.~ */ GOTO 2
  IF ~~ THEN REPLY #71384 /* ~You're right. I have better things to do than get involved in this.~ */ GOTO 1
  IF ~~ THEN REPLY #71385 /* ~You vile brutes will apologize to this woman for your crude behavior!~ */ GOTO 2
  IF ~~ THEN REPLY #71405 /* ~What would it take to get you to leave this young lady alone?~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #71380 /* ~Good... glad to see you know your place. In this town, we soldiers of Gromnir run the show!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 0.2 4.3
  SAY #71386 /* ~You don't give the orders in this town! We work for Gromnir!~ */
  IF ~~ THEN GOTO 3
  IF ~  False()
IsValidForPartyDialogue("Korgan")~ THEN EXTERN ~KORGA25J~ 13
  IF ~  False()
IsValidForPartyDialogue("Mazzy")~ THEN EXTERN ~MAZZY25J~ 11
  IF ~  False()
IsValidForPartyDialogue("Anomen")~ THEN EXTERN ~ANOME25J~ 36
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #71387 /* ~Guess it's time to remind everyone who's in charge around here!~ */
  IF ~~ THEN DO ~Enemy()
SetGlobal("Waitress","GLOBAL",1)~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #71407 /* ~Leave her alone? Tell you what—fork over 1,000 gold pieces, and we'll head back to the barracks for the night.~ */
  IF ~~ THEN REPLY #71409 /* ~I don't have that much.~ */ GOTO 5
  IF ~~ THEN REPLY #71410 /* ~I'll give you 500.~ */ GOTO 6
  IF ~~ THEN REPLY #71411 /* ~Okay, here you go: 1,000 gold.~ */ GOTO 6
  IF ~~ THEN REPLY #71412 /* ~Forget it! Just leave her alone, or you'll be very, very sorry.~ */ GOTO 2
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #71413 /* ~Then we're staying right here. Now shove off and leave us alone.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.1 4.2
  SAY #71414 /* ~You've got a deal! Wow... I was just kidding. I never thought you'd have that kind of coin on you! Easiest money we've ever made. Thanks, sucker.~ */
  IF ~~ THEN DO ~SetGlobal("Waitress","GLOBAL",1)~ EXIT
END
