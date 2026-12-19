// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHBLEA.DLG
// source   : data/BlackPits.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHBLEA~

IF ~  Global("OHB_FOOD_FIGHT","MYAREA",0)
Global("ohb_finale","global",0)
~ THEN BEGIN 0 // from:
  SAY #91865 /* ~Quiet! Jinga has ears everywhere.~ [OH91865] */
  IF ~~ THEN EXIT
END

IF ~  Global("OHB_TALKED_LEA","LOCALS",0)
Global("ohb_finale","global",0)
~ THEN BEGIN 1 // from:
  SAY #91715 /* ~One step closer and I'll pluck your beady eyes from your evil skull!~ [OH91715] */
  IF ~~ THEN REPLY #91716 /* ~I'm not evil. I'm good!~ */ DO ~SetGlobal("OHB_TALKED_LEA","LOCALS",1)
~ GOTO 4
  IF ~~ THEN REPLY #91717 /* ~I think you have me confused with someone else.~ */ DO ~SetGlobal("OHB_TALKED_LEA","LOCALS",1)
~ GOTO 4
  IF ~~ THEN REPLY #91718 /* ~Threaten me again and you'll have more to worry about than my beady eyes.~ */ DO ~SetGlobal("OHB_TALKED_LEA","LOCALS",1)
~ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 4.1 6.1 7.4 9.1 12.1 13.1 14.1 15.1 15.2
  SAY #91719 /* ~On your way out, tell that table if it doesn't stop laughing at me, I'll have its legs off.~ [OH91719] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 4.2 6.2 9.2 12.2 13.2 14.2 15.3
  SAY #91720 /* ~Very well, Jinga. You win this round, but next time you won't be so lucky!~ [OH91720] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.0 1.1 1.2
  SAY #91721 /* ~I'm talking to the gnomish weremole behind you.~ [OH91721] */
  IF ~~ THEN REPLY #91722 /* ~I don't see any gnomish weremoles.~ */ GOTO 5
  IF ~~ THEN REPLY #91723 /* ~No one's standing behind me. I... think I'll be leaving now.~ */ GOTO 2
  IF ~~ THEN REPLY #91724 /* ~That's it. I've had enough crazy for one day.~ */ GOTO 3
END

IF ~~ THEN BEGIN 5 // from: 4.0 8.0
  SAY #91725 /* ~Her name is Jinga! She's stalked me since I got here. She's a crafty one! Sometimes she looks like a chair, and sometimes she looks like a chamber pot, and sometimes even a piece of cheese cleverly hidden between two pieces of bread.~ [OH91725] */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #91726 /* ~She'll never take me alive! ~ [OH91726] */
  IF ~~ THEN REPLY #91727 /* ~You're scaring me. Let's talk about something else.~ */ GOTO 7
  IF ~~ THEN REPLY #91728 /* ~I'm going to slowly back away and leave the room now.~ */ GOTO 2
  IF ~~ THEN REPLY #91729 /* ~That's where you are wrong. Jinga has spies everywhere. They're always watching.~ */ GOTO 3
END

IF ~  Global("OHB_TALKED_LEA","LOCALS",1)
Global("ohb_finale","global",0)
~ THEN BEGIN 7 // from: 6.0 12.0 14.0
  SAY #91865 /* ~Quiet! Jinga has ears everywhere.~ [OH91865] */
  IF ~  !Global("OHB_JINGA_EXPLAINED","GLOBAL",1)
~ THEN REPLY #91866 /* ~Who?~ */ GOTO 8
  IF ~~ THEN REPLY #91868 /* ~How did you end up here?~ */ GOTO 9
  IF ~~ THEN REPLY #91869 /* ~What is it you're looking at?~ */ GOTO 13
  IF ~  !Global("OHB_HIRE","GLOBAL",1)
~ THEN REPLY #91870 /* ~Can you help me in the next battle?~ */ GOTO 15
  IF ~~ THEN REPLY #91871 /* ~I think I need to go.~ */ GOTO 2
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #91872 /* ~A gnomish weremole walks among us.~ [OH91872] */
  IF ~~ THEN DO ~SetGlobal("OHB_JINGA_EXPLAINED","GLOBAL",1)
~ GOTO 5
END

IF ~~ THEN BEGIN 9 // from: 7.1
  SAY #91873 /* ~Muffins!~ [OH91873] */
  IF ~~ THEN REPLY #91874 /* ~Muffins? What does that mean? Explain yourself.~ */ GOTO 10
  IF ~~ THEN REPLY #91875 /* ~This is making my head hurt. I need to leave.~ */ GOTO 2
  IF ~~ THEN REPLY #91876 /* ~Jinga told me you would say that. You have played right into her hands.~ */ GOTO 3
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #91877 /* ~There are some muffins on that table... Uh, never mind. My capture, yes! I remember. I was being chased by a clan of vampiric kobolds.~ [OH91877] */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #91878 /* ~The fiends took on many shapes: a passing wagon, uh, a basket of turnips, a hedgerow cleverly trimmed to depict the fall of the Netherese Empire. Ha! They were clever. But I saw through their disguises.~ [OH91878] */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #91879 /* ~The bloodsucking kobolds took the form of a flying woman, a giant metal ape, a burning lizard, and their henchmen. They bound me, brought me here, left me at the mercy of the infernal weremole. I know you're there, Jinga! YOU CAN'T FOOL ME.~ [OH91879] */
  IF ~~ THEN REPLY #91880 /* ~That was a nice story and not crazy at all. I would like to ask you some more questions.~ */ GOTO 7
  IF ~~ THEN REPLY #91881 /* ~I need some alone time after that... discussion. Bye.~ */ GOTO 2
  IF ~~ THEN REPLY #91882 /* ~Jinga's plans are intricate beyond understanding. You are hers to toy with.~ */ GOTO 3
END

IF ~~ THEN BEGIN 13 // from: 7.2
  SAY #91883 /* ~The monsters. They're pretty! They remind me of my pet rat, Snuffy.~ [OH91883] */
  IF ~~ THEN REPLY #91884 /* ~Oh, you had a pet rat. How nice. Tell me about it.~ */ GOTO 14
  IF ~~ THEN REPLY #91885 /* ~No. No. Just no. I'm not doing this. I'm leaving.~ */ GOTO 2
  IF ~~ THEN REPLY #91886 /* ~Snuffy works for Jinga now.~ */ GOTO 3
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #91887 /* ~Nothing she said made sense, so I let her go. Nobody wants to listen to a lunatic.~ [OH91887] */
  IF ~~ THEN REPLY #91888 /* ~Oh, that's too bad. Let's talk about something else.~ */ GOTO 7
  IF ~~ THEN REPLY #91889 /* ~That pretty much says it all, doesn't it? Good <DAYNIGHTALL>.~ */ GOTO 2
  IF ~~ THEN REPLY #91890 /* ~That's exactly what Jinga wants you to think.~ */ GOTO 3
END

IF ~~ THEN BEGIN 15 // from: 7.3
  SAY #91891 /* ~Anything to shut the furniture up. I'm tired of all their stories. Oh yes, chair, I'm talking about you. Anyway, that'll be 1,500 gold pieces.~ [OH91891] */
  IF ~  PartyGoldGT(1499)
~ THEN REPLY #91892 /* ~Uh. Okay...~ */ DO ~TakePartyGold(1500)
SetGlobal("OHB_HIRE","GLOBAL",1)
SetGlobal("OHB_LEA_HIRED","GLOBAL",1)
~ EXIT
  IF ~  !PartyGoldGT(1499)
~ THEN REPLY #91893 /* ~I seem to be short of gold. I must be leaving.~ */ GOTO 2
  IF ~~ THEN REPLY #91894 /* ~On second thought, I've changed my mind. I must be going.~ */ GOTO 2
  IF ~~ THEN REPLY #91895 /* ~Wait, never mind. I'll ask Jinga to help me instead.~ */ GOTO 3
END

IF ~  Global("ohb_finale_arena","oh8200",4)
~ THEN BEGIN 16 // from:
  SAY #94318 /* ~The time for revenge has come! Take these, and stay out of my way. I've a gnomish weremole to slay. FLEE, JINGA, FOR I COME FOR YOU!~ */
  IF ~~ THEN DO ~ClearAllActions()
SetGlobal("ohb_finale_arena","oh8200",5)
GiveItemCreate("potn41",Player1,1,0,0)
GiveItemCreate("potn17",Player1,1,0,0)
EscapeAreaMove("oh8100",4170,3065,W)
~ EXIT
END

IF ~~ THEN BEGIN 17 // from:
  SAY #100626 /* ~Death! Pretty, pretty death you have given, and yet… I do not see Jinga's corpse! Still more death is needed!~ */
  IF ~~ THEN EXTERN ~OHBBRODL~ 89
END
