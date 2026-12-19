// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AMCLER01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AMCLER01~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #66652 /* ~Your monastery once cared for this town. But under Balthazar, you have abandoned us. The people are starving, and your master does nothing!~ [AMCLER07] */
  IF ~~ THEN EXTERN ~AMMONK01~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #66654 /* ~BAH! He is gathering mercenaries and wizards for an army! How is this more important than bringing in food for the starving children?~ [AMCLER08] */
  IF ~~ THEN EXTERN ~AMMONK01~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #66659 /* ~No! This is too important—in the name of Waukeen, I demand a meeting with Balthazar. He must be made to see the insanity of his callous actions!~ [AMCLER09] */
  IF ~~ THEN EXTERN ~AMMONK01~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #66669 /* ~Blasphemer! I will stand for your monastery's tyranny no longer!~ [AMCLER10] */
  IF ~~ THEN EXTERN ~AMMONK01~ 3
END

IF ~Global("AMTemplePlotFight","AR5500",2)~ THEN BEGIN 4 // from:
  SAY #66684 /* ~I thank you for your intervention. I fear the monk would have killed me had you not stepped in.~ */
  IF ~~ THEN REPLY #66685 /* ~I wish there was more I could have done to help.~ */ GOTO 5
  IF ~~ THEN REPLY #66687 /* ~No, thank you—I was just looking for an excuse to start a fight!~ */ GOTO 5
  IF ~~ THEN REPLY #66688 /* ~So, any kind of reward for saving your withered old carcass?~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 4.0 4.1
  SAY #66689 /* ~I was wrong to let my temper get the better of me. But I cannot just sit idly by while people starve!~ */
  IF ~~ THEN REPLY #66697 /* ~Why can't you just buy the food for them yourself?~ */ GOTO 6
  IF ~~ THEN REPLY #66700 /* ~Might there perchance be a reward for saving your life?~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 4.2 5.0 5.1
  SAY #66690 /* ~The church has spent all of its coin to buy food for the poor. We have nothing now.~ */
  IF ~~ THEN REPLY #66692 /* ~I guess I'll be going then.~ */ GOTO 7
  IF ~PartyGoldGT(999)~ THEN REPLY #66693 /* ~Please accept this donation of 1,000 gold to help feed the starving people.~ */ DO ~TakePartyGold(1000)
DestroyGold(1000)~ GOTO 8
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #66694 /* ~Thank you again for saving the meager life of this servant of Waukeen. Now I must attend to my religious duties.~ */
  IF ~~ THEN DO ~AddXP2DA("Plot13A")
DisplayStringHead(Myself,74025)
GiveItem("ring43",LastTalkedToBy)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.1
  SAY #66695 /* ~Thank you, kind <PRO_SIRMAAM>! You are most generous... I will tell everyone of your kindness! I must use this money to buy food for the poor right away!~ */
  IF ~~ THEN DO ~AddXP2DA("Plot13B")
DisplayStringHead(Myself,74025)
GiveItem("ring43",LastTalkedToBy)
ReputationInc(1)
EscapeArea()
~ EXIT
END
