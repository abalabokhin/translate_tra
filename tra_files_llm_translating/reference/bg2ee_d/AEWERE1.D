// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AEWERE1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AEWERE1~

IF ~NumTimesTalkedTo(0)
NumDeadGT("aegnoll",5)~ THEN BEGIN 0 // from:
  SAY #41015 /* ~I did not think we deserved an audience. Dispatching these creatures was well and truly easy.~ */
  IF ~~ THEN EXTERN ~AEWERE2~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #41025 /* ~Here we go with the philosophical questions again. Can you not just be happy with the hunt? Must you analyze us all?~ */
  IF ~~ THEN REPLY #41026 /* ~Uh, excuse me? Are you in need of assistance? I was worried about the gnolls...~ */ EXTERN ~AEWERE2~ 2
  IF ~~ THEN REPLY #41027 /* ~Stop all the blasted chatter! Can I get a word in edgewise here?!~ */ EXTERN ~AEWERE2~ 5
  IF ~~ THEN REPLY #41028 /* ~You are all obviously busy. I'll leave you to your hunting. Plenty of gnolls out there.~ */ EXTERN ~AEWERE2~ 4
END

IF ~~ THEN BEGIN 2 // from:
  SAY #41038 /* ~If you would change before you change, you would not have the problem.~ */
  IF ~~ THEN REPLY #41039 /* ~Are you quite through? I'll be leaving now.~ */ EXTERN ~AEWERE2~ 4
  IF ~~ THEN REPLY #41040 /* ~What are you bloody well talking about?~ */ EXTERN ~AEWERE2~ 5
END
