// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CTRAITOR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CTRAITOR~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #23229 /* ~Yes, pilgrim?~ */
  IF ~Global("KnowPassword","GLOBAL",1)~ THEN REPLY #23231 /* ~"The eye is blind"?~ */ GOTO 1
  IF ~~ THEN REPLY #23232 /* ~What is this pit you stand by?~ */ GOTO 4
  IF ~~ THEN REPLY #23230 /* ~Er... nothing, thank you.~ */ GOTO 5
END

IF ~~ THEN BEGIN 1 // from: 0.0 4.0
  SAY #23233 /* ~You... Sassar sent you? Oh, thank the gods, I am relieved he is still alive! I am Tad... what do you need me to do?~ */
  IF ~~ THEN REPLY #23234 /* ~He said that you would know a secret way to reach the small cave at the back of the beholder's lair. Can you help me find it?~ */ DO ~SetGlobal("OpenPit","AR0202",1)
~ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #23235 /* ~You want to enter the beholder's lair? Well... you must go down the Pit of the Faithless. Below is a secret pathway to the small cave in the lair.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #23236 /* ~I don't know exactly where the passage is. Be wary of the creatures who feed upon the bodies of the faithless that are thrown down there. ~ */
  IF ~~ THEN REPLY #23237 /* ~You want me... to go down there? That is not much of a plan.~ */ GOTO 6
  IF ~~ THEN REPLY #23238 /* ~Are you sure this small cave in the lair will be safe?~ */ GOTO 7
  IF ~~ THEN REPLY #23239 /* ~Very well. Thank you for the assistance, Tad.~ */ GOTO 8
  IF ~~ THEN REPLY #23263 /* ~Forget it... there's no way I'm going down there.~ */ GOTO 9
END

IF ~~ THEN BEGIN 4 // from: 0.1
  SAY #23240 /* ~It is the Pit of the Faithless, pilgrim. The unworthy are thrown below to be consumed. Maintain your faith and be strong for the Unseeing Eye.~ */
  IF ~Global("KnowPassword","GLOBAL",1)~ THEN REPLY #23241 /* ~Err... "the eye is blind"?~ */ GOTO 1
  IF ~~ THEN REPLY #23242 /* ~I see... I'll be on my way, then.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 0.2 4.1
  SAY #23243 /* ~Move along, then.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 3.0 7.0
  SAY #23244 /* ~I'm afraid I can do little else to help you with that, my <LADYLORD>. I will pray for you to succeed.~ */
  IF ~~ THEN REPLY #23246 /* ~Are you sure this small cave in the lair will be safe?~ */ GOTO 7
  IF ~~ THEN REPLY #23247 /* ~Very well. Thank you for the assistance, Tad.~ */ GOTO 8
  IF ~~ THEN REPLY #23265 /* ~Forget it, I'm not going down there.~ */ GOTO 9
END

IF ~~ THEN BEGIN 7 // from: 3.1 6.0
  SAY #23254 /* ~It should be safe, my <PRO_LADYLORD>... unless the Unseeing Eye is currently within. He plans a great mass soon, so if you hurry, you should be safe...~ */
  IF ~~ THEN REPLY #23256 /* ~I... see. And you want me to go down into that pit? That's not much of a plan.~ */ GOTO 6
  IF ~~ THEN REPLY #23257 /* ~That's not very reassuring. But thank you anyway, Tad.~ */ GOTO 8
  IF ~~ THEN REPLY #23258 /* ~Forget it, I'm not going down there.~ */ GOTO 9
END

IF ~~ THEN BEGIN 8 // from: 3.2 6.1 7.1
  SAY #23260 /* ~Good luck, my <PRO_LADYLORD>!~ */
  IF ~~ THEN DO ~MoveToPointNoInterrupt([2439.1572])
DestroySelf()~ UNSOLVED_JOURNAL #2065 /* ~Investigate and destroy the cult of the eyeless

I have met Sassar's friend Tad, who has instructed me that I must go down the Pit of the Faithless to reach the pathway that will enter the beholder's treasure niche. The beholder is planning a great mass soon, so it is unlikely he will be in the niche when I enter. Tad warned of creatures who feed upon the bodies of the faithless who are thrown below, however.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 3.3 6.2 7.2
  SAY #23262 /* ~It is the only way. I do not know if Sassar has found any other way to combat the beholder... but I doubt it. I wish you good luck, my friend.~ */
  IF ~~ THEN DO ~MoveToPointNoInterrupt([2439.1572])
DestroySelf()~ EXIT
END
