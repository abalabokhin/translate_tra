// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GGUARD01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GGUARD01~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #30131 /* ~Hold! You there! What have I told you about begging in the Government District?!~ */
  IF ~~ THEN EXTERN ~GBEGG01~ 4
END

IF ~~ THEN BEGIN 1 // from: 2.0
  SAY #30134 /* ~Tell me, <PRO_SIRMAAM>! This man WAS begging from you, correct?~ */
  IF ~!IsValidForPartyDialog("Nalia")
!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Viconia")~ THEN REPLY #30138 /* ~Yes, he was.~ */ GOTO 3
  IF ~!IsValidForPartyDialog("Nalia")
!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Viconia")~ THEN REPLY #30139 /* ~No, he wasn't.~ */ GOTO 4
  IF ~IsValidForPartyDialog("Nalia")~ THEN EXTERN ~NALIAJ~ 261
  IF ~!IsValidForPartyDialog("Nalia")
IsValidForPartyDialog("Aerie")~ THEN EXTERN ~AERIEJ~ 108
  IF ~!IsValidForPartyDialog("Nalia")
!IsValidForPartyDialog("Aerie")
IsValidForPartyDialog("Viconia")~ THEN EXTERN ~VICONIJ~ 77
END

IF ~~ THEN BEGIN 2 // from:
  SAY #30140 /* ~Irrelevant! This is a decent part of town, and I'll not have filth like you littering about! I warned you the last time that this was your last chance!~ */
  IF ~!IsValidForPartyDialog("Keldorn")~ THEN GOTO 1
  IF ~IsValidForPartyDialog("Keldorn")~ THEN EXTERN ~KELDORJ~ 174
END

IF ~~ THEN BEGIN 3 // from: 1.0
  SAY #30141 /* ~As I thought! Come with me, you worthless old fool!~ */
  IF ~~ THEN DO ~
~ EXTERN ~GBEGG01~ 5
END

IF ~~ THEN BEGIN 4 // from: 1.1
  SAY #30143 /* ~...Oh. I see. Well, it seems I was mistaken, then. My apologies.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXTERN ~GBEGG01~ 6
END

IF ~~ THEN BEGIN 5 // from:
  SAY #50229 /* ~Well... it IS the law, Sir Keldorn, but... but I will... overlook it... this one time. Yes. Go on your way there, beggar... er, begone.~ */
  IF ~~ THEN DO ~EscapeArea()~ EXTERN ~GBEGG01~ 6
END

IF ~~ THEN BEGIN 6 // from:
  SAY #50236 /* ~I, er... hadn't heard of that. But... as for the beggar, well... I suppose there's no reason for you, a drow, to protect him. Go on your way, old man, and don't, er, let me catch you at it again.~ */
  IF ~~ THEN DO ~EscapeArea()~ EXTERN ~GBEGG01~ 6
END
