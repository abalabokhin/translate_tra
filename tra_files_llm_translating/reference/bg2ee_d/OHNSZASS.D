// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNSZASS.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNSZASS~

IF ~  Global("OHN_Szass_Plot","GLOBAL",0)
Global("OH_Arena_Hostile","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #93626 /* ~Good. There you are.~ [OH93626] */
  IF ~~ THEN DO ~SetGlobal("OHN_Szass_Plot","GLOBAL",1)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #93627 /* ~Greetings. I am Szass Tam. No need to introduce yourselves; though I am the zulkir of necromancy, not divination, I know a thing or two. And now that I've seen Vicross's wild magic, I know a thing or two more.~ [OH93627] */
  IF ~~ THEN REPLY #93628 /* ~A pleasure to meet you. Where is the announcer?~ */ GOTO 2
  IF ~  OR(3)
CheckStatGT(Player1,16,WIS)
CheckStatGT(Player1,16,INT)
CheckStatGT(Player1,29,LORE)
~ THEN REPLY #93629 /* ~Szass Tam?! THE Szass Tam?~ */ GOTO 3
  IF ~~ THEN REPLY #93630 /* ~I don't care who you are! What in the blazes is going on? ~ */ GOTO 5
  IF ~  OR(3)
CheckStatGT(Player1,16,WIS)
CheckStatGT(Player1,16,INT)
CheckStatGT(Player1,29,LORE)
~ THEN REPLY #93631 /* ~Szass Tam. One of the most vile beings in Thay! Die, fiend!~ */ GOTO 12
END

IF ~~ THEN BEGIN 2 // from: 1.0 3.0
  SAY #93632 /* ~We are off to a good start. Politeness goes a long way with me. As for Dennaton—his part in this is over. I told him to direct you here.~ [OH93632] */
  IF ~~ THEN GOTO 9
  IF ~  IfValidForPartyDialogue("Neera")
~ THEN EXTERN ~NEERA25J~ 38
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #93633 /* ~Indeed.~ [OH93633] */
  IF ~~ THEN REPLY #93634 /* ~Well then, Szass Tam, it is a pleasure to meet you. But I was supposed to meet the announcer, I believe?~ */ GOTO 2
  IF ~~ THEN REPLY #93635 /* ~You are one of the most vile beings in all Faerûn!~ */ GOTO 5
  IF ~~ THEN REPLY #93636 /* ~It—it is truly an honor.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.2
  SAY #93637 /* ~It is good of you to say so. You will find that politeness goes a long way with me.~ [OH93637] */
  IF ~~ THEN GOTO 9
  IF ~  IfValidForPartyDialogue("Neera")
~ THEN EXTERN ~NEERA25J~ 38
END

IF ~~ THEN BEGIN 5 // from: 1.2 3.1
  SAY #93638 /* ~You live because I desire it. It is in your best interest that this desire lasts as long as possible. Politeness goes far with me.~ [OH93638] */
  IF ~~ THEN GOTO 9
  IF ~  IfValidForPartyDialogue("Neera")
~ THEN EXTERN ~NEERA25J~ 38
END

IF ~~ THEN BEGIN 6 // from:
  SAY #93640 /* ~It is of Vicross that I would like to speak. It appears you and I have something in common, half-elf.~ [OH93640] */
  IF ~~ THEN EXTERN ~NEERA25J~ 39
END

IF ~~ THEN BEGIN 7 // from:
  SAY #93642 /* ~Quite right. I discovered long ago that hatred is an unstable foundation for most human attachments. Luckily, I stopped being human soon after.~ [OH93642] */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #93643 /* ~Hatred is, however, reason enough for alliances of convenience. You and I both want Vicross dead, Neera. And you, <CHARNAME>, are my chosen instrument of her destruction.~ [OH93643] */
  IF ~~ THEN REPLY #93644 /* ~What has Vicross done to you? Why do you want her dead?~ */ GOTO 10
  IF ~~ THEN REPLY #93645 /* ~Why not kill her yourself? You seem more than capable.~ */ GOTO 18
  IF ~~ THEN REPLY #93646 /* ~And if I choose not to do as you wish?~ */ GOTO 15
END

IF ~~ THEN BEGIN 9 // from: 2.0 4.0 5.0
  SAY #93707 /* ~What I want is Vicross dead. And you, <CHARNAME>, are my chosen instrument of her destruction.~ [OH93707] */
  IF ~~ THEN REPLY #93644 /* ~What has Vicross done to you? Why do you want her dead?~ */ GOTO 10
  IF ~~ THEN REPLY #93645 /* ~Why not kill her yourself? You seem more than capable.~ */ GOTO 18
  IF ~~ THEN REPLY #93646 /* ~And if I choose not to do as you wish?~ */ GOTO 15
END

IF ~~ THEN BEGIN 10 // from: 8.0 9.0 13.0
  SAY #93647 /* ~Her teleporting into the arena startled everyone, myself included. Her being there did not surprise me so much as the manner of her arrival. She has been clever, but I know wild magic when I see it.~ [OH93647] */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #93648 /* ~Wild mages have no place in Thay. One holding high office is a travesty.~ [OH93648] */
  IF ~~ THEN GOTO 13
  IF ~  IfValidForPartyDialogue("Neera")
~ THEN EXTERN ~NEERA25J~ 40
END

IF ~~ THEN BEGIN 12 // from: 1.3
  SAY #93651 /* ~Calm yourself.~ [OH93651] */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 11.0 12.0 14.0
  SAY #93652 /* ~You will do as I bid. You have no choice.~ [OH93652] */
  IF ~~ THEN REPLY #93653 /* ~Why do you want Vicross dead, again?~ */ GOTO 10
  IF ~~ THEN REPLY #93654 /* ~Why can't you do this yourself?~ */ GOTO 18
  IF ~~ THEN REPLY #93655 /* ~No choice? What do you mean?~ */ GOTO 15
  IF ~~ THEN REPLY #93656 /* ~I am willing.~ */ GOTO 20
  IF ~~ THEN REPLY #93657 /* ~You vile monster! I will do this, but be glad that I already sought Vicross's death.~ */ GOTO 20
END

IF ~~ THEN BEGIN 14 // from:
  SAY #93658 /* ~A wild mage holding office in Thay is a travesty. Red Wizards do not practice wild magic.~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 15 // from: 8.2 9.2 13.2
  SAY #93659 /* ~You, the perfect tools, have fallen right into my lap. I am not so foolish as to cast such a gift aside. Or, to be more accurate, to kidnap, torture, and publically execute you.~ [OH93659] */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0 19.0
  SAY #93660 /* ~But I am a civilized man, so I give you the freedom to choose. You may do this thing, or be tortured and executed.~ [OH93660] */
  IF ~~ THEN REPLY #98557 /* ~You're too kind. Given the options, I'll do as you wish.~ */ GOTO 20
  IF ~~ THEN REPLY #98558 /* ~Freedom or death!~ */ GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.1
  SAY #98559 /* ~As you wish. Kill them.~ */
  IF ~~ THEN DO ~Enemy()
SetGlobal("OHN_TALK","LOCALS",2)
SetGlobal("OH_Arena_Hostile","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 18 // from: 8.1 9.1 13.1
  SAY #93661 /* ~I cannot act openly against her. She was appointed by a rival of mine, Aznar Thrul, the zulkir of evocation. Vicross cannot hide her wild magic now, but if she remains alive, Thrul still has a chance to distance himself from her. I would see her destroyed, and I would see him shamed.~ [OH93661] */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #93662 /* ~If she dies soon—and she will—Aznar Thrul cannot disown her so easily. It will appear he harbored a wild mage. His reputation will suffer, and I will attempt to frame the event so it appears that he had her murdered so their relationship could not be scrutinized.~ [OH93662] */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 20 // from: 13.3 13.4 16.0
  SAY #93663 /* ~Excellent! Return to me soon and I will teleport you into Vicross's estate. Find her, kill her, and ring the Bell of Summoning in her chambers to signal your success. I will appear and teleport you back to Tethyr.~ [OH93663] */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #93664 /* ~In the meantime, take advantage of the merchants here. Make sure to rest, too. You will be unable to do so once inside the estate.~ [OH93664] */
  IF ~~ THEN DO ~AddJournalEntry(96072,QUEST)
~ EXIT
END

IF ~  Global("OHN_Szass_Plot","GLOBAL",1)
Global("OH_Arena_Hostile","GLOBAL",0)
~ THEN BEGIN 22 // from:
  SAY #93433 /* ~I hope you are ready. You will need to fight your way to Vicross and will not be able to rest once inside her estate.~ [OH93433] */
  IF ~~ THEN REPLY #93434 /* ~I am ready.~ */ GOTO 23
  IF ~~ THEN REPLY #93435 /* ~No, not yet. We'll return in a bit.~ */ EXIT
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #93436 /* ~Excellent. Remember, ring the Bell of Summoning once you are done. That is the only way I will learn of your success.~ [OH93436] */
  IF ~~ THEN DO ~SetGlobal("OHN_Szass_Plot","GLOBAL",2)
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHNCUT31")
~ EXIT
END

IF ~  Global("OHN_Szass_Plot","GLOBAL",2)
Dead("OHNVICRO")
Global("OH_Arena_Hostile","GLOBAL",0)
~ THEN BEGIN 24 // from:
  SAY #93437 /* ~Splendid. You have done it, <CHARNAME>. For that, I thank you.~ [OH93437] */
  IF ~~ THEN REPLY #93438 /* ~You're welcome, though it was our duty to begin with.~ */ DO ~SetGlobal("OHN_Szass_Plot","GLOBAL",3)
~ GOTO 25
  IF ~~ THEN REPLY #93439 /* ~We did what we came to do. Please send us back now.~ */ DO ~SetGlobal("OHN_Szass_Plot","GLOBAL",3)
~ GOTO 26
  IF ~~ THEN REPLY #93440 /* ~It was my great pleasure.~ */ DO ~SetGlobal("OHN_Szass_Plot","GLOBAL",3)
~ GOTO 27
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #93441 /* ~Your will is iron, <CHARNAME>; I cannot deny it.~ [OH93441] */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 26 // from: 24.1
  SAY #93442 /* ~Ah, yes. My end of the bargain.~ [OH93442] */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 27 // from: 24.2
  SAY #93443 /* ~Polite to the point of servility! A desirable quality in some, if not an admirable one.~ [OH93443] */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 25.0 26.0 27.0
  SAY #93444 /* ~But I'm afraid that, though you have done as I bid, I must now end your life.~ [OH93444] */
  IF ~~ THEN REPLY #93445 /* ~What?! You betray me?~ */ GOTO 29
  IF ~~ THEN REPLY #93446 /* ~I knew this was coming.~ */ GOTO 29
  IF ~~ THEN REPLY #93447 /* ~Get on with it, then.~ */ GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 28.0 28.1 28.2
  SAY #93448 /* ~I needed you to take care of Vicross discreetly, so that no one might know my role in her demise. As long as you live, there is evidence against me. I must tie up all loose ends. ~ [OH93448] */
  IF ~~ THEN GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 29.0
  SAY #93449 /* ~I should also add that the tales of your prowess were beginning to... disturb me. There are enough great powers in Faerûn; I care for no more rivals.~ [OH93449] */
  IF ~~ THEN REPLY #93450 /* ~So your plan was to have us kill your rival's servant, weaken us in the process, then kill us in turn?~ */ GOTO 31
  IF ~~ THEN REPLY #93451 /* ~A devious plan that might have worked, had you used another as your catspaw. You will fall, Szass Tam!~ */ GOTO 32
  IF ~~ THEN REPLY #93452 /* ~Could we not come to some agreement?~ */ GOTO 33
END

IF ~~ THEN BEGIN 31 // from: 30.0
  SAY #93453 /* ~Just so.~ [OH93453] */
  IF ~~ THEN REPLY #93454 /* ~A cunning plan, but you must face me now. You will fall, Szass Tam!~ */ GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 30.1 31.0 33.0
  SAY #93455 /* ~I have the power of centuries at my fingertips, Bhaalspawn—you wield the power of a few paltry years. You will become dust, and I shall live on—as I ever have, as I ever will.~ [OH93455] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 33 // from: 30.2
  SAY #93456 /* ~I like a good bargain, <CHARNAME>. Unfortunately for you, you've nothing to bargain with.~ [OH93456] */
  IF ~~ THEN REPLY #93457 /* ~Very well, then. You will fall by my hand, Szass Tam.~ */ GOTO 32
END

IF ~  Global("OHN_Szass_Plot","GLOBAL",3)
Global("OHN_TALK","LOCALS",1)
Global("OH_Arena_Hostile","GLOBAL",0)
~ THEN BEGIN 34 // from:
  SAY #93458 /* ~Enough! You have done well, Bhaalspawn. I am impressed. I trust you will not return to Thay again, nor let others know of my part in Vicross's demise. Gather what you need from this place. I shall send you back to Tethyr.~ [OH93458] */
  IF ~~ THEN REPLY #93459 /* ~Wh-what? You no longer wish to fight us?~ */ DO ~SetGlobal("OHN_TALK","LOCALS",2)
~ GOTO 35
  IF ~~ THEN REPLY #93460 /* ~So be it. I trust that you will not bother me again, either.~ */ DO ~SetGlobal("OHN_TALK","LOCALS",2)
~ EXIT
  IF ~~ THEN REPLY #93708 /* ~I'll cut you into nine pieces, Tam—one for each Hell I send you to!~ */ DO ~SetGlobal("OHN_TALK","LOCALS",2)
Enemy()
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHNCUT34")
~ EXIT
END

IF ~~ THEN BEGIN 35 // from: 34.0
  SAY #93462 /* ~Gather your things before I change my mind.~ [OH93462] */
  IF ~~ THEN REPLY #93463 /* ~Very well.~ */ EXIT
  IF ~~ THEN REPLY #93461 /* ~COWARD! We will finish this!~ */ DO ~Enemy()
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHNCUT34")
~ EXIT
END

IF ~  Global("OHN_TALK","LOCALS",2)
Global("OH_Arena_Hostile","GLOBAL",0)
~ THEN BEGIN 36 // from:
  SAY #93464 /* ~Are you ready to go?~ [OH93464] */
  IF ~~ THEN REPLY #93465 /* ~Yes. Send me back to Tethyr.~ */ GOTO 37
  IF ~~ THEN REPLY #93466 /* ~No. I want to look around some more.~ */ EXIT
  IF ~~ THEN REPLY #93467 /* ~No… We end this, coward!~ */ GOTO 38
END

IF ~~ THEN BEGIN 37 // from: 36.0
  SAY #93468 /* ~Good. Farewell, <CHARNAME>. We'll not meet again.~ [OH93468] */
  IF ~~ THEN DO ~EraseJournalEntry(96073)
EraseJournalEntry(96074)
AddJournalEntry(96075,QUEST_DONE)
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHNCUT32")
~ EXIT
END

IF ~~ THEN BEGIN 38 // from: 36.2
  SAY #93709 /* ~Your savage nature is your doom!~ [OH93709] */
  IF ~~ THEN DO ~Enemy()
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHNCUT34")
~ EXIT
END

IF ~  Global("OHN_TALK","LOCALS",3)
Global("OH_Arena_Hostile","GLOBAL",0)
~ THEN BEGIN 39 // from:
  SAY #93469 /* ~This is absurd! Haven't you taken enough punishment?! LEAVE... NOW!~ [OH93469] */
  IF ~~ THEN DO ~SetGlobal("OHN_TALK","LOCALS",4)
EraseJournalEntry(96073)
EraseJournalEntry(96074)
AddJournalEntry(96075,QUEST_DONE)
AddXPObject(Player1,15000)
AddXPObject(Player2,15000)
AddXPObject(Player3,15000)
AddXPObject(Player4,15000)
AddXPObject(Player5,15000)
AddXPObject(Player6,15000)
GiveItem("OHNWAND1",Player1)
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHNCUT32")
~ EXIT
END

IF ~  Global("OHN_TALK","LOCALS",3)
GlobalGT("OH_Arena_Hostile","GLOBAL",0)
~ THEN BEGIN 40 // from:
  SAY #93469 /* ~This is absurd! Haven't you taken enough punishment?! LEAVE... NOW!~ [OH93469] */
  IF ~~ THEN DO ~SetGlobal("OHN_TALK","LOCALS",4)
SetGlobal("OHN_TOB_PLOT","GLOBAL",16)
EraseJournalEntry(96073)
EraseJournalEntry(96074)
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHNCUT33")
~ EXIT
END
