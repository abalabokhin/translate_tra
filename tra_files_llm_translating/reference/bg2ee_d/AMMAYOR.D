// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AMMAYOR.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AMMAYOR~

IF ~~ THEN BEGIN 0 // from:
  SAY #66807 /* ~Please, my daughter meant no harm. Her motives were pure, even if her actions were wrong.~ [AMMAYO08] */
  IF ~~ THEN EXTERN ~AMMERC03~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #66809 /* ~People are starving... food is scarce! Asana needed your money to buy bread from the black market to feed the poor!~ [AMMAYO09] */
  IF ~~ THEN EXTERN ~AMMERC04~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #66812 /* ~Please, will no one help my daughter? Will no one stand against these brutes who have invaded our town?~ [AMMAYO10] */
  IF ~~ THEN DO ~
~ EXTERN ~AMASANA~ 1
END

IF ~Global("AsanaPlot","GLOBAL",0)~ THEN BEGIN 3 // from:
  SAY #66814 /* ~No, this is not right! Asana has done nothing wrong! You there... stranger! You are surely not afraid of these mercenaries. Can you not help my daughter?~ */
  IF ~~ THEN REPLY #66815 /* ~Are you talking to me?~ */ GOTO 4
  IF ~~ THEN REPLY #66816 /* ~Sorry, Mayor. I don't want to get involved in local politics.~ */ GOTO 5
  IF ~~ THEN REPLY #66817 /* ~Sounds like your daughter is a thief who's getting exactly what she deserves.~ */ GOTO 5
  IF ~~ THEN REPLY #66818 /* ~I will do whatever I can to help, Mayor.~ */ GOTO 9
  IF ~~ THEN REPLY #66819 /* ~Such an injustice as this must not go unchallenged!~ */ GOTO 9
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #66820 /* ~Yes, you. The townsfolk cower in terror; they let these mercenaries do whatever they please. But you... you are obviously powerful enough to stand up to these savages!~ */
  IF ~~ THEN REPLY #66821 /* ~Sorry... I don't want to get involved.~ */ GOTO 5
  IF ~~ THEN REPLY #66822 /* ~It sounds like your daughter is only getting what she deserves, Mayor.~ */ GOTO 5
  IF ~~ THEN REPLY #66823 /* ~I will not permit this barbaric act of mob justice to continue!~ */ GOTO 9
END

IF ~~ THEN BEGIN 5 // from: 3.1 3.2 4.0 4.1
  SAY #66824 /* ~My daughter is a compassionate woman, but young and impulsive. She foolishly stole money from these mercenaries to ease the suffering of the starving children of our town.~ */
  IF ~~ THEN GOTO 6
  IF ~IsValidForPartyDialog("Nalia")~ THEN EXTERN ~NALIA25J~ 4
  IF ~IsValidForPartyDialog("Korgan")~ THEN EXTERN ~KORGA25J~ 4
  IF ~IsValidForPartyDialog("Keldorn")~ THEN EXTERN ~KELDO25J~ 2
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #66825 /* ~Does she now deserve to die for her compassion? Her actions were wrong, but surely you cannot condone her execution under these circumstances, my <PRO_LADYLORD>?~ */
  IF ~~ THEN REPLY #66826 /* ~Your words have touched me—I will save your daughter's life!~ */ GOTO 9
  IF ~~ THEN REPLY #66827 /* ~Save your pitiful tale for some other sucker's ears.~ */ GOTO 7
  IF ~~ THEN REPLY #66828 /* ~What's in it for me if I help you?~ */ GOTO 8
END

IF ~~ THEN BEGIN 7 // from: 6.1
  SAY #66829 /* ~You are truly a <PRO_MANWOMAN> of stone, my <PRO_LADYLORD>! But if mercy and compassion cannot sway you, perhaps a reward might.~ */
  IF ~~ THEN REPLY #66830 /* ~Forget it—your daughter deserves to die in my book.~ */ GOTO 10
  IF ~~ THEN REPLY #66831 /* ~Okay, you have my attention. What are you offering?~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 6.2 7.1
  SAY #66832 /* ~I... I do not have much. A small trinket of magic is all I can offer. That and my eternal gratitude.~ */
  IF ~~ THEN REPLY #66833 /* ~Very well, I shall help your daughter.~ */ GOTO 9
  IF ~~ THEN REPLY #66834 /* ~No deal, Mayor. You're on your own.~ */ GOTO 10
END

IF ~~ THEN BEGIN 9 // from: 3.3 3.4 4.2 6.0 8.0
  SAY #66835 /* ~Thank you! I fear those mercenaries will execute Asana right in the street if someone does not speak to them on her behalf. Please hurry!~ [AMMAYO11] */
  IF ~~ THEN DO ~SetGlobal("AsanaPlot","GLOBAL",1)~ EXIT
END

IF ~Global("AsanaPlot","GLOBAL",2)~ THEN BEGIN 10 // from: 7.0 8.1
  SAY #66836 /* ~Heartless monster! My daughter's blood is on your hands!~ [AMMAYO12] */
  IF ~~ THEN DO ~SetGlobal("AsanaPlot","GLOBAL",2)~ EXIT
END

IF ~Global("AsanaPlot","GLOBAL",1)~ THEN BEGIN 11 // from:
  SAY #66837 /* ~Please hurry... my daughter's life hangs in the balance. I beg you to speak with the mercenaries on her behalf.~ [AMMAYO13] */
  IF ~~ THEN EXIT
END

IF ~Global("AsanaPlot","GLOBAL",3)~ THEN BEGIN 12 // from:
  SAY #66838 /* ~My daughter owes you her life! I wish I had more to give, but I insist you accept this small reward. I will tell all of Amkethran how you saved my beloved Asana!~ [AMMAYO14] */
  IF ~~ THEN DO ~SetGlobal("AsanaPlot","GLOBAL",10)
AddXP2DA("PLOT15A")
ReputationInc(1)
GiveGoldForce(500)
GiveItemCreate("compon16",LastTalkedToBy,1,0,0)
EscapeArea()
~ EXIT
END

IF ~Global("AsanaPlot","GLOBAL",4)~ THEN BEGIN 13 // from:
  SAY #66895 /* ~My daughter is gone... her fair light extinguished by the cruel world. Please... just leave me to my grief.~ [AMMAYO15] */
  IF ~~ THEN DO ~SetGlobal("AsanaPlot","GLOBAL",10)
EscapeArea()
~ EXIT
END

IF ~Global("AsanaPlot","GLOBAL",6)~ THEN BEGIN 14 // from:
  SAY #73287 /* ~Heartless monster! My daughter's blood is on your hands!~ */
  IF ~~ THEN DO ~SetGlobal("AsanaPlot","GLOBAL",10)
EscapeArea()~ EXIT
END
