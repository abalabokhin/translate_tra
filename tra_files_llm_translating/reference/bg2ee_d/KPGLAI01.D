// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KPGLAI01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KPGLAI01~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #39907 /* ~For the glory of my new master, whose sorcery has shown me the way, I shall destroy you!~ */
  IF ~!IsValidForPartyDialog("Nalia")~ THEN EXIT
  IF ~IsValidForPartyDialog("Nalia")~ THEN EXTERN ~NALIAJ~ 157
END

IF ~Global("KPGlai01Talked","AR1303",1)
~ THEN BEGIN 1 // from:
  SAY #39909 /* ~(Uhhh...) Wh... what's going on? What's happening here?~ */
  IF ~~ THEN REPLY #39912 /* ~You were charmed, I believe, by the trolls...~ */ DO ~AddExperienceParty(22550)
SetGlobal("KPGlai01Talked","AR1303",2)
~ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #39913 /* ~Yes... yes, I remember now. It was... it was horrible! Oh, thank you so much for freeing me from that enchantment!~ */
  IF ~!Dead("TorGal")~ THEN GOTO 3
  IF ~Dead("TorGal")~ THEN DO ~GiveItem("blun14c",LastTalkedToBy)
~ GOTO 8
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #39914 /* ~You... you must find the leader of the trolls... TorGal, I believe his name is. You must find him and kill him! If he falls, the rest of his minions will flee.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #39915 /* ~I am afraid that I do not know where he is, though... or where Lord de'Arnise is, exactly. I... I wish I did. But I think I do know something that might help you...~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #39917 /* ~Lord de'Arnise was looking for a flail that belongs to him... it was disassembled long ago and the heads spread throughout the keep. I was helping him search when we were captured.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #39918 /* ~He said it had powers of flame and acid and the like... things that would have aided us greatly against the trolls had we found them in time. I... have the first of the heads with me, still... you may have it.~ */
  IF ~~ THEN DO ~GiveItem("blun14c",LastTalkedToBy)
~ GOTO 9
END

IF ~~ THEN BEGIN 7 // from: 9.0
  SAY #39919 /* ~I cannot thank you enough for releasing me. I... I would help you, more, but I simply cannot face them again. I... I wish you well...~ */
  IF ~~ THEN DO ~SetInterrupt(FALSE)
ChangeEnemyAlly(Myself,NEUTRAL)
EscapeArea()~ UNSOLVED_JOURNAL #9920 /* ~The de'Arnise keep has been invaded

Lord de'Arnise's bodyguard, Glaicus, was charmed into serving the invaders, but I charmed him back to normalcy. He informed me that the leader of the trolls is named TorGal and that before he was captured, Lord de'Arnise was trying to gather three heads of a magical flail that had been disassembled. It would prove a very effective weapon against trolls with its powers of fire and acid. Glaicus gave me one of the heads and said that another might be in a secret panel behind the armory on the first floor.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 2.1
  SAY #39921 /* ~The troll leader is dead? That is... that is good. I must find Captain Arat... and see if anyone else is alive here. P-please... excuse me...~ */
  IF ~~ THEN DO ~SetInterrupt(FALSE)
ChangeEnemyAlly(Myself,NEUTRAL)
EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 6.0
  SAY #39958 /* ~If you find the other two heads, you could assemble the weapon. Lord de'Arnise and I were heading to the hidden forge. He said it was behind a secret door in the armory on the keep's first floor. That might be a good place to look.~ */
  IF ~~ THEN GOTO 7
END
