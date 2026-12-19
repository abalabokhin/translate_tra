// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SAHPR2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SAHPR2~

IF ~Dead("sahkng01")
Global("RebelsAttack","AR2300",2)
~ THEN BEGIN 0 // from:
  SAY #46583 /* ~Ahhh, yeees... So I am now the king of the City-of-Caverns! The mad tyrant is dead, and we are well rid of him! May Sekolah gnaw upon his bones for an eternity!~ [SAHPR207] */
  IF ~~ THEN DO ~SetGlobal("RebelsAttack","AR2300",3)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #46584 /* ~You have done our people a great service, <PRO_RACE>!~ */
  IF ~~ THEN EXTERN ~SAHPR4~ 4
END

IF ~~ THEN BEGIN 2 // from:
  SAY #46587 /* ~And now the City-of-Caverns is saved. The prophecy is completed... even if not quite the way that pale eel thought it would be, eh?~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #46588 /* ~We owe you a debt, <PRO_RACE>. We are unfamiliar with your kind, but you are welcome amongst us. And you did more than was asked, bearing the brunt of the battle.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #46589 /* ~For that, I give you the first spoils of war. Take the treasury key from Ixilthetocal's corpse... use it to enter the city's treasury and take what you will.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #46590 /* ~I am feeling generous today... To enter the Underdark, you need the magic rope from the king's corpse. Use it to go down the pit behind my former throne.~ */
  IF ~~ THEN DO ~AddXPObject(Player1,60500)
AddXPObject(Player2,60500)
AddXPObject(Player3,60500)
AddXPObject(Player4,60500)
AddXPObject(Player5,60500)
AddXPObject(Player6,60500)
EraseJournalEntry(6467)
EraseJournalEntry(16669)
EraseJournalEntry(15809)
EraseJournalEntry(10116)
EraseJournalEntry(10109)
EraseJournalEntry(7170)
EraseJournalEntry(10931)
EraseJournalEntry(6587)
EraseJournalEntry(19432)
SetGlobal("senityilijob","GLOBAL",2)
SetGlobal("villynatyjob","GLOBAL",2)
RunAwayFrom("sahkng01",15)
~ SOLVED_JOURNAL #22948 /* ~The prophecy of Sekolah

The mad king of the sahuagin is dead, and the rebel prince Villynaty has assumed their throne, thanking me for helping to restore the weakened sahuagin to strength and saving their city. He told me I should take the treasury key on Ixilthetocal's corpse and take whatever I wanted from the treasury as a reward before I go to the Underdark.~ */ EXIT
END

IF ~PartyHasItem("MISC8Q")
NumTimesTalkedTo(0)
Global("Hostilecity","GLOBAL",0)
!Dead("sahkng01")
!Dead("sahpr1")
Allegiance(Myself,NEUTRAL)~ THEN BEGIN 6 // from:
  SAY #46651 /* ~Ahhh, so it seems the surface creatures we have heard soo much about have finally come to see us. Are these the ones that your mother spoke of, Sallinithyl?~ [SAHPR208] */
  IF ~~ THEN EXTERN ~SAHPR4~ 6
END

IF ~~ THEN BEGIN 7 // from:
  SAY #46653 /* ~Hah! I do not think the description had to be all that specific. As if they would be anyone else, ugly as they are. Their flesh, it is so soft and scaleless...~ */
  IF ~!IsValidForPartyDialog("Minsc")~ THEN GOTO 8
  IF ~IsValidForPartyDialog("Minsc")~ THEN EXTERN ~MINSCJ~ 167
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #46654 /* ~But your hideous appearance means little. As does this nonsense about Sekolah sending you, as Sallinithyl and her mother seem to believe so strongly.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #46655 /* ~What matters is that mad Ixilthetocal has sent you surface beings to collect my heart. He is so certain of your success that now is the perfect time to strike!~ */
  IF ~~ THEN EXTERN ~SAHPR4~ 7
END

IF ~~ THEN BEGIN 10 // from:
  SAY #46658 /* ~Do not attack any guards. This will tip off Ixilthetocal to your treachery. Wait for our attack, then launch your own assault on the king and his baron.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #46659 /* ~I will come as soon as I can. Once Ixilthetocal and Thelokassyil are dead, I shall take the throne of the City-of-Caverns. The madman shall be dead!~ */
  IF ~~ THEN EXTERN ~SAHPR4~ 8
END

IF ~~ THEN BEGIN 12 // from:
  SAY #46661 /* ~Yes, yes. Whatever. The throne is what is important here.~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #46662 /* ~So, surface creature. Assuming that you are capable of intelligent thought, do you agree to this plan? Or shall we be forced to engage in simple slaughter?~ */
  IF ~!IsValidForPartyDialog("Korgan")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Valygar")~ THEN REPLY #46664 /* ~The king has offered me a reward for your heart... is your deal better than his?~ */ GOTO 14
  IF ~!IsValidForPartyDialog("Korgan")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Valygar")~ THEN REPLY #46666 /* ~Can't you and the king come to a peaceful resolution?~ */ GOTO 18
  IF ~!IsValidForPartyDialog("Korgan")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Valygar")~ THEN REPLY #46668 /* ~Will I be free to go once this is over?~ */ GOTO 20
  IF ~!IsValidForPartyDialog("Korgan")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Valygar")~ THEN REPLY #46669 /* ~I agree to your plan. I shall return to the king with your fake heart.~ */ GOTO 22
  IF ~!IsValidForPartyDialog("Korgan")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Valygar")~ THEN REPLY #46670 /* ~I think I would rather kill you now.~ */ EXTERN ~SAHPR4~ 11
  IF ~IsValidForPartyDialog("Korgan")~ THEN EXTERN ~KORGANJ~ 132
  IF ~!IsValidForPartyDialog("Korgan")
IsValidForPartyDialog("Jaheira")~ THEN EXTERN ~JAHEIRAJ~ 466
  IF ~!IsValidForPartyDialog("Korgan")
!IsValidForPartyDialog("Jaheira")
IsValidForPartyDialog("Valygar")~ THEN EXTERN ~VALYGARJ~ 83
END

IF ~~ THEN BEGIN 14 // from: 13.0 19.0 21.0
  SAY #46671 /* ~Bah! You get to live, you hideous, finless thing... is that not enough for you?!~ */
  IF ~~ THEN EXTERN ~SAHPR4~ 9
END

IF ~~ THEN BEGIN 15 // from:
  SAY #46674 /* ~Sekolah grants power to those who take it... not those who rely on the assistance of weaker beings! How can you believe that Sekolah has sent them?~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #46677 /* ~*sigh* But an attack is impossible without them. Very well... I suppose some reward is called for. But I have nothing to give until the throne is taken.~ */
  IF ~~ THEN REPLY #46678 /* ~How do I know you'll keep your word, then, after it is done?~ */ GOTO 17
  IF ~~ THEN REPLY #46680 /* ~Can't you and the king come to a peaceful resolution?~ */ GOTO 18
  IF ~~ THEN REPLY #46681 /* ~Will I be free to go once this is over?~ */ GOTO 20
  IF ~~ THEN REPLY #46682 /* ~I agree to your plan, then. I shall take your fake heart to the king.~ */ GOTO 22
  IF ~~ THEN REPLY #46683 /* ~I refuse, then. Time to give up your real heart, rebel.~ */ EXTERN ~SAHPR4~ 11
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #46686 /* ~I haven't given you my word, creature. You shall be rewarded as I see fit, no better. Do not seek to be presumptuous.~ */
  IF ~~ THEN REPLY #46689 /* ~Can't you and the king come to a peaceful resolution?~ */ GOTO 18
  IF ~~ THEN REPLY #46691 /* ~Will I be free to go once this is over?~ */ GOTO 20
  IF ~~ THEN REPLY #46692 /* ~I agree to your plan, then. I shall take your fake heart to the king.~ */ GOTO 22
  IF ~~ THEN REPLY #46693 /* ~Not good enough. Time to die, sahuagin!~ */ EXTERN ~SAHPR4~ 11
END

IF ~~ THEN BEGIN 18 // from: 13.1 16.1 17.0 21.1
  SAY #46694 /* ~You have met Ixilthetocal. What do you think, haired one? If, of course, you are capable of coherent thought.~ */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #46696 /* ~No. There can be no peaceful resolution. The king is mad... he does not see reason, and that will be his undoing.~ */
  IF ~~ THEN REPLY #46699 /* ~The king has offered me a reward for your heart... is your deal better than his?~ */ GOTO 14
  IF ~~ THEN REPLY #46701 /* ~Will I be free to go once this is over?~ */ GOTO 20
  IF ~~ THEN REPLY #46702 /* ~I agree to your plan, then. I shall return to the king with your fake heart.~ */ GOTO 22
  IF ~~ THEN REPLY #46732 /* ~I do not trust you, sahuagin. I will not take part in your plan.~ */ EXTERN ~SAHPR4~ 11
END

IF ~~ THEN BEGIN 20 // from: 13.2 16.2 17.1 19.1
  SAY #46705 /* ~Of course. Your kind does not belong here with us, and we are not like the vicious drow that we would turn even on those who would offer to help us.~ */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #46723 /* ~After Ixilthetocal is dead and you have been given your reward, you may leave the City-of-Caverns and go off into the Underdark... if that is your wish.~ */
  IF ~~ THEN REPLY #46724 /* ~The king has offered me a reward for your heart... is your deal better than his?~ */ GOTO 14
  IF ~~ THEN REPLY #46725 /* ~Can't you and the king come to a peaceful resolution?~ */ GOTO 18
  IF ~~ THEN REPLY #46726 /* ~I agree to your plan, then. I shall return to the king with your fake heart.~ */ GOTO 22
  IF ~~ THEN REPLY #46727 /* ~I don't trust you. I refuse to take part in your plan.~ */ EXTERN ~SAHPR4~ 11
END

IF ~~ THEN BEGIN 22 // from: 13.3 16.3 17.2 19.2 21.2
  SAY #46728 /* ~Maybe you are intelligent enough... for a surface species. Take this heart and bring it to Ixilthetocal. I shall set up my forces and prepare for the attack.~ */
  IF ~~ THEN DO ~GiveItemCreate("misc8r",Player1,0,0,0)
DestroyItem("SPER08")
~ EXTERN ~SAHPR4~ 10
END

IF ~~ THEN BEGIN 23 // from:
  SAY #46731 /* ~It is too late, Sallinithyl. You and your mother are fools to have placed your trust is these thin, scaleless creatures. Run if you must, but they die now!~ */
  IF ~~ THEN DO ~ActionOverride("sahpr4",EscapeArea())
SetGlobal("RebelsHostile","AR2300",1)
~ UNSOLVED_JOURNAL #6587 /* ~The prophecy of Sekolah

The talk with Prince Villynaty has ended in a fight. Once I defeat him, I suppose all that will remain will be to return to King Ixilthetocal with his heart.~ */ EXIT
END

IF ~!Global("senityilijob","GLOBAL",2)
Global("villynatyjob","GLOBAL",1)
!Dead("sahkng01")~ THEN BEGIN 24 // from:
  SAY #46733 /* ~You have the heart I have given you, creature. Go to Ixilthetocal and tell him the heart is mine... unless you have decided to renege and cross blades with me now.~ [SAHPR209] */
  IF ~~ THEN EXIT
END

IF ~Global("senityilijob","GLOBAL",2)~ THEN BEGIN 25 // from:
  SAY #46734 /* ~You shall always be welcome in the City-of-Caverns, surface creatures. I hope your journey in the Underdark goes well for you.~ [SAHPR210] */
  IF ~~ THEN EXIT
END

IF ~OR(4)
Dead("sahpr1")
Global("Hostilecity","GLOBAL",1)
!PartyHasItem("MISC8Q")
Dead("sahkng01")
NumTimesTalkedTo(0)~ THEN BEGIN 26 // from:
  SAY #46736 /* ~This is the creature the mad king has sent to destroy us. Kill it! Kill it now! The exiles must live.~ [SAHPR211] */
  IF ~~ THEN DO ~SetGlobal("RebelsHostile","AR2300",1)
~ EXIT
END
