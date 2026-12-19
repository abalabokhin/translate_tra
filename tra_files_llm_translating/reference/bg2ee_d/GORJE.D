// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GORJE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GORJE~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #34178 /* ~By Abbathor's arse! Who in the Hells are you?~ */
  IF ~Global("TalkedToScdur","GLOBAL",1)
~ THEN REPLY #34179 /* ~You must be the Gorje that Unger spoke of. I've Unger's permission to be here.~ */ GOTO 1
  IF ~~ THEN REPLY #34180 /* ~ 'Tis none of your affair. Stand aside!~ */ GOTO 2
  IF ~~ THEN REPLY #34181 /* ~I am <GABBER>. Who are you?~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0 9.0
  SAY #34392 /* ~That twit! Did he send you to rescue me?~ */
  IF ~~ THEN REPLY #34393 /* ~No. I'm looking for illithium.~ */ GOTO 5
  IF ~~ THEN REPLY #34394 /* ~Uh... yes.~ */ GOTO 6
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #34395 /* ~Idiot! This is my stake. Go feed yourselves to the beast below us!~ */
  IF ~~ THEN REPLY #34396 /* ~The beast?~ */ GOTO 7
  IF ~~ THEN REPLY #34397 /* ~Fine. I'm leaving.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.1 4.1
  SAY #34398 /* ~Good riddance, surface scum! I'm for finding a new place to hide. Your type disgusts me.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.2
  SAY #34400 /* ~Gorje Hilldark is the name. I own this place along with no-good brother, Unger.~ */
  IF ~~ THEN REPLY #34401 /* ~So all of these orcs and so forth are your servants?~ */ GOTO 8
  IF ~~ THEN REPLY #34402 /* ~Nice to meet you. I'll be going now.~ */ GOTO 3
  IF ~~ THEN REPLY #34403 /* ~Why are you here?~ */ GOTO 9
END

IF ~~ THEN BEGIN 5 // from: 1.0
  SAY #34404 /* ~Illithium?! He told you? That drunken fool! That simpering idiot! That ale-guzzling worm farmer! Where is he? I'll kill him! (Won't rescue me, but will send a bunch of surfacers to loot the place...)~ */
  IF ~~ THEN REPLY #34405 /* ~So the illithium is here. Relax, I just want a little bit and I'll be on my way.~ */ GOTO 12
  IF ~~ THEN REPLY #34406 /* ~Your brother is at the Copper Coronet pining for his lost cavern of riches. How is it that you are still here with all of the monsters about?~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 1.1 5.1
  SAY #34408 /* ~As you must know, these ruins have been invaded by a group of beasties, and something enormous has made its home below us. Is the way clear behind you? Is there a safe way out?~ */
  IF ~~ THEN REPLY #34409 /* ~What is this enormous thing that you speak of?~ */ GOTO 7
  IF ~~ THEN REPLY #34410 /* ~I'm sorry. I barely snuck by the beasts myself. Unless you're willing to fight your way out, you're stuck here.~ */ GOTO 10
  IF ~~ THEN REPLY #34411 /* ~The path is clear. You can escape.~ */ GOTO 11
END

IF ~~ THEN BEGIN 7 // from: 2.0 6.0
  SAY #34412 /* ~I'm not sure what it is. It burned its way through the very earth and now has made its home in a cavern below us. I'm happy to avoid it. Now tell me, is there a safe way out of this prison?~ */
  IF ~~ THEN REPLY #34414 /* ~I'm sorry. I barely snuck by the beasts myself. Unless you're willing to fight your way out, you're stuck here.~ */ GOTO 10
  IF ~~ THEN REPLY #34415 /* ~The path is clear. You can escape.~ */ GOTO 11
END

IF ~~ THEN BEGIN 8 // from: 4.0
  SAY #34421 /* ~Keep laughing at poor Gorje, abandoned by his fear-filled twerp of a brother. Listen, fool! These creatures are the reason why this cavern of ours has no more value. Our shipping routes are closed unless you've carved a path to the door.~ */
  IF ~~ THEN REPLY #34424 /* ~I'm sorry. I barely snuck by the beasts myself. Unless you're willing to fight your way out, you're stuck here.~ */ GOTO 10
  IF ~~ THEN REPLY #34425 /* ~The path is clear. You can escape.~ */ GOTO 11
END

IF ~~ THEN BEGIN 9 // from: 4.2
  SAY #34426 /* ~I'm here because my ruins have been invaded, and my brother has left me to die, the drunken idiot.~ */
  IF ~~ THEN REPLY #34427 /* ~Your brother, Unger, I have seen at the Copper Coronet in Athkatla, pining for his lost illithium.~ */ GOTO 1
  IF ~~ THEN REPLY #34428 /* ~Why don't you leave? The path to the door has been cleared of beasts for the time being.~ */ GOTO 11
  IF ~~ THEN REPLY #34429 /* ~I'm afraid you're stuck. I barely made it here alive as it is.~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 6.1 7.0 8.0 9.2
  SAY #34430 /* ~Unger is an even bigger fool than you for thinking that one as incompetent as you could rescue me. I shall have to find a way out before I go mad.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 6.2 7.1 8.1 9.1
  SAY #34431 /* ~At last! I'm leaving for my kin-hold and my idiot brother. I don't suggest that you try to steal my illithium. The wards shall surely destroy you.~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToScdur","GLOBAL",2)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 5.0
  SAY #34432 /* ~If you want illithium, you'll have to make it through the wards. Good luck. I should wish to see you die, but it is too dangerous. I'll find a safer place to hide until you're dead.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
