// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ORPHAN2.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ORPHAN2~

IF ~NumTimesTalkedTo(0)
Global("FatherKilled","AR5000",2)
~ THEN BEGIN 0 // from:
  SAY #73346 /* ~Wh... what just happened? I felt myself... hovering... over my own body. Something was pulling me away... to a distant place. I fought against it—I couldn't leave Tazit alone. And then, suddenly, I felt myself being drawn back into my body.~ */
  IF ~~ THEN REPLY #73347 /* ~You are alive and well now... that's all that matters. I'm just glad I could help.~ */ DO ~AddXP2DA("PLOT25A")
ReputationInc(1)~ GOTO 6
  IF ~~ THEN REPLY #73348 /* ~You're lucky. There was no guarantee the spell would work for you.~ */ DO ~AddXP2DA("PLOT25A")
ReputationInc(1)~ GOTO 6
  IF ~~ THEN REPLY #73993 /* ~Yes, quite a feat. I suppose a reward is out of the question...?~ */ DO ~AddXP2DA("PLOT25A")
ReputationInc(1)~ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 6.0
  SAY #73349 /* ~But... you are a Bhaalspawn! I thought all Bhaalspawn were the very incarnation of evil and death. I... I see now I was wrong.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #73350 /* ~My name is Fezhak. I must apologize, my <LADYLORD>... I fear I have judged you and your kind unfairly. ~ */
  IF ~~ THEN DO ~
~ GOTO 3
END

IF ~Global("FatherKilled","AR5000",2)

~ THEN BEGIN 3 // from: 2.0 6.1
  SAY #73353 /* ~I have no reward to give you but my thanks and prayers... you are truly a great force of good in the realms, my <LADYLORD>. Perhaps you will yet save Saradush!~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.2
  SAY #73994 /* ~A... reward? We are destitute, my <LADYLORD>. I wish I had something to give you... but all I can do is thank you for giving me another chance at life. Tazit... he would have been all by himself.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #73995 /* ~Thank you again, truly. I... I hope that you can do something to save this town. Or perhaps save us all.~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.0 0.1
  SAY #73996 /* ~You... you raised me? But... such spells are so expensive! Never in my life could I have afforded to be raised! I... feel unworthy of your attention, my <LADYLORD>, but I thank you nevertheless.~ */
  IF ~OR(2)
Name("Imoen2",LastTalkedToBy)
InPartySlot(LastTalkedToBy,0)~ THEN GOTO 1
  IF ~!Name("Imoen2",LastTalkedToBy)
!InPartySlot(LastTalkedToBy,0)~ THEN GOTO 3
END
