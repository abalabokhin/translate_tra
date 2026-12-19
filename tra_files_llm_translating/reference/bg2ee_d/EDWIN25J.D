// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : EDWIN25J.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~EDWIN25J~

IF ~~ THEN BEGIN 0 // from:
  SAY #67879 /* ~What? Why are you looking at me? Take the power already. Isn't that what you came here for? (I didn't follow this insufferable monkey around to see all its divinity lost! What would I get out of that?!)~ [EDWI2513] */
  IF ~True()~ THEN EXTERN ~FINSOL01~ 28
  IF ~IsValidForPartyDialogue("Valygar")
Global("ValygarRomanceActive","GLOBAL",2)~ THEN EXTERN ~VALYG25J~ 3
  IF ~IsValidForPartyDialog("Anomen")
Global("AnomenRomanceActive","GLOBAL",2)~ THEN EXTERN ~ANOME25J~ 11
  IF ~IsValidForPartyDialog("Viconia")
Global("ViconiaRomanceActive","GLOBAL",2)~ THEN EXTERN ~VICON25J~ 8
  IF ~IsValidForPartyDialog("Aerie")
Global("AerieRomanceActive","GLOBAL",2)~ THEN EXTERN ~AERIE25J~ 9
  IF ~IsValidForPartyDialog("Jaheira")
Global("JaheiraRomanceActive","GLOBAL",2)~ THEN EXTERN ~JAHEI25J~ 9
  IF ~IsValidForPartyDialogue("Valygar")
!Global("ValygarRomanceActive","GLOBAL",2)~ THEN EXTERN ~VALYG25J~ 2
  IF ~IsValidForPartyDialog("Anomen")
!Global("AnomenRomanceActive","GLOBAL",2)~ THEN EXTERN ~ANOME25J~ 10
  IF ~IsValidForPartyDialog("Viconia")
!Global("ViconiaRomanceActive","GLOBAL",2)~ THEN EXTERN ~VICON25J~ 6
  IF ~IsValidForPartyDialog("Aerie")
!Global("AerieRomanceActive","GLOBAL",2)~ THEN EXTERN ~AERIE25J~ 7
  IF ~IsValidForPartyDialog("Jaheira")
!Global("JaheiraRomanceActive","GLOBAL",2)~ THEN EXTERN ~JAHEI25J~ 7
  IF ~IsValidForPartyDialog("Imoen2")~ THEN EXTERN ~IMOEN25J~ 15
  IF ~IsValidForPartyDialog("Sarevok")
!Alignment("Sarevok",MASK_EVIL)~ THEN EXTERN ~SAREV25J~ 2
  IF ~IsValidForPartyDialog("Sarevok")
Alignment("Sarevok",MASK_EVIL)~ THEN EXTERN ~SAREV25J~ 3
  IF ~IsValidForPartyDialog("Minsc")~ THEN EXTERN ~MINSC25J~ 0
  IF ~IsValidForPartyDialog("Nalia")~ THEN EXTERN ~NALIA25J~ 1
  IF ~IsValidForPartyDialog("HaerDalis")~ THEN EXTERN ~HAERD25J~ 1
  IF ~IsValidForPartyDialog("Jan")~ THEN EXTERN ~JAN25J~ 3
  IF ~IsValidForPartyDialog("Cernd")~ THEN EXTERN ~CERND25J~ 0
  IF ~IsValidForPartyDialog("Mazzy")~ THEN EXTERN ~MAZZY25J~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #70387 /* ~<CHARNAME>, no doubt there are numerous items of powerful magic within this cache, lifted from the simian brutes that have overrun the town. (Though I will not be so foolish as to take my hand from my own valuables while we are here!)~ */
  IF ~~ THEN EXTERN ~AMCARRAS~ 13
END

IF ~~ THEN BEGIN 2 // from:
  SAY #70415 /* ~Give an ape a few spells, and he thinks himself worthy to experiment with every legendary artifact he stumbles over! (Had I been the one to find the marvelous machine, rest assured the results would have been far different.)~ */
  IF ~~ THEN EXTERN ~GORAPR~ 11
  IF ~IsValidForPartyDialog("Valygar")~ THEN EXTERN ~VALYG25J~ 13
END

IF ~~ THEN BEGIN 3 // from:
  SAY #70444 /* ~Oh, it is *you* again. Well, I suppose it holds true that a good villain never knows how to die properly the first couple of times, yes?~ */
  IF ~True()~ THEN EXTERN ~SAREV25A~ 68
  IF ~IsValidForPartyDialog("Minsc")~ THEN EXTERN ~MINSC25J~ 4
END

IF ~~ THEN BEGIN 4 // from:
  SAY #70492 /* ~Okay, okay, so the monkey has his collar. Can we go now?!~ */
  IF ~True()~ THEN EXIT
  IF ~IsValidForPartyDialog("Mazzy")~ THEN EXTERN ~MAZZY25J~ 4
END

IF ~~ THEN BEGIN 5 // from:
  SAY #70515 /* ~*Now* she has a bad feeling. I see the Bhaal blood within her has suddenly gifted the brat with the miraculous powers of precognition. Let us be careful, friends, now that we have her warning!~ */
  IF ~~ THEN EXTERN ~IMOEN25J~ 28
END

IF ~~ THEN BEGIN 6 // from:
  SAY #70537 /* ~Oh, why yes, THANK YOU for your gracious forgiveness for our GRIEVOUS error. (Let's see... one good fireball... no, make that two... plus a horrid wilting spell, yes, yes...)~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #70557 /* ~The old hag smells like dirty laundry! Bah! Why must we always trudge through filth to reach the diamond?! Anyhow... through all that stench, she's got power. Nothing I would touch, but power nevertheless.~ */
  IF ~~ THEN EXTERN ~HGNYA01~ 7
END

IF ~~ THEN BEGIN 8 // from:
  SAY #71400 /* ~Complain, complain, complain. It's so hard to find good help these days.~ */
  IF ~~ THEN EXTERN ~SARWAI01~ 1
END

IF ~~ THEN BEGIN 9 // from:
  SAY #71452 /* ~At last, this simian <PRO_MANWOMAN> who claims to lead us is showing the type of ruthlessness I can respect! (Though <CHARNAME>'s callous disregard for others could prove my own undoing if I am not careful...) ~ */
  IF ~~ THEN EXIT
  IF ~IsValidForPartyDialog("Korgan")~ THEN EXTERN ~KORGA25J~ 12
  IF ~IsValidForPartyDialog("Viconia")~ THEN EXTERN ~VICON25J~ 32
END

IF ~~ THEN BEGIN 10 // from:
  SAY #71625 /* ~What? That is it? No mention of how I could squash the pathetic Elminster with a wave of my little finger? Bah! Writers! (Although striking fear with my name is good, yes, yes, very good...)~ */
  IF ~~ THEN EXTERN ~SARVOLO~ 9
END

IF ~~ THEN BEGIN 11 // from:
  SAY #72447 /* ~Oh, sure... everybody blames the mage. (It must be envy that makes these inferiors resent us so.)~ */
  IF ~~ THEN EXTERN ~SARKIS01~ 26
END

IF ~~ THEN BEGIN 12 // from:
  SAY #72448 /* ~Out of professional courtesy, I must insist we slay the countess rather than my fellow mage. (Although killing the wizard could lead to the acquisition of several powerful magic items...)~ */
  IF ~~ THEN EXTERN ~SARKIS01~ 34
  IF ~IsValidForPartyDialog("Keldorn")~ THEN EXTERN ~KELDO25J~ 15
  IF ~IsValidForPartyDialog("Mazzy")~ THEN EXTERN ~MAZZY25J~ 10
  IF ~IsValidForPartyDialog("Jaheira")
~ THEN EXTERN ~JAHEI25J~ 42
  IF ~IsValidForPartyDialog("Anomen")
!Alignment("Anomen",MASK_GOOD)~ THEN EXTERN ~ANOME25J~ 36
  IF ~IsValidForPartyDialog("Valygar")~ THEN EXTERN ~VALYG25J~ 22
END

IF ~~ THEN BEGIN 13 // from:
  SAY #72572 /* ~We are not running a courier service, <CHARNAME>. Let us restore these petrified lackeys to do this fetch-and-retrieve errand for us.~ */
  IF ~~ THEN EXTERN ~BAZEYE01~ 27
  IF ~IsValidForPartyDialog("Nalia")~ THEN EXTERN ~NALIA25J~ 13
END

IF ~  Global("OHD_homeagain","OH5400",1)
~ THEN BEGIN 14 // from:
  SAY #92232 /* ~You chimps should count yourself lucky Edwin Odesseiron was there to help you through Lunia.~ */
  IF ~~ THEN DO ~SetGlobal("OHD_homeagain","OH5400",2)
~ EXIT
  IF ~  IfValidForPartyDialogue("jan")
~ THEN EXTERN ~JAN25J~ 22
  IF ~  IfValidForPartyDialogue("valygar")
~ THEN EXTERN ~VALYG25J~ 27
  IF ~  IfValidForPartyDialogue("nalia")
~ THEN EXTERN ~NALIA25J~ 14
  IF ~  IfValidForPartyDialogue("mazzy")
~ THEN EXTERN ~MAZZY25J~ 13
  IF ~  IfValidForPartyDialogue("korgan")
~ THEN EXTERN ~KORGA25J~ 26
  IF ~  IfValidForPartyDialogue("minsc")
~ THEN EXTERN ~MINSC25J~ 18
  IF ~  IfValidForPartyDialogue("jaheira")
~ THEN EXTERN ~JAHEI25J~ 49
END

IF ~~ THEN BEGIN 15 // from:
  SAY #92186 /* ~You want to fight those things? You're going to get us killed, you gibbering baboon!~ */
  IF ~~ THEN EXTERN ~OHDDIXTH~ 0
  IF ~  IfValidForPartyDialogue("neera")
~ THEN EXTERN ~NEERA25J~ 9
  IF ~  IfValidForPartyDialogue("viconia")
~ THEN EXTERN ~VICON25J~ 49
END

IF ~~ THEN BEGIN 16 // from:
  SAY #92112 /* ~You want to fight those things? You're going to get us killed, you gibbering baboon!~ */
  IF ~~ THEN EXTERN ~OHDDIXTH~ 6
  IF ~  IfValidForPartyDialogue("neera")
~ THEN EXTERN ~NEERA25J~ 10
  IF ~  IfValidForPartyDialogue("viconia")
~ THEN EXTERN ~VICON25J~ 50
  IF ~  IfValidForPartyDialogue("minsc")
~ THEN EXTERN ~MINSC25J~ 19
  IF ~  IfValidForPartyDialogue("haerdalis")
~ THEN EXTERN ~HAERD25J~ 19
END

IF ~~ THEN BEGIN 17 // from:
  SAY #86173 /* ~A powerful undead can control others. It would seem this Korkorran is part of the infamous overmind of liches that Larloch controls.~ */
  IF ~~ THEN EXTERN ~OHHKORK~ 49
END

IF ~  Global("OHN_EDWIN_LEAVE","LOCALS",1)
~ THEN BEGIN 18 // from:
  SAY #88466 /* ~This is an insult. If you accept this miserable excuse for a practitioner of the arcane arts into your party, you will endure an incalculable loss—my departure.~ */
  IF ~~ THEN REPLY #88467 /* ~Truly, Edwin? After all we've been through together?~ */ DO ~SetGlobal("OHN_EDWIN_LEAVE","LOCALS",0)
~ GOTO 19
  IF ~~ THEN REPLY #88468 /* ~Very well. I've traveled with you long enough.~ */ DO ~SetGlobal("OHN_EDWIN_LEAVE","LOCALS",0)
~ GOTO 20
  IF ~~ THEN REPLY #88469 /* ~Then you give me no choice. Neera, I need Edwin more than I need you.~ */ DO ~SetGlobal("OHN_EDWIN_LEAVE","LOCALS",0)
~ EXTERN ~NEERA25J~ 170
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #88470 /* ~Truly, <CHARNAME>. Your pitiful attempt to manipulate my emotions is foolish, ineffectual, and near insulting. Nostalgia has no sway over one who can bend even time to his will.~ */
  IF ~~ THEN REPLY #88471 /* ~Then I suppose this is farewell, Edwin.~ */ GOTO 20
  IF ~~ THEN REPLY #88472 /* ~So be it. Edwin has given me an ultimatum, Neera. I have decided that he will remain.~ */ EXTERN ~NEERA25J~ 170
END

IF ~~ THEN BEGIN 20 // from: 18.1 19.0
  SAY #88473 /* ~Bah! When this woman's wild magic turns your little group into a colony of ants, be grateful if I am not nearby to stomp on you.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
LeaveParty()
SetLeavePartyDialogueFile()
ChangeAIScript("",DEFAULT)
EscapeAreaMove("AR4500",2552,1445,SW)
~ EXIT
  IF ~  AreaCheck("AR4500")
~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
LeaveParty()
SetLeavePartyDialogueFile()
ChangeAIScript("",DEFAULT)
MoveToPointNoInterrupt([2552.1445])
Face(SW)
~ EXIT
END
