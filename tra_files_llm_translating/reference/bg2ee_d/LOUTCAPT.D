// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : LOUTCAPT.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~LOUTCAPT~

IF ~NumTimesTalkedTo(0)
Global("VittorioJob","GLOBAL",0)
!Dead("Vittorio")
!StateCheck("Vittorio",STATE_SLEEPING)
~ THEN BEGIN 0 // from:
  SAY #28527 /* ~I be Dennis... the leader of my mercenary fellows here out o' Riatavin. If you want to keep yer face on straight, you'll stay well clear of us.~ */
  IF ~~ THEN REPLY #28528 /* ~Fine... so long as you steer clear of me.~ */ GOTO 1
  IF ~~ THEN REPLY #28529 /* ~Why can't we be friends? Here, I'll buy you an ale.~ */ GOTO 2
  IF ~~ THEN REPLY #28530 /* ~With a stench like yours, staying clear of you and your pals will not be a problem.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0 2.0 4.1
  SAY #28531 /* ~Agreed. Now get lost.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1 4.2
  SAY #28532 /* ~I have plenty of ale, and so do my soldiers. Last time, <PRO_GIRLBOY>... step back and go away.~ */
  IF ~~ THEN REPLY #28533 /* ~Well, if you're going to be rude about it, I'll go... just keep clear of me.~ */ GOTO 1
  IF ~~ THEN REPLY #28535 /* ~I don't take insults lightly. I suggest you apologize or things will get ugly...~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #28536 /* ~Too late, <PRO_GIRLBOY>!~ */
  IF ~~ THEN DO ~Shout(89)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.2
  SAY #28537 /* ~Are you trying to be funny? I suggest you apologize, little <PRO_GIRLBOY>, before things get... heated.~ */
  IF ~~ THEN REPLY #28538 /* ~Did I say stench? I meant putrid, nauseating, undead-repelling, vomit-inducing aroma. So sorry.~ */ GOTO 5
  IF ~~ THEN REPLY #28539 /* ~Fine. Just steer clear of me as well.~ */ GOTO 1
  IF ~~ THEN REPLY #28540 /* ~I apologize, sir. Meant nothing by it. How about I buy you an ale?~ */ GOTO 2
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #28541 /* ~You asked for it, <PRO_GIRLBOY>!~ */
  IF ~~ THEN DO ~Shout(89)
Enemy()
~ EXIT
END

IF ~Global("VittorioJob","GLOBAL",0)
~ THEN BEGIN 6 // from:
  SAY #28542 /* ~Take a hike. Not interested in chattin' with ye.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #28544 /* ~Don't threaten me, you sorry excuse for a thief... I owe you nothing!~ [LOUTCA02] */
  IF ~~ THEN EXTERN ~LOUT~ 11
END

IF ~~ THEN BEGIN 8 // from:
  SAY #28546 /* ~You've a nerve, drunkard! You took my sweet mother's gong! You stole it and traded it for ale, didn't you?! Didn't you?! ~ */
  IF ~~ THEN EXTERN ~LOUT~ 12
END

IF ~~ THEN BEGIN 9 // from:
  SAY #28549 /* ~Hold, you drunken fool! You'll go nowhere until I get that gong!~ */
  IF ~~ THEN EXTERN ~LOUT~ 14
END

IF ~~ THEN BEGIN 10 // from:
  SAY #28556 /* ~He did. The gong belonged to my mother... it was her dowry and worth a great deal of coin. This damnable lout here stole it before my lessons were even finished!~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #28557 /* ~And he will pay for it dearly if it isn't returned to me...~ */
  IF ~~ THEN REPLY #28558 /* ~Is there no way that this can be worked out, Dennis?~ */ GOTO 12
  IF ~~ THEN REPLY #28559 /* ~You'll not touch him so long as I am about.~ */ GOTO 14
  IF ~~ THEN REPLY #28560 /* ~Sorry, Vittorio, but you're on your own.~ */ GOTO 15
END

IF ~~ THEN BEGIN 12 // from: 11.0 14.1
  SAY #28561 /* ~Not unless I get my family's gong back, there isn't!~ */
  IF ~~ THEN EXTERN ~LOUT~ 16
END

IF ~~ THEN BEGIN 13 // from:
  SAY #28563 /* ~Then I suggest you do it, old man!~ */
  IF ~~ THEN EXTERN ~LOUT~ 17
END

IF ~~ THEN BEGIN 14 // from: 11.1
  SAY #28569 /* ~You mean you would actually aid this criminal? He is a thief and a drunkard! He stole my family's property! I should kill him for what he's done!~ */
  IF ~~ THEN REPLY #28570 /* ~As I said, you will not touch him!~ */ GOTO 16
  IF ~~ THEN REPLY #28571 /* ~Is there no way to work this out, then?~ */ GOTO 12
  IF ~~ THEN REPLY #28572 /* ~Did you actually steal this man's gong, Vittorio?~ */ EXTERN ~LOUT~ 15
  IF ~~ THEN REPLY #28573 /* ~Fine. Do what you want... it's got nothing to do with me.~ */ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 11.2 14.3
  SAY #28574 /* ~That's it, Vittorio... either cough up my gong right now... or you are a dead drunk...~ */
  IF ~~ THEN EXTERN ~LOUT~ 18
END

IF ~~ THEN BEGIN 16 // from: 14.0 24.2
  SAY #28576 /* ~If I have to deal with you first, then that's just fine with me!~ */
  IF ~~ THEN DO ~Shout(89)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 17 // from:
  SAY #28577 /* ~Vittorio is going nowhere until I get my gong.~ */
  IF ~~ THEN REPLY #28579 /* ~Very well, I'll try to find it. Where is this gong, Vittorio?~ */ EXTERN ~LOUT~ 19
  IF ~~ THEN REPLY #28580 /* ~Well, it's not my concern. Deal with it yourselves.~ */ GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.1
  SAY #28582 /* ~Listen... I know that you're not really involved in this. But I do want my mother's gong back. If you get it for me, I'll not only consider Vittorio's debt even, I'll make it worth your while.~ */
  IF ~!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Nalia")~ THEN GOTO 19
  IF ~IsValidForPartyDialog("Aerie")~ THEN EXTERN ~AERIEJ~ 71
  IF ~!IsValidForPartyDialog("Aerie")
IsValidForPartyDialog("Keldorn")~ THEN EXTERN ~KELDORJ~ 124
  IF ~!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Keldorn")
IsValidForPartyDialog("Nalia")~ THEN EXTERN ~NALIAJ~ 243
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #28583 /* ~I've a few items of potent magic that are worth plenty if you were to sell them... I'd be willing to part with one for the gong returned. What say you?~ */
  IF ~~ THEN REPLY #28584 /* ~All right, I'm interested. Where is the gong, Vittorio?~ */ EXTERN ~LOUT~ 19
  IF ~~ THEN REPLY #28585 /* ~Fine. I'll go and find this gong for you.~ */ EXTERN ~LOUT~ 20
  IF ~~ THEN REPLY #28586 /* ~I said I wasn't interested. See you around.~ */ GOTO 21
END

IF ~~ THEN BEGIN 20 // from:
  SAY #28588 /* ~I'll just keep Vittorio here as my company until your return. My thanks for your assistance.~ */
  IF ~!IsValidForPartyDialog("Viconia")
!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("Jan")~ THEN DO ~SetGlobal("DennisJob","GLOBAL",1)
~ UNSOLVED_JOURNAL #34291 /* ~Recover Dennis's mother's gong

It seems that Dennis isn't quite the culprit Vittorio made him out to be. Vittorio stole the man's gong... or at least his mother's... and I have agreed to go and find the gong and return it. Vittorio says that he sold it to a fence by the name of Roger, who has his shop in the sewers. Dennis will hold on to Vittorio until I return with the gong, apparently.~ */ EXIT
  IF ~IsValidForPartyDialog("Viconia")~ THEN DO ~SetGlobal("DennisJob","GLOBAL",1)~ UNSOLVED_JOURNAL #34291 /* ~Recover Dennis's mother's gong

It seems that Dennis isn't quite the culprit Vittorio made him out to be. Vittorio stole the man's gong... or at least his mother's... and I have agreed to go and find the gong and return it. Vittorio says that he sold it to a fence by the name of Roger, who has his shop in the sewers. Dennis will hold on to Vittorio until I return with the gong, apparently.~ */ EXTERN ~VICONIJ~ 50
  IF ~!IsValidForPartyDialog("Viconia")
IsValidForPartyDialog("Anomen")~ THEN DO ~SetGlobal("DennisJob","GLOBAL",1)~ UNSOLVED_JOURNAL #34291 /* ~Recover Dennis's mother's gong

It seems that Dennis isn't quite the culprit Vittorio made him out to be. Vittorio stole the man's gong... or at least his mother's... and I have agreed to go and find the gong and return it. Vittorio says that he sold it to a fence by the name of Roger, who has his shop in the sewers. Dennis will hold on to Vittorio until I return with the gong, apparently.~ */ EXTERN ~ANOMENJ~ 197
  IF ~!IsValidForPartyDialog("Viconia")
!IsValidForPartyDialog("Anomen")
IsValidForPartyDialog("Jan")~ THEN DO ~SetGlobal("DennisJob","GLOBAL",1)~ UNSOLVED_JOURNAL #34291 /* ~Recover Dennis's mother's gong

It seems that Dennis isn't quite the culprit Vittorio made him out to be. Vittorio stole the man's gong... or at least his mother's... and I have agreed to go and find the gong and return it. Vittorio says that he sold it to a fence by the name of Roger, who has his shop in the sewers. Dennis will hold on to Vittorio until I return with the gong, apparently.~ */ EXTERN ~JANJ~ 110
END

IF ~~ THEN BEGIN 21 // from: 19.2
  SAY #28589 /* ~Well, Vittorio... I guess it's just you and me now. I guess since you don't have the gong... the price is coming out of your hide!~ */
  IF ~~ THEN EXTERN ~LOUT~ 21
END

IF ~Global("VittorioJob","GLOBAL",1)
Dead("Vittorio")
CombatCounter(0)
~ THEN BEGIN 22 // from:
  SAY #28595 /* ~Well. So much for that.~ */
  IF ~~ THEN DO ~EraseJournalEntry(34290)
EraseJournalEntry(34291)
EraseJournalEntry(34294)
EraseJournalEntry(34295)
EraseJournalEntry(34296)
EraseJournalEntry(34299)
EraseJournalEntry(34300)
Shout(81)
EscapeArea()
~ SOLVED_JOURNAL #47651 /* ~Help Vittorio collect his debt

A drunken man by the name of Vittorio had approached me in the street, claiming a Captain Dennis owed him money. Turns out it was more the other way around, and the drunken lout ended up killed in the bar. A pity.~ */ EXIT
END

IF ~~ THEN BEGIN 23 // from: 24.0
  SAY #28601 /* ~Well, Vittorio... I suppose that means your time has run out, hasn't it?~ */
  IF ~~ THEN EXTERN ~LOUT~ 26
END

IF ~Global("DennisJob","GLOBAL",1)
!PartyHasItem("MISC6B")
!Dead("Vittorio")
!StateCheck("Vittorio",STATE_SLEEPING)
~ THEN BEGIN 24 // from:
  SAY #28609 /* ~So... you haven't found it yet. Does this mean that you no longer intend to look?~ */
  IF ~~ THEN REPLY #28610 /* ~That's right. This has gotten too complicated, and I'm through with trying.~ */ GOTO 23
  IF ~~ THEN REPLY #28611 /* ~I just need to know where Vittorio thinks the gong is.~ */ EXTERN ~LOUT~ 27
  IF ~~ THEN REPLY #28612 /* ~That's correct... but nor will I allow you to touch this man, Dennis! You'll release him at once!~ */ GOTO 16
  IF ~~ THEN REPLY #28613 /* ~No, no. I'll keep trying to find it.~ */ GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.3
  SAY #28614 /* ~Excellent. Vittorio and I will await your return.~ */
  IF ~~ THEN EXTERN ~LOUT~ 28
END

IF ~Global("DennisJob","GLOBAL",1)
PartyHasItem("MISC6B")
!Dead("Vittorio")
!StateCheck("Vittorio",STATE_SLEEPING)~ THEN BEGIN 26 // from:
  SAY #28615 /* ~You have the gong? Excellent. Mother will be very pleased. As I promised, here is your reward... it should fetch an excellent price, unless you find another use for it.~ */
  IF ~~ THEN DO ~EraseJournalEntry(34290)
EraseJournalEntry(34291)
EraseJournalEntry(34294)
EraseJournalEntry(34295)
EraseJournalEntry(34296)
EraseJournalEntry(34299)
EraseJournalEntry(34300)
TakePartyItem("MISC6B")
GiveGoldForce(1500)
GiveItem("DAGG11",LastTalkedToBy)
AddXPObject(Player1,16500)
AddXPObject(Player2,16500)
AddXPObject(Player3,16500)
AddXPObject(Player4,16500)
AddXPObject(Player5,16500)
AddXPObject(Player6,16500)
~ SOLVED_JOURNAL #47581 /* ~Recover Dennis's mother's gong

I've returned the gong to Captain Dennis, who let Vittorio go on his way. At least the whole chase was not entirely in vain. Still... the next time some drunken lout stumbles up to ask me for aid, I might have to consider more carefully.~ */ GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #28616 /* ~And you, Vittorio... you can go. But I warn you to stay out of my way... I don't even want to hear your name, you foul drunkard!~ */
  IF ~~ THEN DO ~SetGlobal("ACH_TO_THE","GLOBAL",1)
~ EXTERN ~LOUT~ 29
END

IF ~~ THEN BEGIN 28 // from:
  SAY #28618 /* ~Grrr. You've got gall. But... I suppose I've got my gong. I'll pay half of your tab, fool. Now get out.~ */
  IF ~~ THEN EXTERN ~LOUT~ 30
END

IF ~Global("DennisJob","GLOBAL",0)
PartyHasItem("MISC6B")
~ THEN BEGIN 29 // from:
  SAY #28621 /* ~Wh... what? That gong you have! That is my mother's gong! How did you get that?! Give it to me immediately!~ */
  IF ~~ THEN REPLY #28622 /* ~It's yours? Very well, I have little enough use for it... here you go.~ */ DO ~TakePartyItem("MISC6B")
~ GOTO 30
  IF ~~ THEN REPLY #28623 /* ~I rescued it from the lair of an ogre mage fairly. If you want it, you can buy it from me.~ */ GOTO 32
  IF ~~ THEN REPLY #28624 /* ~I'll hand nothing over! Begone with your foul breath and your demands!~ */ GOTO 33
END

IF ~~ THEN BEGIN 30 // from: 29.0
  SAY #28626 /* ~My thanks! I have been looking for this ever since that drunken lout stole it! Here... take this magic item as a reward... it will fetch you a fair price if you wish to sell it. ~ */
  IF ~~ THEN DO ~GiveItem("DAGG11",LastTalkedToBy)
AddExperienceParty(3000)~ GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 30.0 32.0
  SAY #28628 /* ~Mother will be so pleased. I think it is time to return to Riatavin right now. Come along, men.~ */
  IF ~~ THEN DO ~SetGlobal("DennisHasGong","GLOBAL",1)
ActionOverride("Vittorio",EscapeArea())
Shout(81)
EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 32 // from: 29.1
  SAY #28629 /* ~Hmmm... I suppose I could do that. Here... I have 500 gold pieces. That's a fair price for the gong... I'll not offer a copper more.~ */
  IF ~~ THEN REPLY #28631 /* ~All right, that is acceptable.~ */ DO ~TakePartyItem("MISC6B")
GiveGoldForce(500)
AddexperienceParty(3000)
~ GOTO 31
  IF ~~ THEN REPLY #28632 /* ~Well, I suppose I'll just keep it then.~ */ GOTO 33
END

IF ~~ THEN BEGIN 33 // from: 29.2 32.1
  SAY #28630 /* ~Then I'll take it from your dead body! Men... attack!~ */
  IF ~~ THEN DO ~Shout(89)
Enemy()
~ EXIT
END

IF ~Global("VittorioJob","GLOBAL",1)
!Global("DennisJob","GLOBAL",1)
!Dead("Vittorio")
!StateCheck("Vittorio",STATE_SLEEPING)~ THEN BEGIN 34 // from:
  SAY #37859 /* ~What are you doin' here, you drunken lout?! I thought you were well enough banned from this place!~ [LOUTCA01] */
  IF ~~ THEN EXTERN ~LOUT~ 10
END
