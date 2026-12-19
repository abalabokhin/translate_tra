// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AMELM01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AMELM01~

IF ~Global("Enclave","GLOBAL",2)~ THEN BEGIN 0 // from:
  SAY #71710 /* ~Greetings, old friend. Ha! Fancy meeting you here.~ [25ELM06] */
  IF ~~ THEN REPLY #71711 /* ~Elminster?~ */ DO ~EraseJournalEntry(73859)~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #71712 /* ~Oh ho! So you do know who I am now? I must admit, you've changed more than a little since the last time we met, before you were straddling the world with your power... so to speak.~ [25ELM07] */
  IF ~~ THEN REPLY #71741 /* ~Why are you here now? You've been "watching my progress," I suppose?~ */ GOTO 2
  IF ~~ THEN REPLY #71742 /* ~"Straddling the world"? It hardly feels that way.~ */ GOTO 3
  IF ~~ THEN REPLY #71743 /* ~Tell me what you want and be quick with it before I gut you where you stand!~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #71744 /* ~Watching your progress? Well, not as much as I likely should have. I wish I had known long ago that Gorion would be right. I would have done more than just warn you about your destiny, I think.~ [25ELM08] */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #71745 /* ~No need to be bashful. There's only a handful of folks who'd be willing to take you on at this point. Not even I would dare... ho ho ho! And I've had considerable time to practice.~ [25ELM09] */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #71746 /* ~There's no need for your temper, child. I wouldn't dare fight you. Tch. I would have done more than simply warn you of your destiny had I known Gorion would be right. Ah well.~ [25ELM10] */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 2.0 3.0 4.0
  SAY #71747 /* ~Have you any idea of the havoc the Bhaalspawn have caused up and down the Coast? The havoc you've caused personally? No, I don't suppose you have. Not that it's entirely your fault.~ [25ELM11] */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #71748 /* ~We Harpers have been working tirelessly for weeks now to prevent the panic from reaching a boiling point. Not a simple task. As I understand it, though, your quest is nearly at an end, correct?~ [25ELM12] */
  IF ~~ THEN REPLY #71749 /* ~I think so.~ */ GOTO 7
  IF ~~ THEN REPLY #71750 /* ~Why? What do you know about it?~ */ GOTO 7
  IF ~~ THEN REPLY #71751 /* ~That would be your cue to meddle, I take it?~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0 6.1 6.2
  SAY #71752 /* ~I have to leave again soon, so I can't help you much. But I can help you a little, whether you like it or not. It's important that this all ends soon, but that doesn't mean I won't lift a finger over it.~ [25ELM13] */
  IF ~~ THEN REPLY #71763 /* ~So how can you help me, then?~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #71760 /* ~Balthazar is known to me. His monastery is sealed up tight with powerful magic... where he gets it from, I don't know. But you're going to have to get inside, obviously, or he'll ambush you eventually.~ */
  IF ~Global("SaemonPlot","GLOBAL",0)~ THEN GOTO 9
  IF ~Global("SaemonPlot","GLOBAL",1)
!Dead("amsaemon")~ THEN GOTO 10
  IF ~Dead("amsaemon")
!Dead("ambar01")~ THEN GOTO 11
  IF ~Dead("amsaemon")
Dead("ambar01")~ THEN GOTO 12
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #71765 /* ~I know you may not be aware of this, but the smugglers in Amkethran are led by none other than your old friend Saemon Havarian. He comes and goes, as I understand it... but he's there now.~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 10 // from: 8.1
  SAY #71766 /* ~I know it may not be pleasant to contemplate, but the rogue Saemon Havarian holds the key to entering the monastery. He is once again with the Amkethran smugglers at the moment.~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 11 // from: 8.2
  SAY #71767 /* ~Since you dealt with Saemon Havarian, the only one who I know for sure could have entered the monastery, I'll direct you to the innkeeper in Amkethran. Zakee Rafeha. Question him gently.~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 12 // from: 8.3
  SAY #71768 /* ~Since you've been on a killing spree inside the town, your options to get inside the monastery are rather limited. I can tell you, however, that the magical field over the gate was recently removed.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 13 // from: 9.0 10.0
  SAY #71769 /* ~As I understand it, Havarian has been into the monastery several times up until now. He may be able to help you once again if you're willing to look for his aid.~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 14 // from: 11.0
  SAY #71770 /* ~I am almost positive that he knows how to get inside, and I doubt it will be difficult to obtain the information from him. I know little else in the way of details, however.~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 15 // from: 12.0
  SAY #71771 /* ~There has been too much movement in and out of the monastery within the last two days to maintain it. That means all you must do is get a key from the appropriate guard to open the gate.~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 13.0 14.0 15.0
  SAY #71772 /* ~There may be another way in, but you'll have to find it on your own. Now... I must go. From this point on, attaining your destiny is completely your own affair. I wish you well.~ [25ELM14] */
  IF ~~ THEN DO ~EraseJournalEntry(97355)
AddJournalEntry(97355,QUEST_DONE)
AddJournalEntry(97356,QUEST)
ReallyForceSpell(Myself,SWOOSH_GONE)
~ EXIT
END
