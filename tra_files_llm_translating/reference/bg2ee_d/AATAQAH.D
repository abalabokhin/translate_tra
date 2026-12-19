// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AATAQAH.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AATAQAH~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from: 24.0 25.3 26.0 27.0
  SAY #11460 /* ~You have my welcome to my little piece of this place! I do so try to keep it more appealing than the rest. ~ */
  IF ~~ THEN REPLY #11466 /* ~My thanks. How is it that you know my name? What is going on here?~ */ GOTO 19
  IF ~~ THEN REPLY #11467 /* ~I have escaped. I now wonder what part you had in my capture.~ */ GOTO 2
  IF ~~ THEN REPLY #11469 /* ~You must excuse me, but I haven't the time to speak with you right now.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 19.0
  SAY #11471 /* ~As to easing your mind and answering such questions as those that surely plague you, it is not my place to do so. I am sorry.~ */
  IF ~~ THEN REPLY #11473 /* ~I care little for your excuses. Answer my questions or feel my wrath.~ */ GOTO 4
  IF ~~ THEN REPLY #11474 /* ~Then of what use can you be to me?~ */ GOTO 5
  IF ~~ THEN REPLY #11475 /* ~It seems that you have no wish to assist me. That being the case, farewell.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #11476 /* ~Worry not, <GABBER>, I did so enjoy your blundering about Baldur's Gate. I did not wish to see you captured. ~ */
  IF ~~ THEN REPLY #11490 /* ~I care little for your musings. Answer my questions or feel my wrath.~ */ GOTO 4
  IF ~~ THEN REPLY #11499 /* ~If you are not my captor, then what do you want from me? Can you assist me?~ */ GOTO 5
  IF ~~ THEN REPLY #11501 /* ~It seems that you have no wish to assist me. That being the case, farewell.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 0.2 1.2 2.2 4.1 5.2 6.2 8.1 14.2
  SAY #11486 /* ~As self-reliant as always, <GABBER>. I did not really expect you to sate my curiosity. Farewell.~ */
  IF ~~ THEN DO ~CreateVisualEffectObject("SPFLSRIN",Myself)
Wait(1)
PlaySound("EFF_M38")
CreateVisualEffectObject("SPFLESHS",Myself)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.0 2.0
  SAY #11502 /* ~Ha! You threaten me? I had not foreseen this... excellent!~ */
  IF ~~ THEN REPLY #11503 /* ~What do you mean by foreseen? What are you babbling about?~ */ GOTO 6
  IF ~~ THEN REPLY #11504 /* ~I tire of your games. I shall return to looking for an exit.~ */ GOTO 3
END

IF ~~ THEN BEGIN 5 // from: 1.1 2.1
  SAY #11506 /* ~Such assistance as you will get from me depends on yourself. Are you prepared to answer a question?~ */
  IF ~IsValidForPartyDialog(Player1)
~ THEN REPLY #11507 /* ~To what end? Why do you need to ask me a question?~ */ GOTO 7
  IF ~~ THEN REPLY #11510 /* ~I will answer your question if it leads to you making some sense.~ */ GOTO 9
  IF ~~ THEN REPLY #11511 /* ~I will answer none of your questions.~ */ GOTO 3
  IF ~!IsValidForPartyDialog(Player1)
~ THEN REPLY #38798 /* ~To what end? Why do you need to ask me a question?~ */ GOTO 28
END

IF ~~ THEN BEGIN 6 // from: 4.0
  SAY #11508 /* ~The future, the past, the present. All of these things and nothing. Tell me <GABBER>, are you prepared to answer a question?~ */
  IF ~IsValidForPartyDialog(Player1)
~ THEN REPLY #11512 /* ~To what end? Why do you need to ask me a question?~ */ GOTO 7
  IF ~~ THEN REPLY #11513 /* ~I will answer your question if it leads to you making some sense.~ */ GOTO 9
  IF ~~ THEN REPLY #11514 /* ~I will answer none of your questions.~ */ GOTO 3
  IF ~!IsValidForPartyDialog(Player1)
~ THEN REPLY #38799 /* ~To what end? Why do you need to ask me a question?~ */ GOTO 28
END

IF ~~ THEN BEGIN 7 // from: 5.0 6.0
  SAY #11515 /* ~I suffer a terrible curiosity; I see paths that branch in a thousand directions, and each a thousand again, but for all I see, <CHARNAME> remains a mystery.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0 28.0
  SAY #11516 /* ~All I wish is a single answer. Tip the scales this once to me, and I shall tip them to you in return. Shall you answer me or shall you strike out on your own?~ */
  IF ~~ THEN REPLY #11519 /* ~I will answer your question if it will lead to your making sense.~ */ GOTO 9
  IF ~~ THEN REPLY #11520 /* ~I will answer none of your questions.~ */ GOTO 3
END

IF ~~ THEN BEGIN 9 // from: 5.1 6.1 8.0
  SAY #11518 /* ~Then here is my hypothetical question: You and your sibling are captured and locked in separate cells, unable to communicate. The mage responsible appears and speaks.~ */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 10 // from: 22.0
  SAY #11521 /* ~If both of you press your respective buttons, both of you will die. The mage says that you have one turn of the hourglass to decide your action. Then he leaves.~ */
  IF ~!IsValidForPartyDialog("Minsc")~ THEN GOTO 11
  IF ~IsValidForPartyDialog("Minsc")~ THEN EXTERN ~MINSCJ~ 64
END

IF ~~ THEN BEGIN 11 // from: 10.0 23.0
  SAY #11523 /* ~Tell me, <GABBER>, do you press the button?~ */
  IF ~~ THEN REPLY #11524 /* ~I will press the button.~ */ GOTO 12
  IF ~~ THEN REPLY #11525 /* ~I will not press the button.~ */ GOTO 13
  IF ~~ THEN REPLY #11526 /* ~I don't know. ~ */ GOTO 14
END

IF ~~ THEN BEGIN 12 // from: 11.0 14.0
  SAY #11528 /* ~Interesting. No action can be performed without consequences. Especially that which follows the noble path. Deal with this, noble one!~ */
  IF ~~ THEN DO ~AddExperienceParty(3500)
ReallyForceSpell([PC],GENIE_LIMITED_WISH_HEAL_ALL)
PlaySound("EFF_M23C")
CreateVisualEffect("SPROTECT",[1899.2627])
SmallWait(10)
CreateVisualEffect("SPDISPMA",[1899.2627])
CreateCreature("IOGREMAG",[1899.2627],0)
SetGlobal("AataqahFight","AR0602",1)
CreateVisualEffectObject("SPCLOUD2",Myself)
CreateVisualEffectObject("SPFLESHS",Myself)
PlaySound("EFF_M38")
SmallWait(10)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 11.1 14.1
  SAY #11536 /* ~Truly? I had not thought you to be a coward until this day. Mingle with your brethren, coward. I shall test your mettle!~ */
  IF ~~ THEN DO ~AddExperienceParty(3500)
ReallyForceSpell([PC],GENIE_LIMITED_WISH_HEAL_ALL)
PlaySound("EFF_M21")
CreateVisualEffect("SPFIREPI",[1762.2749])
CreateVisualEffect("SPFIREPI",[1814.2655])
CreateVisualEffect("SPFIREPI",[1954.2613])
CreateVisualEffect("SPFIREPI",[2068.2644])
SmallWait(7)
CreateCreature("IGIBBER",[1762.2749],0)
CreateCreature("IGIBBER",[1814.2655],0)
CreateCreature("IGIBBER",[1954.2613],0)
CreateCreature("IGIBBER",[2068.2644],0)
SetGlobal("AataqahFight","AR0602",1)
CreateVisualEffectObject("SPCLOUD2",Myself)
CreateVisualEffectObject("SPFLESHS",Myself)
PlaySound("EFF_M38")
SmallWait(10)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 11.2
  SAY #11548 /* ~That answer will not suffice, <GABBER>. Choose again.~ */
  IF ~~ THEN REPLY #11549 /* ~I will press the button.~ */ GOTO 12
  IF ~~ THEN REPLY #11550 /* ~I will not press the button.~ */ GOTO 13
  IF ~~ THEN REPLY #11551 /* ~I refuse to answer the question.~ */ GOTO 3
END

IF WEIGHT #0 ~Dead("AataqahOgre")
~ THEN BEGIN 15 // from:
  SAY #18573 /* ~Well done! It appears you can deal with the consequences of your actions. In return for your indulgence, I offer advice. Seek out Rielev. He waits for such as you.~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0 17.0 18.0
  SAY #18576 /* ~Offer him the release that he craves, and you shall find that the focus of your journey shall soon become apparent. Farewell!~ */
  IF ~~ THEN DO ~CreateVisualEffectObject("SPFLSRIN",Myself)
Wait(1)
PlaySound("EFF_M38")
CreateVisualEffectObject("SPFLESHS",Myself)
DestroySelf()
~ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 25 18 even though they appear after this state */
~True()~ THEN BEGIN 17 // from:
  SAY #18617 /* ~It appears you are not prepared for the consequences of your actions. I offer advice, since you may not survive without it. Seek out Rielev. He waits for such as you.~ */
  IF ~~ THEN GOTO 16
END

IF WEIGHT #1 ~NumDead("AataqahGibber",4)
~ THEN BEGIN 18 // from:
  SAY #18618 /* ~You have come through after all, <GABBER>. Here, then, is the advice that I offer. Seek out Rielev. He has been waiting for one such as you.~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 19 // from: 0.0
  SAY #19308 /* ~Your name is well known amongst those who watch. Your life's thread is bright indeed, though in your path lies many a dark and frayed end.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 20 // from:
  SAY #19314 /* ~This spell heals the character by 14 Hit Points.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 21 // from: 9.0
  SAY #19322 /* ~He explains his sadistic game: In each cell, there is a magical button. If you press your button and your sibling does not, you will die, but your sibling is free.~ */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #19323 /* ~If your sibling presses the button and you do not, they will die, but you will go free. If neither you nor your sibling press the buttons, both of you will die.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 23 // from:
  SAY #38670 /* ~Verily... of that I have no doubt, Minsc. But the question is hypothetical and requires an answer born of the wisdom of <CHARNAME>, not your impatience.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 24 // from: 25.0
  SAY #38794 /* ~Ah, I see whom I must talk to. No offense, <GABBER>, but I am curious how <CHARNAME> will react to me! <CHARNAME>, I have questions! Be not afraid!~ */
  IF ~~ THEN DO ~SetGabber(Player1)
~ GOTO 0
END

IF WEIGHT #2 ~NumTimesTalkedTo(0)
Global("AataqahFight","AR0602",0)
~ THEN BEGIN 25 // from:
  SAY #38795 /* ~<GABBER>, welcome! You have escaped somewhat later than I had hoped. I am Aataqah. ~ [OGREM01] */
  IF ~IsValidForPartyDialog(Player1)
!InPartySlot(LastTalkedToBy,0)
~ THEN GOTO 24
  IF ~!IsValidForPartyDialog(Player1)
!IsValidForPartyDialog("Imoen")
~ THEN GOTO 27
  IF ~!IsValidForPartyDialog(Player1)
OR(2)
IsValidForPartyDialog("Imoen")
Name("Imoen",LastTalkedToBy)
~ THEN GOTO 26
  IF ~InPartySlot(LastTalkedToBy,0)
~ THEN GOTO 0
END

IF ~~ THEN BEGIN 26 // from: 25.2
  SAY #38796 /* ~And you are, of course, the spirited traveling companion of <CHARNAME>. I had hoped to speak with <PRO_HIMHER>, but you are certainly worthy. Yes, I am sure of that.~ */
  IF ~~ THEN DO ~SetGabber("Imoen")
~ GOTO 0
END

IF ~~ THEN BEGIN 27 // from: 25.1
  SAY #38797 /* ~I had hoped to speak with <CHARNAME>... <PRO_HESHE> is such fun to watch. But you, <GABBER>, now I turn to you.~ */
  IF ~~ THEN GOTO 0
END

IF ~~ THEN BEGIN 28 // from: 5.3 6.3
  SAY #38800 /* ~The paths before <CHARNAME> branch a thousand times. It is strangely difficult for me to see what comes.~ */
  IF ~~ THEN GOTO 8
END

IF WEIGHT #4 ~True()~ THEN BEGIN 29 // from:
  SAY #62155 /* ~The test is complete.~ */
  IF ~~ THEN DO ~CreateVisualEffectObject("SPFLSRIN",Myself)
Wait(1)
PlaySound("EFF_M38")
CreateVisualEffectObject("SPFLESHS",Myself)
DestroySelf()~ EXIT
END
