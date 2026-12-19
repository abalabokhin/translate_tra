// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ISHADMT1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ISHADMT1~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #49001 /* ~Aha! I knew there had to be reinforcements down here. Couldn't be that powerful by himself, I said! ~ [GENMG06] */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #49002 /* ~I'll just put an end to this here and now. We'll see the end of Irenicus and your little guild war before this day is through.~ */
  IF ~~ THEN REPLY #49003 /* ~Guild war? What are you talking about? I just want out of this dungeon.~ */ GOTO 2
  IF ~~ THEN REPLY #49004 /* ~I don't know who you are, but unless you want to die, you'll get out of my way.~ */ GOTO 3
  IF ~~ THEN REPLY #49005 /* ~Are you responsible for me being here? I want some answers.~ */ GOTO 6
  IF ~~ THEN REPLY #49006 /* ~I am no friend of Irenicus. I will fight him with you.~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #49009 /* ~You can talk all you wish, but it will do you no good. Everyone in this place has either attacked or tried to lie their way into my confidence. ~ */
  IF ~~ THEN REPLY #49010 /* ~I have no reason to lie. I just want out of here.~ */ GOTO 4
  IF ~~ THEN REPLY #49011 /* ~Then fight or stand aside. If I am close to freedom, I will not wait for anyone.~ */ GOTO 3
  IF ~~ THEN REPLY #49012 /* ~But I have been a prisoner of Irenicus! I will help fight him!~ */ GOTO 5
  IF ~~ THEN REPLY #49013 /* ~Perhaps I can help your cause. What is this guild war you mentioned?~ */ GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 1.1 2.1 5.0 6.0
  SAY #49014 /* ~You'll not escape without a battle here. Your master dies above, and you shall join him!~ */
  IF ~!IsValidForPartyDialogue("IMOEN")
!IsValidForPartyDialogue("MINSC")
!IsValidForPartyDialogue("JAHEIRA")~ THEN DO ~Shout(99)
Enemy()
~ EXIT
  IF ~IsValidForPartyDialogue("IMOEN")~ THEN EXTERN ~IMOENJ~ 62
  IF ~!IsValidForPartyDialogue("IMOEN")
IsValidForPartyDialogue("MINSC")~ THEN EXTERN ~MINSCJ~ 113
  IF ~!IsValidForPartyDialogue("IMOEN")
!IsValidForPartyDialogue("MINSC")
IsValidForPartyDialogue("JAHEIRA")~ THEN EXTERN ~JAHEIRAJ~ 380
END

IF ~~ THEN BEGIN 4 // from: 2.0
  SAY #49015 /* ~And I shall deliver you. Fall upon our blades and spells, and you shall be free. You and Irenicus will fall and then the war is won!~ */
  IF ~!IsValidForPartyDialogue("IMOEN")
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("MINSC")~ THEN DO ~Shout(99)
Enemy()
~ EXIT
  IF ~IsValidForPartyDialogue("IMOEN")~ THEN EXTERN ~IMOENJ~ 62
  IF ~!IsValidForPartyDialogue("IMOEN")
IsValidForPartyDialogue("JAHEIRA")~ THEN EXTERN ~JAHEIRAJ~ 380
  IF ~!IsValidForPartyDialogue("IMOEN")
!IsValidForPartyDialogue("JAHEIRA")
IsValidForPartyDialogue("MINSC")~ THEN EXTERN ~MINSCJ~ 113
END

IF ~~ THEN BEGIN 5 // from: 1.3 2.2
  SAY #49016 /* ~I will not believe you. To take an ally from the heart of the beast would be foolish, to say the least.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 6 // from: 1.2 2.3
  SAY #49017 /* ~You will get no answers from me. In a time of war, our secrets must be guarded well. Suffice it to say that your rival guild will not survive.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 7 // from:
  SAY #49028 /* ~You and your guild die, no matter your words!~ */
  IF ~~ THEN DO ~Shout(99)
Enemy()
~ EXIT
END
