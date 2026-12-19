// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PIRPIR05.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PIRPIR05~

IF ~Global("HelpGinia","GLOBAL",0)
!Global("MedallionSearch","AR1600",1)~ THEN BEGIN 0 // from:
  SAY #48293 /* ~Keep movin', friend. I don't have time to talk. I'm waiting for my... employees.~ */
  IF ~~ THEN EXIT
END

IF ~OR(2)
Global("HelpGinia","GLOBAL",1)
Global("HelpGinia","GLOBAL",2)~ THEN BEGIN 1 // from:
  SAY #48294 /* ~I'm a busy man, friend. Why don't you go and bother someone else?~ */
  IF ~~ THEN REPLY #48297 /* ~There's no need for that. I've found the man I'm looking for.~ */ GOTO 3
  IF ~~ THEN REPLY #48298 /* ~I'm sorry to bother you.~ */ GOTO 2
  IF ~Global("MedallionSearch","LOCALS",1)~ THEN REPLY #58491 /* ~You have a medallion that I have need of. What is it worth to you?~ */ GOTO 7
END

IF ~~ THEN BEGIN 2 // from: 1.1 4.1
  SAY #48299 /* ~Just try to keep it from happening again.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.0
  SAY #48302 /* ~Why would you be looking for me? I don't even know you.~ */
  IF ~~ THEN REPLY #48303 /* ~But you do know Ginia and Ason, do you not?~ */ GOTO 4
  IF ~~ THEN REPLY #48304 /* ~It isn't worth the time it takes to give you reasons. Suffice to say, I will kill you.~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #48328 /* ~What is the meaning of this? Those leeches are my property. Stay away from them!~ */
  IF ~~ THEN REPLY #48329 /* ~I will not allow you to abuse those two any longer.~ */ GOTO 5
  IF ~~ THEN REPLY #48330 /* ~You're right. I won't bother you any longer.~ */ GOTO 2
END

IF ~~ THEN BEGIN 5 // from: 3.1 4.0 6.1
  SAY #48335 /* ~You're messing with the wrong man, fool!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END

IF ~Global("HelpGinia","GLOBAL",0)
Global("MedallionSearch","AR1600",1)~ THEN BEGIN 6 // from:
  SAY #58486 /* ~Get out o' my face before I smash yours in!~ */
  IF ~~ THEN REPLY #58487 /* ~I know that you work for Galvena, and I want your medallion to gain entrance to the festhall.~ */ GOTO 7
  IF ~~ THEN REPLY #58488 /* ~Your words mean nothing, scum! Die!~ */ GOTO 5
  IF ~~ THEN REPLY #58490 /* ~You have a medallion that I want. What is your price?~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 1.2 6.0 6.2
  SAY #58489 /* ~The medallion, fool? You will die for your audacity! Lady Galvena shall receive your head as a trophy!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END
