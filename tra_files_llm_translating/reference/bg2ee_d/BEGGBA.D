// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BEGGBA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BEGGBA~

IF ~ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
Gender(LastTalkedToBy,FEMALE)
~ THEN BEGIN 0 // from:
  SAY #8500 /* ~That is all right. I shall find my own way about, thank you.~ */
  IF ~~ THEN REPLY #8513 /* ~Due to the nature of our calling, so few paladins live to see their fortieth year... but the Radiant Heart accepts nothing less, <GABBER>.~ */ DO ~TakePartyGold(1)
~ GOTO 9
  IF ~~ THEN REPLY #8512 /* ~Potion of Squirrel Change~ */ DO ~TakePartyGold(1)
~ GOTO 11
  IF ~~ THEN REPLY #8514 /* ~You've never known a day of hardship in your life, and yet you think that you know all! To the Hells with you, Keldorn!~ */ EXIT
END

IF ~ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
Gender(LastTalkedToBy,MALE)
~ THEN BEGIN 1 // from:
  SAY #8501 /* ~Worry not, young knight. You are well along the journey of the righteous path now. Torm has forgiven all.~ */
  IF ~~ THEN REPLY #8515 /* ~Already it begins. Anomen, I am on your side. I wish to be your friend and help you to turn your life around. Do not refuse aid in your hour of need.~ */ EXIT
  IF ~~ THEN REPLY #8516 /* ~So, Nalia, saved any poor from their impoverished status lately? Your concerns for those in destitute poverty, something you would have little insight into, is rather... charming.~ [VICONI50] */ DO ~TakePartyGold(1)
~ GOTO 10
  IF ~~ THEN REPLY #8517 /* ~Viconia, it's simply a matter of even distribution of goods. There are those whose consumption is a crime against nature, and that injustice should be corrected whenever possible.~ [NALIA45] */ DO ~TakePartyGold(1)
~ GOTO 8
END

IF ~ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
Gender(LastTalkedToBy,MALE)
~ THEN BEGIN 2 // from:
  SAY #8502 /* ~I have come to petition for your service. I have need of an experienced knight to assist me in my journeys.~ */
  IF ~~ THEN REPLY #8519 /* ~My kinship with the disenfranchised is my own affair, Viconia. To deny the need to help our fellows is cruel arrogance. And I am simply not that type of person.~ */ DO ~TakePartyGold(1)
~ GOTO 7
  IF ~~ THEN REPLY #8518 /* ~There is nothing wrong with my life that hasn't been caused by your ilk! I should kill you for treating me like a child.~ */ EXIT
END

IF ~ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
Gender(LastTalkedToBy,FEMALE)
~ THEN BEGIN 3 // from:
  SAY #8503 /* ~Staff of the High Forest~ */
  IF ~~ THEN REPLY #8520 /* ~In time, you will see, boy, that you act like a child.~ */ DO ~TakePartyGold(1)
~ GOTO 9
  IF ~~ THEN REPLY #8521 /* ~Your egalitarian streak is an affront to determinism. The poor remain poor because they are lacking in the self-will and determination to seek higher stations.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #8504 /* ~Staff of the High Forest +2~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #8505 /* ~This staff was the culmination of a cycle of seasons in which Cernd meditated on his role within nature. His perch for this personal journey was next to a sapling, a young oak that was a particular interest of study; it seemed odd, and yet somehow wonderfully ordered. At the coming of spring, Cernd examined it one last time, and it came loose in his hands, a living staff, granted as a boon from nature herself. It has grown to fit his grip, and few others may wield it. 

STATISTICS:

Equipped abilities:
– Regenerate 1 Hit Point every 2 rounds

THAC0: +2
Damage: 1d6+2 (crushing)
Speed Factor: 2
Proficiency Type: Quarterstaff
Type: Two-handed

Weight: 3~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #8506 /* ~Cloak of the High Forest~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 2.0
  SAY #8507 /* ~Cloak of the High Forest +1~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 1.2
  SAY #8508 /* ~When younger, Cernd spent a cycle of seasons meditating on his role within nature. He made no shelter, wanting to feel the land unhindered. Nature may have appreciated the intent, for she also knows that for all their dedication, at times her children can be foolish. Cernd found this cloak before the cold season set in, seemingly woven to fit him from the very undergrowth. The message was clear: He can appreciate the rain while still seeking shelter from it. Only Cernd may use this cloak.

STATISTICS:

Equipped abilities:
– Armor Class: +1
– Saving Throws: +1

Weight: 3~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 0.0 3.0
  SAY #8509 /* ~This is the poison given to you by Lord Khellon. He suggests that you find the holy font of the druid grove and pour the poison into it so that the druids will be weakened and easy to kill.

STATISTICS:

Weight: 1~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 1.1
  SAY #8510 /* ~Do not let your removal from the Order color your choices, Anomen. There is a lesson to be learned from this.~ [KELDOR53] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 0.1
  SAY #8511 /* ~This is the poison given to you by Lord Khellon. He suggests that you find the holy font of the druid grove and pour the poison into it so that the druids will be weakened and easy to kill.

STATISTICS:

Weight: 1~ */
  IF ~~ THEN EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 12 // from:
  SAY #8522 /* ~Your words hold no meaning to me. Save them, ere I take mind to shove them back down your throat.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 13 // from:
  SAY #8940 /* ~I am unsure because you are probably as I remember you as well: a scared little man that runs out on those that need him most. I have nothing to say to you.~ */
  IF ~~ THEN EXIT
END
