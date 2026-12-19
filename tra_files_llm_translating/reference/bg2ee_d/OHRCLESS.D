// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRCLESS.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRCLESS~

IF ~~ THEN BEGIN 0 // from:
  SAY #81662 /* ~Calm yourself, Dalton. We came here to acquire the belt for Jaden. We all agreed she would keep it and we would split the rest of the treasure.~ [OH81662] */
  IF ~~ THEN EXTERN ~OHRALDUN~ 0
END

IF ~~ THEN BEGIN 1 // from: 8.1 14.0
  SAY #81686 /* ~We were just, uh, discussing our plans to divvy up the treasure from our latest adventure. Slim pickings, uh, nothing you'd be interested in.~ [OH81686] */
  IF ~~ THEN EXTERN ~OHRALDUN~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #81718 /* ~And there you have it—four very articulate points of view. What do ya think?~ [OH81718] */
  IF ~~ THEN REPLY #81719 /* ~I believe Jaden should receive the belt.~ */ GOTO 4
  IF ~~ THEN REPLY #81720 /* ~It's Dalton who should get the belt.~ */ GOTO 5
  IF ~~ THEN REPLY #81721 /* ~Clearly Aldun deserves the belt.~ */ GOTO 6
  IF ~~ THEN REPLY #81722 /* ~In my estimation, Hojar deserves the belt.~ */ GOTO 7
  IF ~~ THEN REPLY #81723 /* ~I've decided that I deserve the belt.~ */ GOTO 16
  IF ~~ THEN REPLY #81724 /* ~Wait, what does the belt do, exactly?~ */ EXTERN ~OHRJADEN~ 5
END

IF ~~ THEN BEGIN 3 // from:
  SAY #81727 /* ~Well, that explains that. What say you, mediator?~ [OH81727] */
  IF ~~ THEN REPLY #81719 /* ~I believe Jaden should receive the belt.~ */ GOTO 4
  IF ~~ THEN REPLY #81720 /* ~It's Dalton who should get the belt.~ */ GOTO 5
  IF ~~ THEN REPLY #81721 /* ~Clearly Aldun deserves the belt.~ */ GOTO 6
  IF ~~ THEN REPLY #81722 /* ~In my estimation, Hojar deserves the belt.~ */ GOTO 7
  IF ~~ THEN REPLY #81723 /* ~I've decided that I deserve the belt.~ */ GOTO 16
END

IF ~~ THEN BEGIN 4 // from: 2.0 3.0
  SAY #81729 /* ~Very well. I will abide by your decision. Jaden, you get the belt.~ [OH81729] */
  IF ~~ THEN EXTERN ~OHRJADEN~ 6
END

IF ~~ THEN BEGIN 5 // from: 2.1 3.1
  SAY #81734 /* ~Very well, I will abide by your decision. Dalton gets the belt.~ [OH81734] */
  IF ~~ THEN EXTERN ~OHRDALTN~ 4
END

IF ~~ THEN BEGIN 6 // from: 2.2 3.2
  SAY #81739 /* ~Very well. I will abide by your decision. Aldun can have the belt.~ [OH81739] */
  IF ~~ THEN EXTERN ~OHRALDUN~ 6
END

IF ~~ THEN BEGIN 7 // from: 2.3 3.3
  SAY #81744 /* ~Very well. I will abide by your decision. Hojar gets the belt.~ [OH81744] */
  IF ~~ THEN EXTERN ~OHRHOJAR~ 5
END

IF ~  Global("OHR_CLESS_PLOT","global",2)
~ THEN BEGIN 8 // from:
  SAY #81676 /* ~Don't move, stranger. What are you doin' here? You're not one of those damned monks, are you?~ [OH81676] */
  IF ~~ THEN REPLY #81678 /* ~Not really, no. I am <CHARNAME>. Who might you be?~ */ GOTO 9
  IF ~~ THEN REPLY #81679 /* ~I'm simply passing through. What's all this about a belt?~ */ GOTO 1
  IF ~  CheckStatGT(Player1,11,CHR)
~ THEN REPLY #81680 /* ~Yes. And there's fifty more behind me looking for some rear ends to practice kicks on.~ */ GOTO 11
  IF ~  CheckStatLT(Player1,12,CHR)
~ THEN REPLY #81680 /* ~Yes. And there's fifty more behind me looking for some rear ends to practice kicks on.~ */ GOTO 12
END

IF ~~ THEN BEGIN 9 // from: 8.0 12.1
  SAY #81681 /* ~I am Cless Ironeye, leader of the Vagrant Blades. Perhaps you've heard of us?~ [OH81681] */
  IF ~~ THEN REPLY #81682 /* ~I can't say that I have.~ */ GOTO 13
  IF ~~ THEN REPLY #81684 /* ~Sure I do, good ol' Ironeye and her band of misfits. I've heard of your exploits in taverns up and down the Sword Coast!~ */ GOTO 14
  IF ~~ THEN REPLY #81685 /* ~Nope. The belt. What's so special about it?~ */ EXTERN ~OHRHOJAR~ 1
END

IF ~~ THEN BEGIN 10 // from:
  SAY #81690 /* ~As you can see, we are, uh, deadlocked for the time being.~ [OH81690] */
  IF ~~ THEN REPLY #81691 /* ~Perhaps I could help. I've been known to provide counsel in the past.~ */ GOTO 15
  IF ~~ THEN REPLY #81693 /* ~I've got a great idea: Give the belt to me.~ */ GOTO 16
  IF ~~ THEN REPLY #81694 /* ~I think I shall take my leave of this situation. Goodbye.~ */ DO ~SetGlobal("OHR_CLESS_PLOT","global",7)
DisplayStringHead(Myself,81749)
ActionOverride("ohraldun",EscapeAreaObject("ohrtomb"))
ActionOverride("ohrdaltn",EscapeAreaObject("ohrtomb"))
ActionOverride("ohrhojar",EscapeAreaObject("ohrtomb"))
ActionOverride("ohrjaden",EscapeAreaObject("ohrtomb"))
EscapeAreaObject("ohrtomb")
~ JOURNAL #81753 /* ~I encountered a group of adventurers known as the Vagrant Blades. They were squabbling over a magical belt of some sort, and it sounded like they had just finished plundering some tomb. I left them to decide for themselves.~ */ EXIT
END

IF ~~ THEN BEGIN 11 // from: 8.2 12.0
  SAY #81696 /* ~Blast! To arms, we'll get out of this one yet!~ [OH81696] */
  IF ~~ THEN DO ~SetGlobal("OHR_CLESS_PLOT","global",8)
Enemy()
ActionOverride("ohraldun",Enemy())
ActionOverride("ohrdaltn",Enemy())
ActionOverride("ohrhojar",Enemy())
ActionOverride("ohrjaden",Enemy())
~ JOURNAL #81755 /* ~I encountered a group of adventurers known as the Vagrant Blades. They were squabbling over a magical belt of some sort. I intervened by taking the belt for myself. They resisted, and I was forced to put them down.~ */ EXIT
END

IF ~~ THEN BEGIN 12 // from: 8.3
  SAY #81697 /* ~Blast, we've drawn too much attention to our— Wait, really? You're not just... messing with us?~ [OH81697] */
  IF ~~ THEN REPLY #81698 /* ~No, truly. I am devoted to Shar, and all that shadowy night killing business.~ */ GOTO 11
  IF ~~ THEN REPLY #81699 /* ~A joke, I assure you. I am <CHARNAME>; who might you be?~ */ GOTO 9
END

IF ~~ THEN BEGIN 13 // from: 9.0
  SAY #81700 /* ~Oh. Uh... well... all right. In any case, we're do—~ [OH81700] */
  IF ~~ THEN EXTERN ~OHRHOJAR~ 1
END

IF ~~ THEN BEGIN 14 // from: 9.1
  SAY #81703 /* ~Really? I knew we'd made some waves recently, but I'd never imagined we... we'd... oh. I see. You're mocking us. Ha. You're a real sweetheart.~ [OH81703] */
  IF ~~ THEN REPLY #81704 /* ~What are you doing out here?~ */ GOTO 1
END

IF ~~ THEN BEGIN 15 // from: 10.0
  SAY #81705 /* ~Truly? You'd be willing to settle our disagreement in an impartial manner?~ [OH81705] */
  IF ~~ THEN REPLY #81706 /* ~Certainly.~ */ GOTO 17
  IF ~~ THEN REPLY #81707 /* ~I don't know about impartial. I have a fondness for sudden ironic reversals of fortune.~ */ GOTO 18
  IF ~~ THEN REPLY #81708 /* ~Actually, I think I'd rather take the belt for myself.~ */ GOTO 16
  IF ~~ THEN REPLY #81709 /* ~I'm afraid I'm going to have to leave you to your own devices. Goodbye.~ */ DO ~SetGlobal("OHR_CLESS_PLOT","global",7)
DisplayStringHead(Myself,81749)
ActionOverride("ohraldun",EscapeAreaObject("ohrtomb"))
ActionOverride("ohrdaltn",EscapeAreaObject("ohrtomb"))
ActionOverride("ohrhojar",EscapeAreaObject("ohrtomb"))
ActionOverride("ohrjaden",EscapeAreaObject("ohrtomb"))
EscapeAreaObject("ohrtomb")
~ JOURNAL #81753 /* ~I encountered a group of adventurers known as the Vagrant Blades. They were squabbling over a magical belt of some sort, and it sounded like they had just finished plundering some tomb. I left them to decide for themselves.~ */ EXIT
END

IF ~~ THEN BEGIN 16 // from: 2.4 3.4 10.1 15.2
  SAY #81710 /* ~You won't be the first to fall to the Vagrant Blades! ~ [OH81710] */
  IF ~~ THEN DO ~SetGlobal("OHR_CLESS_PLOT","global",8)
Enemy()
ActionOverride("ohraldun",Enemy())
ActionOverride("ohrdaltn",Enemy())
ActionOverride("ohrhojar",Enemy())
ActionOverride("ohrjaden",Enemy())
~ JOURNAL #81755 /* ~I encountered a group of adventurers known as the Vagrant Blades. They were squabbling over a magical belt of some sort. I intervened by taking the belt for myself. They resisted, and I was forced to put them down.~ */ EXIT
END

IF ~~ THEN BEGIN 17 // from: 15.0
  SAY #81711 /* ~I suppose it wouldn't hurt to try. Everyone, lay out your claim to the belt. Jaden, you start. Dalton, Aldun, you go next. Hojar, you go after Aldun.~ [OH81711] */
  IF ~~ THEN EXTERN ~OHRHOJAR~ 2
END

IF ~~ THEN BEGIN 18 // from: 15.1
  SAY #81712 /* ~That doesn't inspire a lot of confidence, but I suppose it's worth a shot. Everyone, lay out your claim to the belt, starting with Jaden. Dalton and Aldun will go next, and Hojar can go last.~ [OH81712] */
  IF ~~ THEN EXTERN ~OHRHOJAR~ 2
END
