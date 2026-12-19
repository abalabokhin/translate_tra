// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DADROW17.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DADROW17~

IF ~Global("DrowGha","AR2200",0)~ THEN BEGIN 0 // from:
  SAY #57410 /* ~You there! Worthless <PRO_MALEFEMALE>! Lolth demands a service of you!~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #57411 /* ~We have just crushed a sect of blasphemous Ghaunadaur worshippers, but they have fled and now hold themselves against our vengeance.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #57412 /* ~You will proceed to the southeastern corner of the city and eradicate them. We will allow no such heathen gods in the sight of Lolth's children!~ */
  IF ~~ THEN REPLY #57413 /* ~Yes, mistress! Immediately!~ */ GOTO 3
  IF ~~ THEN REPLY #57414 /* ~I'm rather busy at the moment.~ */ GOTO 3
  IF ~~ THEN REPLY #57415 /* ~Will there be a reward?~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.1 2.2
  SAY #57416 /* ~You will speak when asked to speak! Now go, and perform the will of Lolth! She demands! ~ */
  IF ~~ THEN DO ~SetGlobalTimer("GhaunTimer","GLOBAL",ONE_DAY)
SetGlobal("DrowGha","AR2200",1)~ UNSOLVED_JOURNAL #55408 /* ~Find the worshippers of Ghaunadaur

A rather imperious female drow has commanded me to go to the southeastern corner of the drow city and destroy a sect of Ghaunadaur worshippers which are hiding out. I'm not sure what refusing this task would accomplish... nothing good, I expect.~ */ EXIT
END

IF ~Global("DrowGha","AR2200",2)~ THEN BEGIN 4 // from:
  SAY #57417 /* ~You there! Lolth has spoken her divine will through me, and yet you delay and tarry!~ */
  IF ~~ THEN REPLY #57418 /* ~I have not yet had time to follow your instructions.~ */ GOTO 6
  IF ~~ THEN REPLY #57419 /* ~I require a guarantee of compensation before I do so.~ */ GOTO 6
  IF ~~ THEN REPLY #57420 /* ~My apologies! I will go immediately!~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 6.0
  SAY #57421 /* ~Do not make me approach you again on this subject! If the followers of Ghaunadaur live another day, you will join them in their fate!~ */
  IF ~~ THEN DO ~SetGlobalTimer("GhaunTimer","GLOBAL",ONE_DAY)~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.0 4.1 4.2
  SAY #57422 /* ~Your words are not to be heard; your concerns are to be cast aside! When a servant of Lolth demands a service, you comply with all haste!~ */
  IF ~~ THEN GOTO 5
END

IF ~Global("DrowGha","AR2200",3)~ THEN BEGIN 7 // from:
  SAY #57425 /* ~You have disobeyed a direct command by a servant of Lolth! You have been given a chance to prove yourself loyal, and you have failed! ~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #57426 /* ~I call upon all those that claim faithful reverence of the Spider Queen! Dispatch these fools—they are not of Lolth's faithful!~ */
  IF ~~ THEN DO ~SetGlobal("DrowCityHostile","GLOBAL",1)
Enemy()~ EXIT
END

IF ~Global("DrowGha","AR2200",10)~ THEN BEGIN 9 // from:
  SAY #57427 /* ~You have performed the will of Lolth and are worthy of another day of life. You are blessed in your continued existence.~ */
  IF ~~ THEN REPLY #57428 /* ~It was an honor to serve. Thank you.~ */ DO ~EraseJournalEntry(55408)~ SOLVED_JOURNAL #55409 /* ~Find the worshippers of Ghaunadaur

I have found and destroyed the sect of worshippers... a thankless task, it seems, as I received no reward for it from the drow matron. Other than my "continued existence," apparently.~ */ GOTO 10
  IF ~~ THEN REPLY #57429 /* ~And what of my reward? I have done all I could.~ */ DO ~EraseJournalEntry(55408)~ SOLVED_JOURNAL #55409 /* ~Find the worshippers of Ghaunadaur

I have found and destroyed the sect of worshippers... a thankless task, it seems, as I received no reward for it from the drow matron. Other than my "continued existence," apparently.~ */ GOTO 11
  IF ~~ THEN REPLY #57430 /* ~Good, now will you please leave me alone?~ */ DO ~EraseJournalEntry(55408)~ SOLVED_JOURNAL #55409 /* ~Find the worshippers of Ghaunadaur

I have found and destroyed the sect of worshippers... a thankless task, it seems, as I received no reward for it from the drow matron. Other than my "continued existence," apparently.~ */ GOTO 12
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #57431 /* ~Do not presume to speak to me. Lolth calls upon you regardless of your honor! Go, you are of no more use for now.~ */
  IF ~~ THEN DO ~CreateVisualEffectObject("SPDIMNDR",Myself)
Wait(1)
DestroySelf()~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 9.1
  SAY #57432 /* ~Your reward is your life! Do not presume to make demands of the Spider Queen! She will use you as she sees fit! Go, you are dismissed.~ */
  IF ~~ THEN DO ~CreateVisualEffectObject("SPDIMNDR",Myself)
Wait(1)
DestroySelf()~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 9.2
  SAY #57433 /* ~You will be called upon whenever the Spider Queen wishes! Do not think that your concerns are worthy of consideration. Go, you are of no more use... for now.~ */
  IF ~~ THEN DO ~CreateVisualEffectObject("SPDIMNDR",Myself)
Wait(1)
DestroySelf()~ EXIT
END

IF ~True()~ THEN BEGIN 13 // from:
  SAY #61185 /* ~Do not speak to me until you have completed the task at hand.~ */
  IF ~~ THEN EXIT
END
