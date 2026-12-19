// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHDBBRO.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHDBBRO~

IF ~  Global("OHD_dorndeadwedding","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #100251 /* ~Excuse me, this is a private ceremony.~ */
  IF ~~ THEN DO ~SetGlobal("OHD_dorndeadwedding","GLOBAL",2)
ClearAllActions()
StartCutSceneMode()
StartCutScene("ohddded")
~ EXIT
END

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 1 // from:
  SAY #74709 /* ~Who're you?~ */
  IF ~  !IfValidForPartyDialogue("KORGAN")
~ THEN REPLY #74710 /* ~We're here for the wedding. We're with the bride.~ */ GOTO 2
  IF ~  IfValidForPartyDialogue("KORGAN")
IfValidForPartyDialogue("AERIE")
~ THEN REPLY #74710 /* ~We're here for the wedding. We're with the bride.~ */ EXTERN ~KORGANJ~ 238
  IF ~  IfValidForPartyDialogue("KORGAN")
!IfValidForPartyDialogue("AERIE")
~ THEN REPLY #74710 /* ~We're here for the wedding. We're with the bride.~ */ EXTERN ~KORGANJ~ 237
  IF ~~ THEN REPLY #74711 /* ~I'm <CHARNAME>. Why do you ask?~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.3
  SAY #74722 /* ~I don't recognize you.~ */
  IF ~~ THEN REPLY #74723 /* ~I don't recognize you, either. And you are...?~ */ GOTO 3
  IF ~~ THEN REPLY #74724 /* ~The bride and I had a... special relationship once, if you know what I mean.~ */ GOTO 4
  IF ~~ THEN REPLY #74725 /* ~Do you recognize extreme peril? No? Then let me introduce you to my friend Dorn here.~ */ DO ~SetGlobal("OHD_WEDDING_HOSTILE","OH5000",1)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #74726 /* ~Haskell. The bride's brother?~ */
  IF ~~ THEN REPLY #74727 /* ~Very pleased to meet you, Haskell. May we go to the chapel to partake in your sister's joy?~ */ GOTO 5
  IF ~~ THEN REPLY #74728 /* ~Of course, Haskell. She mentioned you often. I hope my friends and I aren't too late to witness her blessed union.~ */ GOTO 5
  IF ~~ THEN REPLY #74729 /* ~The bride's dead brother, you mean.~ */ DO ~SetGlobal("OHD_WEDDING_HOSTILE","OH5000",1)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #74730 /* ~Another one? Torm protect us, how many have warmed her bed?~ */
  IF ~~ THEN REPLY #74731 /* ~That's hardly a polite thing to say about your sister. If it weren't her special day, I'd let her know what you said.~ */ GOTO 5
  IF ~~ THEN REPLY #74732 /* ~Look on the bright side: Today she becomes an honest woman. And now, if you'll let us through...?~ */ GOTO 7
END

IF ~~ THEN BEGIN 5 // from: 3.0 3.1 4.0
  SAY #74733 /* ~Are you mocking me?~ */
  IF ~~ THEN REPLY #74734 /* ~Not at all. Why would you think that?~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #74735 /* ~This is no joyful occasion. My sister is heavy with child; this marriage takes place because my father wants it, not my sister nor her layabout husband-to-be.~ */
  IF ~  CheckStatGT(Player1,14,CHR)
~ THEN REPLY #74736 /* ~Ah. Now I understand. Well, regardless of the circumstances, I'd still like to witness the marriage.~ */ DO ~MoveToPoint([847.1307])
Wait(1)
Face(SSE)
OpenDoor("DOOR06")
~ EXIT
  IF ~  !CheckStatGT(Player1,14,CHR)
~ THEN REPLY #74736 /* ~Ah. Now I understand. Well, regardless of the circumstances, I'd still like to witness the marriage.~ */ GOTO 7
  IF ~~ THEN REPLY #74737 /* ~If it makes you feel better, neither she nor her lover will live to see the marriage consummated. Nor will you, now that I think of it.~ */ DO ~SetGlobal("OHD_WEDDING_HOSTILE","OH5000",1)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.1 6.1
  SAY #74738 /* ~I'm sorry. This ceremony is private, and I don't know you. Wait outside the church and you may congratulate the bride and groom when the deed is done.~ */
  IF ~~ THEN REPLY #74739 /* ~Very well. See you after the ceremony.~ */ EXTERN ~DORNJ~ 300
  IF ~~ THEN REPLY #74740 /* ~I'm afraid I must insist.~ */ GOTO 8
  IF ~~ THEN REPLY #74741 /* ~More deeds will be done this day than you suspect, boy. But you'll not live to see them.~ */ DO ~SetGlobal("OHD_WEDDING_HOSTILE","OH5000",1)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 7.1
  SAY #74745 /* ~Irregardless, I cannot let you enter.~ */
  IF ~  CheckStatGT(Player1,14,CHR)
~ THEN REPLY #74746 /* ~We've business in the temple, boy. Stand aside and you may survive to see tomorrow dawn.~ */ DO ~MoveToPoint([847.1307])
Wait(1)
Face(SSE)
OpenDoor("DOOR06")
~ EXIT
  IF ~  !CheckStatGT(Player1,14,CHR)
~ THEN REPLY #74746 /* ~We've business in the temple, boy. Stand aside and you may survive to see tomorrow dawn.~ */ GOTO 9
  IF ~~ THEN REPLY #74747 /* ~"Irregardless" isn't a word. I'd no quarrel with you before now, but for that alone, I'm afraid I shall have to kill you. It's harsh, I know, but I simply can't allow this sort of thing to pass. You understand, I'm sure. ~ */ DO ~SetGlobal("OHD_WEDDING_HOSTILE","OH5000",1)
~ EXIT
  IF ~~ THEN REPLY #74748 /* ~I've got a half-orc here who might have problems with that. Dorn?~ */ DO ~SetGlobal("OHD_WEDDING_HOSTILE","OH5000",1)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 8.1
  SAY #74749 /* ~Better to die than live as a coward!~ */
  IF ~~ THEN DO ~SetGlobal("OHD_WEDDING_HOSTILE","OH5000",1)
~ EXIT
END

IF ~  Global("OHD_leave","LOCALS",1)
~ THEN BEGIN 10 // from:
  SAY #99907 /* ~Head outside, <PRO_SIRMAAM>. You can congratulate my sister afterwards.~ */
  IF ~~ THEN EXIT
END
