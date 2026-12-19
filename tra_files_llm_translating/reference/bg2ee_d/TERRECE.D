// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TERRECE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TERRECE~

IF ~!Dead("Ployer")
~ THEN BEGIN 0 // from:
  SAY #1526 /* ~Excuse... you may call me Terrece. I know of whom you seek, the mages in black and green? What is your business with my fellows? We are... available for hire.~ */
  IF ~CheckStatGT(LastTalkedToBy,12,CHR)
~ THEN REPLY #1527 /* ~That Corneil inside seemed to know nothing about such things.~ */ DO ~SetGlobal("TerreceSpawn","GLOBAL",3)
~ GOTO 1
  IF ~CheckStatLT(LastTalkedToBy,12,CHR)
~ THEN REPLY #1528 /* ~That Corneil inside seemed to know nothing about such things.~ */ DO ~SetGlobal("TerreceSpawn","GLOBAL",3)
~ GOTO 2
  IF ~~ THEN REPLY #1529 /* ~For hire? You are a mercenary group?~ */ DO ~SetGlobal("TerreceSpawn","GLOBAL",3)
~ GOTO 3
  IF ~~ THEN REPLY #1531 /* ~I do not play games with those who indulge in killing for hire!~ */ DO ~SetGlobal("TerreceSpawn","GLOBAL",3)
~ GOTO 4
  IF ~~ THEN REPLY #1532 /* ~And what would be the going rate to acquire a group such as yours?~ */ DO ~SetGlobal("TerreceSpawn","GLOBAL",3)
~ GOTO 5
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #1530 /* ~It is not his business to know, or perhaps he just pretends to not know. I am not he. I know of them, and would relay your words if you wish.~ */
  IF ~~ THEN REPLY #1541 /* ~You speak in circles like a halfling! Tell me plain if you have something to say!~ */ GOTO 6
  IF ~~ THEN REPLY #1542 /* ~I take it you are a mercenary group of sorts. ~ */ GOTO 3
  IF ~~ THEN REPLY #1543 /* ~I have more than words to relay! They will pay for harming one of my group!~ */ GOTO 8
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #1533 /* ~Perhaps he did not like your manner. It matters not. I know whom you seek. I will relay what you wish to say. We... they have an interesting offer to present.~ */
  IF ~~ THEN REPLY #1538 /* ~Speak it then, and do not waste my time further.~ */ GOTO 6
  IF ~~ THEN REPLY #1539 /* ~Your group hires itself out then? They are mercenaries?~ */ GOTO 3
  IF ~~ THEN REPLY #1540 /* ~Relay that I am going to exact a violent payment for my comrade's suffering! ~ */ GOTO 8
END

IF ~~ THEN BEGIN 3 // from: 0.2 1.1 2.1
  SAY #1534 /* ~Perhaps. The Cowled Wizards watch mages closely, so there is a demand for mages to perform certain... tasks. Especially if they guarantee not to get caught. ~ */
  IF ~~ THEN REPLY #1535 /* ~A valuable service indeed. And what is it you wish to offer me?~ */ GOTO 7
  IF ~~ THEN REPLY #1537 /* ~You are no better than criminals! I have no interest in dealing with you.~ */ GOTO 4
  IF ~~ THEN REPLY #1536 /* ~Standard dispassionate excuse for such a group. What is it you wish from me?~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 0.3 3.1 5.1
  SAY #1544 /* ~Then the conversation shall be short. It is I who offered our services, simply out of my good will. You may dismiss me, but consider what you may gain.~ */
  IF ~~ THEN REPLY #1545 /* ~Tell me true and quick before I tire of this game!~ */ GOTO 6
  IF ~~ THEN REPLY #1546 /* ~I am listening. What is it you think you can do for me?~ */ GOTO 7
  IF ~~ THEN REPLY #1547 /* ~I have nothing to gain except an easier battle later if I kill you here and now.~ */ GOTO 9
END

IF ~~ THEN BEGIN 5 // from: 0.4 3.2
  SAY #1548 /* ~Hmm? That would depend on the service to be provided. Or not to be provided. Do you understand what I am suggesting?~ */
  IF ~~ THEN REPLY #1549 /* ~Speak your words plain! I do not have time to piece together your meaning!~ */ GOTO 6
  IF ~~ THEN REPLY #1550 /* ~I will not associate with such as you! ~ */ GOTO 4
  IF ~~ THEN REPLY #1552 /* ~Do you have a proposition to make? I will listen.~ */ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 1.0 2.0 4.0 5.0 8.0 9.1
  SAY #1554 /* ~As you wish. Our group was directed to harm one of your number, though it was just business. I am here to speak an offer of counter-employment. ~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 7 // from: 3.0 4.1 5.2 8.1
  SAY #1555 /* ~You have encountered us before, in less sociable circumstances. Now I am offering our assistance in performing a service for you. ~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 8 // from: 1.2 2.2
  SAY #1551 /* ~That is not a productive attitude. I am offering an appealing alternative. If you will not get past your emotion, we will have nothing further to say. ~ */
  IF ~~ THEN REPLY #1553 /* ~Speak your mind plain then!~ */ GOTO 6
  IF ~~ THEN REPLY #1562 /* ~What is it you think you have to offer?~ */ GOTO 7
  IF ~~ THEN REPLY #1563 /* ~If words will not convey my meaning, then perhaps violence will. ~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 4.2 8.2
  SAY #1564 /* ~I would not try it here. Others know nothing of our... disagreement. They will see you attack me, and will respond in kind. There will be no showdown here.~ */
  IF ~~ THEN REPLY #1565 /* ~Another time then. I look forward to repaying you for the suffering of my comrade.~ */ GOTO 10
  IF ~~ THEN REPLY #1568 /* ~Speak then, but do not waste my time.~ */ GOTO 6
END

IF ~~ THEN BEGIN 10 // from: 9.0 13.2 14.2 15.2 19.1
  SAY #1566 /* ~A pity we could not reach an arrangement. It would have been a wonderful surprise. I wish you well, though we will surely meet again in the course of business.~ */
  IF ~~ THEN DO ~EscapeArea()
~ UNSOLVED_JOURNAL #4834 /* ~Save Jaheira from Baron Ployer's curse

After leaving the government building, I ran into a representative of the group of magicians who cast the curse on Jaheira... a man by the name of Terrece. He offered me the opportunity to bribe his group so that they would not come to Ployer's aid against me... Apparently, they have little love for the man. We could not come to a deal, however... and I am not even sure the man could be trusted anyway. It might simply have been one of Ployer's tricks. Aside from all of this, I still need to locate Ployer himself.~ */ EXIT
END

IF ~~ THEN BEGIN 11 // from: 6.0 7.0
  SAY #1556 /* ~We performed a service for your enemy, but that contract has expired... though we have been asked to perform another task in the future. ~ */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 12 // from: 22.0
  SAY #1557 /* ~You will find him eventually, and we are to be there. Or perhaps we are not. That is the offer I make today.~ */
  IF ~~ THEN REPLY #1558 /* ~Have you no sense of duty? Do you treat all your employers this way?~ */ GOTO 23
  IF ~~ THEN REPLY #1559 /* ~An interesting offer. May I inquire as to what your absence might cost?~ */ GOTO 24
  IF ~~ THEN REPLY #1560 /* ~I have a better idea. Would you consider turning on Ployer yourselves?~ */ GOTO 14
END

IF ~~ THEN BEGIN 13 // from: 23.0
  SAY #1561 /* ~You may ask what guarantees you have that we will not turn on you in a likewise fashion... there is no guarantee but our dislike for Ployer. ~ */
  IF ~PartyGoldGT(999)
~ THEN REPLY #1567 /* ~I see. Having met Mister Ployer, I think I like those odds. You have a deal.~ */ GOTO 18
  IF ~PartyGoldGT(499)
CheckStatLT(LastTalkedToBy,14,CHR)
~ THEN REPLY #1569 /* ~I like those odds, but would 500 gold be enough?~ */ GOTO 19
  IF ~~ THEN REPLY #1570 /* ~No, I don't think I will be discussing this any further. I will take my chances later.~ */ GOTO 10
  IF ~PartyGoldGT(499)
CheckStatGT(LastTalkedToBy,13,CHR)
~ THEN REPLY #1571 /* ~I like those odds, but would 500 gold be enough?~ */ GOTO 16
  IF ~~ THEN REPLY #1572 /* ~I have a counteroffer to make. How much to have you kill Ployer yourselves?~ */ GOTO 14
  IF ~~ THEN REPLY #1582 /* ~I do not have enough gold for this. Would you consider doing it for free? ~ */ GOTO 17
END

IF ~~ THEN BEGIN 14 // from: 12.2 13.4 15.4 19.3
  SAY #1573 /* ~Interesting. Actively turning on an employer is bad for the reputation, though justifiable to those who know Ployer. Hmmm... 2,000 gold, nonnegotiable.~ */
  IF ~~ THEN REPLY #1575 /* ~A bit too rich for my blood, I'm afraid. What was that original offer again?~ */ GOTO 24
  IF ~PartyGoldGT(1999)
~ THEN REPLY #1576 /* ~You have yourself a deal! It will be worthwhile to see the look on his face!~ */ GOTO 20
  IF ~~ THEN REPLY #1577 /* ~No, I think I am through with this. I do not trust you to honor our deal.~ */ GOTO 10
END

IF ~~ THEN BEGIN 15 // from: 24.0
  SAY #1574 /* ~You may ask what guarantees you have that we will not turn on you in a likewise fashion... there is no guarantee but our dislike for Ployer.~ */
  IF ~PartyGoldGT(999)
~ THEN REPLY #1592 /* ~I see. Having met Mister Ployer, I think I like those odds. You have a deal.~ */ GOTO 18
  IF ~PartyGoldGT(499)
CheckStatLT(LastTalkedToBy,14,CHR)
~ THEN REPLY #1593 /* ~I like those odds, but would 500 be enough?~ */ GOTO 19
  IF ~~ THEN REPLY #1594 /* ~No, I don't think I will be discussing this any further. I will take my chances later.~ */ GOTO 10
  IF ~PartyGoldGT(499)
CheckStatGT(LastTalkedToBy,13,CHR)
~ THEN REPLY #1595 /* ~I like those odds, but would 500 be enough?~ */ GOTO 16
  IF ~~ THEN REPLY #1596 /* ~I have a counteroffer to make. How much to have you kill him yourselves?~ */ GOTO 14
  IF ~~ THEN REPLY #1597 /* ~I do not have enough gold for this. Would you consider doing it for free? ~ */ GOTO 17
END

IF ~~ THEN BEGIN 16 // from: 13.3 15.3
  SAY #1581 /* ~It will serve adequately. I look forward to... not... working with you or Mister Ployer again. Good day.~ */
  IF ~~ THEN DO ~AddExperienceParty(10250)
TakePartyGold(500)
SetGlobal("Bribed2","GLOBAL",1)
EscapeArea()
~ UNSOLVED_JOURNAL #4751 /* ~Save Jaheira from Baron Ployer's curse

After leaving the government building, I ran into a member of one of Baron Ployer's group of magicians, a man by the name of Terrece. It seems they have little love for him, as he offered me the opportunity to ensure that the magicians would not come to Ployer's aid the next time he called... an opportunity I took. Now all that remains is tracking down Ployer himself.~ */ EXIT
END

IF ~~ THEN BEGIN 17 // from: 13.5 15.5 19.2
  SAY #1583 /* ~No, no, I don't think that will work at all. I am sorry we could not come to an agreement. We will meet again. ~ */
  IF ~~ THEN DO ~EscapeArea()
~ UNSOLVED_JOURNAL #4834 /* ~Save Jaheira from Baron Ployer's curse

After leaving the government building, I ran into a representative of the group of magicians who cast the curse on Jaheira... a man by the name of Terrece. He offered me the opportunity to bribe his group so that they would not come to Ployer's aid against me... Apparently, they have little love for the man. We could not come to a deal, however... and I am not even sure the man could be trusted anyway. It might simply have been one of Ployer's tricks. Aside from all of this, I still need to locate Ployer himself.~ */ EXIT
END

IF ~~ THEN BEGIN 18 // from: 13.0 15.0 19.0
  SAY #1584 /* ~Very good. May we not meet at the appointed time. You may just survive now. And we are paid to not help a morally repugnant creature. Good day.~ */
  IF ~~ THEN DO ~AddExperienceParty(10250)
TakePartyGold(1000)
SetGlobal("Bribed2","GLOBAL",1)
EscapeArea()
~ UNSOLVED_JOURNAL #4751 /* ~Save Jaheira from Baron Ployer's curse

After leaving the government building, I ran into a member of one of Baron Ployer's group of magicians, a man by the name of Terrece. It seems they have little love for him, as he offered me the opportunity to ensure that the magicians would not come to Ployer's aid the next time he called... an opportunity I took. Now all that remains is tracking down Ployer himself.~ */ EXIT
END

IF ~~ THEN BEGIN 19 // from: 13.1 15.1
  SAY #1587 /* ~No... no, I don't think that will work. It will have to be 1,000. ~ */
  IF ~PartyGoldGT(999)
~ THEN REPLY #1588 /* ~Very well, you have a deal.~ */ GOTO 18
  IF ~~ THEN REPLY #1589 /* ~Then this discussion is over. Goodbye.~ */ GOTO 10
  IF ~~ THEN REPLY #1590 /* ~I do not have enough gold for this. Would you consider doing it for free? ~ */ GOTO 17
  IF ~PartyGoldGT(1999)
~ THEN REPLY #1591 /* ~I have another proposal. How much for you to kill Ployer yourselves?~ */ GOTO 14
END

IF ~~ THEN BEGIN 20 // from: 14.1
  SAY #1598 /* ~Indeed, I am sure it will be priceless. 2,000 it is, for the task of eliminating Mister Ployer. We will meet again.~ */
  IF ~~ THEN DO ~AddExperienceParty(19750)
TakePartyGold(2000)
SetGlobal("Bribed","GLOBAL",1)
EscapeArea()
~ UNSOLVED_JOURNAL #4833 /* ~Save Jaheira from Baron Ployer's curse

After leaving the government building, I ran into a member of one of Baron Ployer's group of magicians, a man by the name of Terrece. It seems they have little love for him, as he offered me the opportunity to ensure that the next time Ployer called on the magicians' aid, they would eliminate him... an opportunity I took. Now all that remains is tracking down Ployer himself.~ */ EXIT
END

IF ~Dead("Ployer")
Global("PloyerMages","GLOBAL",2)
~ THEN BEGIN 21 // from:
  SAY #1578 /* ~It has been a pleasure helping you. We will, of course, ask that you do not speak of this. It would be... unfortunate.~ */
  IF ~~ THEN DO ~SetGlobal("PloyerMages","GLOBAL",3)
ActionOverride("jamage1",EscapeArea())
ActionOverride("jamage2",EscapeArea())
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 22 // from: 11.0
  SAY #33511 /* ~We find Mister Ployer distasteful, even in comparison to others of his ilk. It would not disturb us to... make other arrangements around that task in the future.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 23 // from: 12.0
  SAY #33540 /* ~Only those that are distasteful. For not participating in Ployer's little exercise, we might charge... oh... 1,000 gold pieces.~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 24 // from: 12.1 14.0
  SAY #33541 /* ~For not participating in Ployer's little exercise, we might charge... oh... 1,000 gold pieces. This is a much lower figure than the original service cost. ~ */
  IF ~~ THEN GOTO 15
END
