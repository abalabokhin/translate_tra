// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AMGRAV01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AMGRAV01~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #71675 /* ~You don't wanna go in that cavern. That's where we bury our dead, but now it's full of really bad creatures, my momma says.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #71676 /* ~The priestess says they're all undead, but she can't do nothin'. And Balthazar won't help and kill them for us. My poppa says the stranger man brought the creatures here, he does.~ */
  IF ~Global("TalkedToMarlowe","GLOBAL",0)~ THEN REPLY #73446 /* ~The "stranger man"? Who's that?~ */ DO ~SetGlobal("KnowMarlowe","GLOBAL",1)~ UNSOLVED_JOURNAL #73477 /* ~The graveyard lich

A small boy in front of the sealed graveyard cavern mentioned a strange man who he claimed was responsible for the arrival of undead creatures inside the graveyard. I can probably find the man he speaks of in the local tavern.~ */ GOTO 3
  IF ~!Global("TalkedToMarlowe","GLOBAL",0)~ THEN REPLY #73447 /* ~The stranger? Are you talking about Marlowe?~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 4.3 5.0 6.0
  SAY #71678 /* ~But I, umm... I didn't say nothin' to you about anythin', okay? I gotta go.~ */
  IF ~~ THEN DO ~ApplySpellRES("runrun",Myself)
MoveToPoint([829.1462])
EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.0 1.1
  SAY #73449 /* ~I don't know his name. Said he was just passin' through, but his little girl got real sick right after he arrived. Then he started actin' all spooky and scared, sayin' the dead were coming for him.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #73450 /* ~Sure enough, I guess they did. An' Papa says that's why Balthazar sealed off the cavern. I can't even go an' see Mama's grave.~ */
  IF ~Global("TalkedToMarlowe","GLOBAL",0)~ THEN REPLY #73452 /* ~Where can I find this stranger?~ */ GOTO 5
  IF ~Global("MarloweJob","GLOBAL",0)~ THEN REPLY #73456 /* ~Any idea how to get by the barrier over the cavern?~ */ GOTO 6
  IF ~~ THEN REPLY #73453 /* ~That's too bad.~ */ GOTO 7
  IF ~~ THEN REPLY #73454 /* ~Yeah, well, tough break.~ */ GOTO 2
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #73458 /* ~I hears he rented a house in the village, but I don't know which one. Papa says he drinks like a fish... maybe you can find him at Zakee's tavern?~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 6 // from: 4.1
  SAY #73461 /* ~Not really. Papa says you needs magic, and if you has it, you can just walk through the barrier. Balthazar did; Papa says he saw him do it.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 7 // from: 4.2
  SAY #73470 /* ~I guess. I gotta go, okay?~ */
  IF ~~ THEN DO ~ApplySpellRES("runrun",Myself)
MoveToPoint([829.1462])
EscapeArea()~ EXIT
END
