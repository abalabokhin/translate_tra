// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : C6GENER.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~C6GENER~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #53138 /* ~Welcome.~ */
  IF ~~ THEN DO ~SetGlobalTimer("DrowElvenFight","GLOBAL",ONE_DAY)
SetGlobal("StartDrowElvenFight","GLOBAL",1)~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #53161 /* ~Yes... welcome.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #53162 /* ~I'll have you know I do not trust you. I have no reason to trust you. I do not feel that I *have* to trust you. No doubt the same applies from your perspective. ~ */
  IF ~~ THEN REPLY #53169 /* ~So... with that admission out of the way, are you going to tell me what this is about?~ */ GOTO 3
  IF ~~ THEN REPLY #53170 /* ~I only wish to help, though I won't be much use if I don't know what is going on.~ */ GOTO 5
  IF ~~ THEN REPLY #53171 /* ~I don't care about this. I am searching for Jon Irenicus and his sister, Bodhi.~ */ GOTO 6
  IF ~~ THEN REPLY #53219 /* ~And I'm supposed to care about this... why?~ */ GOTO 5
  IF ~~ THEN REPLY #53232 /* ~I will be happy to aid you while on my own search for Jon Irenicus.~ */ GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #53167 /* ~No, I am not. I merely came to look at you. You arrived from the depths, and I wished to see if the darkness was in your eyes.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 4 // from: 12.0
  SAY #53239 /* ~Elhan will see to you. He will make sure you are comfortable and that you reveal what you must of yourself. He is experienced, and... and he has knowledge of the enemy.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 5 // from: 2.1 2.3
  SAY #53241 /* ~You will be of use if you supply answers to our questions. Perhaps you will bring enlightenment, perhaps not. Perhaps you are in league with the enemy, perhaps not.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 6 // from: 2.2 2.4
  SAY #53252 /* ~I see. You mention some very interesting names, names you could not know unless you were enemies of our enemies... or their friends.~ */
  IF ~~ THEN GOTO 12
END

IF ~  !IsGabber("Viconia")
~ THEN BEGIN 7 // from:
  SAY #53750 /* ~I will not tolerate the presence of outsiders, no matter who they are or what they intend to do for our cause. The risk is too great.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #53751 /* ~Do what you must, but do it far from here. I will believe your intentions when all is right again.~ */
  IF ~!IsValidForPartyDialogue("VICONIA")~ THEN EXIT
  IF ~IsValidForPartyDialogue("VICONIA")~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.1
  SAY #53752 /* ~And keep that drow out of my sight. Her very breath is an insult to me.~ */
  IF ~~ THEN EXIT
END

IF ~  IsGabber("Viconia")
~ THEN BEGIN 10 // from:
  SAY #53753 /* ~You will not speak to me, drow. You live only because of the company you keep.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 4.0
  SAY #54378 /* ~Mind that you obey him. Regardless of your intent, if you attack ANY of my elves here, I will have you killed on the spot. We are legion, rest assured.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("cut47b")~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 3.0 5.0 6.0
  SAY #58888 /* ~I am undecided.~ */
  IF ~~ THEN GOTO 4
END
