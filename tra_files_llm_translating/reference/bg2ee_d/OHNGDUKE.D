// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNGDUKE.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNGDUKE~

IF ~  !IfValidForPartyDialogue("NEERA")
NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #91608 /* ~You are not one of our clients! Who let you in?~ [OH91608] */
  IF ~~ THEN REPLY #91609 /* ~We convinced the guard to let us pass. We are adventurers in urgent need of magical assistance.~ */ GOTO 2
  IF ~~ THEN REPLY #91610 /* ~Stand aside. We have come to destroy the Order of Eight Staves.~ */ GOTO 5
  IF ~~ THEN REPLY #91611 /* ~You should ask who will let you out.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #93692 /* ~You threaten me in my place of business? Bad move.~ [OH93692] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #91612 /* ~That was foolish of him.~ [OH91612] */
  IF ~~ THEN REPLY #91613 /* ~You may not think so when our business is done. Show me what you have for sale.~ */ GOTO 3
  IF ~~ THEN REPLY #91614 /* ~I've some questions I'd like you to answer.~ */ GOTO 4
  IF ~~ THEN REPLY #91615 /* ~I've had second thoughts, actually. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #93693 /* ~I hope you've cash to match your bravado, adventurer.~ [OH93693] */
  IF ~~ THEN DO ~StartStore("OHNGDUKE",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1 15.1
  SAY #91616 /* ~I sell goods, not information. ~ [OH91616] */
  IF ~~ THEN REPLY #91617 /* ~What if I want information about a certain kind of good?~ */ GOTO 8
  IF ~~ THEN REPLY #91618 /* ~In that case, you can give me the information I want for free. I plan to destroy the Order of Eight Staves. Where can I find them?~ */ GOTO 5
  IF ~~ THEN REPLY #91619 /* ~Very well. Show me what you have for sale.~ */ DO ~StartStore("OHNGDUKE",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #91620 /* ~In that case, I suppose I'll just to kill you.~ */ DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.1 4.1
  SAY #91621 /* ~I am Gul Dukeem. I manage the mercantile affairs of the enclave. I have no wish to get between you and the Order—but if you mean to do them harm, there is no way you'll leave this place alive.~ [OH91621] */
  IF ~~ THEN REPLY #91622 /* ~Is that a threat?~ */ GOTO 6
  IF ~~ THEN REPLY #91623 /* ~So be it, then! Prepare yourself.~ */ DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #91624 /* ~Not at all. I said I have no wish to get between you and the Order, and I meant it. I established this enclave, but the Order has taken over—I'd rather they weren't here at all. But you intend to kill everyone, I can't just let you in, especially as you're likely to fail. I need to have a reason.~ [OH91624] */
  IF ~~ THEN REPLY #91625 /* ~A reason?~ */ GOTO 9
  IF ~~ THEN REPLY #91626 /* ~If that's the case, I guess we'll do this the hard way.~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.1
  SAY #94470 /* ~I guess we will. Kill them!~ [OH94470] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 4.0
  SAY #91627 /* ~I have little patience for riddles. What "certain kind of good" do you mean?~ [OH91627] */
  IF ~  CheckStatGT(Player1,13,INT)
~ THEN REPLY #91628 /* ~I know that the Red Wizards import and export many kinds of merchandise—both crates and cages. I'm interested in the kind that comes in a cage.~ */ GOTO 10
  IF ~~ THEN REPLY #91629 /* ~What is your most powerful magic item?~ */ GOTO 13
  IF ~~ THEN REPLY #91630 /* ~Oh, something... illegal. ~ */ GOTO 14
  IF ~~ THEN REPLY #91631 /* ~Never mind. Just show me what you have.~ */ DO ~StartStore("OHNGDUKE",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #91632 /* ~I mean the good that will come from killing you. Die!~ */ GOTO 12
END

IF ~~ THEN BEGIN 9 // from: 6.0
  SAY #91633 /* ~We have many different items for sale. Some are not items at all: They are people. If you were to express interest in owning a slave—a wild mage slave, for instance... ~ [OH91633] */
  IF ~~ THEN REPLY #91634 /* ~Go on.~ */ GOTO 10
  IF ~~ THEN REPLY #91635 /* ~I've heard enough. Your life ends now!~ */ DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 8.0 9.0
  SAY #91636 /* ~I suppose I could open the door to the back so you could examine a prospective purchase.~ [OH91636] */
  IF ~~ THEN REPLY #91637 /* ~I would like to examine the goods before I part with my hard-earned cash.~ */ GOTO 11
  IF ~~ THEN REPLY #91638 /* ~On second thought, it might be easier just to kill you.~ */ GOTO 12
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #94471 /* ~Very good. Follow me.~ [OH94471] */
  IF ~~ THEN DO ~SetGlobal("OHN_DUKEEM_PLOT","OH6300",1)
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHNCUT09")
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 8.4 10.1 13.1
  SAY #94472 /* ~Wrong move. Kill them!~ [OH94472] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 8.1 14.0
  SAY #91639 /* ~Why not just take a look at what we're offering?~ [OH91639] */
  IF ~~ THEN REPLY #91640 /* ~Very well. Show me what you have.~ */ DO ~StartStore("OHNGDUKE",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #91641 /* ~I think I'd rather just kill you.~ */ GOTO 12
END

IF ~~ THEN BEGIN 14 // from: 8.2
  SAY #91642 /* ~A little vague...~ [OH91642] */
  IF ~~ THEN GOTO 13
END

IF ~  OR(2)
Global("OHN_NEERA_VS_GUL","OH6300",1)
!IfValidForPartyDialogue("NEERA")
NumTimesTalkedToGT(0)
GlobalLT("OHN_DUKEEM_PLOT","OH6300",1)
~ THEN BEGIN 15 // from:
  SAY #91643 /* ~Need something else? You might want to take a look at what the others have to offer.~ [OH91643] */
  IF ~~ THEN REPLY #91644 /* ~Yes, let me see your goods again.~ */ DO ~StartStore("OHNGDUKE",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #91645 /* ~What I need is information.~ */ GOTO 4
  IF ~~ THEN REPLY #91646 /* ~No, I don't need anything. Farewell.~ */ EXIT
END

IF ~  Global("OHN_DUKEEM_PLOT","OH6300",3)
!GlobalGT("OHN_PLOT","GLOBAL",4)
~ THEN BEGIN 16 // from:
  SAY #91647 /* ~Spare me! Oh, please spare me! I've done nothing wrong, nothing! I am just a merchant; the other enterprises of the Red Wizards are no concern of mine. Please, let me live; I have access to a steady supply of wonderful items that are sure to make you even more powerful, and I'll give you a discount!~ [OH91647] */
  IF ~~ THEN REPLY #91648 /* ~You are a slaver. That alone is reason enough to kill you, even if you were not involved in the kidnap of my friends. You die now.~ */ DO ~Enemy()
~ EXIT
  IF ~~ THEN REPLY #91649 /* ~No. Why would I trust you? You die now.~ */ DO ~Enemy()
~ EXIT
  IF ~~ THEN REPLY #91640 /* ~Very well. Show me what you have.~ */ DO ~SetGlobal("OHN_DUKEEM_PLOT","OH6300",4)
StartStore("OHNGDUKE",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #91650 /* ~Perhaps you are worth something after all, then. Stay put, then, and don't THINK of betraying me.~ */ DO ~SetGlobal("OHN_DUKEEM_PLOT","OH6300",4)
~ EXIT
  IF ~~ THEN REPLY #91651 /* ~I care nothing for your goods, but I will not kill you, either. Run away and don't come back.~ */ DO ~EscapeArea()
~ EXIT
END

IF ~  Global("OHN_DUKEEM_PLOT","OH6300",4)
!GlobalGT("OHN_PLOT","GLOBAL",4)
~ THEN BEGIN 17 // from:
  SAY #91652 /* ~Thank you for sparing my life. You have a question for me?~ [OH91652] */
  IF ~  CheckStatGT(Player1,15,INT)
Global("ohn_know_slave_key","OH6300",1)
HasItem("OHNKEY02",Myself)
~ THEN REPLY #91653 /* ~Yes, in fact I do. The master key to the slaves' quarters. Where is it?~ */ GOTO 18
  IF ~~ THEN REPLY #91644 /* ~Yes, let me see your goods again.~ */ DO ~StartStore("OHNGDUKE",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #91654 /* ~No, no questions. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #91655 /* ~But you don't mean to free—~ [OH91655] */
  IF ~~ THEN REPLY #91656 /* ~Yes, I do. Where is the key, Dukeem?~ */ GOTO 19
  IF ~~ THEN REPLY #91657 /* ~Actually, you're right. I don't. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #91658 /* ~I suppose there's nothing I can do about it. I bid farewell to the lucrative half of this enterprise, but losing that is better than losing my life. Here, take the key.~ [OH91658] */
  IF ~~ THEN REPLY #91659 /* ~A wise decision. Farewell.~ */ DO ~GiveItem("OHNKEY02",LastTalkedToBy(Myself))
~ EXIT
END

IF ~  GlobalGT("OHN_PLOT","GLOBAL",4)
~ THEN BEGIN 20 // from:
  SAY #91660 /* ~Welcome back, <CHARNAME>. ~ [OH91660] */
  IF ~~ THEN GOTO 21
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN EXTERN ~NEERAJ~ 102
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #91669 /* ~What can I do for you today?~ [OH91669] */
  IF ~~ THEN REPLY #91670 /* ~Let me see your wares.~ */ DO ~StartStore("OHNGDUKE",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #91671 /* ~Nothing, actually. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 22 // from:
  SAY #91683 /* ~I had no idea!~ [OH91683] */
  IF ~~ THEN EXTERN ~OHNREDW1~ 1
END

IF ~  IfValidForPartyDialogue("NEERA")
~ THEN BEGIN 23 // from:
  SAY #90285 /* ~We aren't open for business yet. Who let you in?~ [OH90285] */
  IF ~  Global("OHN_NEERA_VS_GUL","OH6300",0)
~ THEN REPLY #90286 /* ~The guard. We are adventurers in urgent need of magical items.~ */ EXTERN ~NEERAJ~ 105
  IF ~  Global("OHN_NEERA_VS_GUL","OH6300",1)
~ THEN REPLY #90286 /* ~The guard. We are adventurers in urgent need of magical items.~ */ GOTO 27
  IF ~~ THEN REPLY #90287 /* ~We are here to destroy the Order of Eight Staves. Stand aside.~ */ GOTO 26
  IF ~~ THEN REPLY #90288 /* ~I'll open you soon enough—from your navel to your neck. Prepare yourself!~ */ EXTERN ~NEERAJ~ 106
END

IF ~~ THEN BEGIN 24 // from:
  SAY #93686 /* ~Kill them!~ [OH93686] */
  IF ~~ THEN DO ~ActionOverride("OHNGDUKE",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 25 // from:
  SAY #93687 /* ~It's Lanneth and her lackeys you seek? You should have said so. Do you have an appointment?~ [OH93687] */
  IF ~~ THEN EXTERN ~NEERAJ~ 110
END

IF ~~ THEN BEGIN 26 // from: 23.2
  SAY #90296 /* ~I should have known. Here for Lanneth and her lackeys, eh? I don't suppose you have a... an appointment to destroy them?~ [OH90296] */
  IF ~~ THEN EXTERN ~NEERAJ~ 110
END

IF ~~ THEN BEGIN 27 // from: 23.1
  SAY #90298 /* ~I am Gul Dukeem. I manage the mercantile affairs of the enclave. I have no wish to get between you and the Order—but if you're trying to stop them, there's no way you'll leave this place alive.~ [OH90298] */
  IF ~~ THEN REPLY #90299 /* ~If you wished to remain neutral, you shouldn't have threatened us.~ */ EXTERN ~NEERAJ~ 111
  IF ~  Global("OHN_NEERA_VS_GUL","OH6300",0)
~ THEN REPLY #90300 /* ~Perhaps we can come to an arrangement, then. I need supplies.~ */ EXTERN ~NEERAJ~ 107
  IF ~  Global("OHN_NEERA_VS_GUL","OH6300",1)
~ THEN REPLY #90300 /* ~Perhaps we can come to an arrangement, then. I need supplies.~ */ DO ~StartStore("OHNGDUKE",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #90301 /* ~We may not leave this place alive, but you definitely won't.~ */ EXTERN ~NEERAJ~ 112
END

IF ~~ THEN BEGIN 28 // from:
  SAY #98550 /* ~I am Gul Dukeem. I manage the mercantile affairs of the enclave. What can I do for you?~ [OH98550] */
  IF ~~ THEN REPLY #98551 /* ~Tell me where I can find the Order of Eight Staves and then get out of my way.~ */ GOTO 29
  IF ~~ THEN REPLY #98552 /* ~What sort of items do you have for sale?~ */ DO ~StartStore("OHNGDUKE",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #98553 /* ~You can die quickly.~ */ EXTERN ~NEERAJ~ 114
END

IF ~~ THEN BEGIN 29 // from: 28.0
  SAY #98555 /* ~I should have known. I have no wish to get between you and the Order—but if you're trying to stop them, there's no way you'll leave this place alive.~ [OH98555] */
  IF ~~ THEN REPLY #90299 /* ~If you wished to remain neutral, you shouldn't have threatened us.~ */ EXTERN ~NEERAJ~ 111
  IF ~  OR(2)
Global("OHN_NEERA_VS_GUL","OH6300",1)
CheckStatGT(Player1,15,CHR)
~ THEN REPLY #90300 /* ~Perhaps we can come to an arrangement, then. I need supplies.~ */ DO ~StartStore("OHNGDUKE",LastTalkedToBy(Myself))
~ EXIT
  IF ~  Global("OHN_NEERA_VS_GUL","OH6300",0)
CheckStatLT(Player1,16,CHR)
~ THEN REPLY #90300 /* ~Perhaps we can come to an arrangement, then. I need supplies.~ */ EXTERN ~NEERAJ~ 113
  IF ~~ THEN REPLY #90301 /* ~We may not leave this place alive, but you definitely won't.~ */ EXTERN ~NEERAJ~ 112
END
