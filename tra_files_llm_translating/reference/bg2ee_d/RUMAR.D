// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : RUMAR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~RUMAR~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 11 9 even though they appear after this state */
~!Dead("Priss")
!StateCheck("Priss",STATE_SLEEPING)
!Dead("Tiana")
!StateCheck("Tiana",STATE_SLEEPING)~ THEN BEGIN 0 // from:
  SAY #24948 /* ~Ho there! Do you know if my shrew of a wife is out in the tavern still looking for me?~ */
  IF ~~ THEN REPLY #24949 /* ~I don't know; who's your wife?~ */ GOTO 1
  IF ~Global("TalkedToTiana","GLOBAL",1)~ THEN REPLY #24950 /* ~You must be Rumar. Oh, yeah... she's still looking for you, all right.~ */ GOTO 3
  IF ~~ THEN REPLY #24951 /* ~Sorry, I have no idea.~ */ GOTO 4
  IF ~~ THEN REPLY #24952 /* ~I have no time to talk about such matters.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #24953 /* ~Hah! If you met her, you'd remember! She is a vicious hen with sharp teeth and a shout you can hear halfway across Faerûn! Isn't that right, pumpkin?~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToRumar","GLOBAL",1)~ EXTERN ~PRISS~ 0
END

IF ~~ THEN BEGIN 2 // from:
  SAY #24955 /* ~I thought I heard her bellow earlier. If so... well... I'll just have to take my time with my little dalliance here. Bwahaha!~ */
  IF ~~ THEN REPLY #24956 /* ~Er... I think she must have left already, then.~ */ GOTO 5
  IF ~Global("TalkedToTiana","GLOBAL",1)~ THEN REPLY #24957 /* ~Well, if you're talking about Lady Tiana... no, she's out there, all right.~ */ GOTO 3
  IF ~~ THEN REPLY #24958 /* ~I have no idea.~ */ GOTO 4
  IF ~~ THEN REPLY #24959 /* ~I have no time for this.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 0.1 2.1
  SAY #24960 /* ~Really? Well, be a sport and don't mention my whereabouts to her. I'm rather... tied up with my little pumpkin here. Isn't that right, pumpkin?~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToRumar","GLOBAL",1)
~ EXTERN ~PRISS~ 1
END

IF ~~ THEN BEGIN 4 // from: 0.2 0.3 2.2 2.3
  SAY #24962 /* ~Ah. Well, if you do see her about, be a sport and don't say anything to her. She'll never find us back here, will she, my sweet little pumpkin?~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToRumar","GLOBAL",1)
~ EXTERN ~PRISS~ 2
END

IF ~~ THEN BEGIN 5 // from: 2.0
  SAY #24964 /* ~Excellent! Then I can wallow in the love of my sweet little pumpkin here! Isn't that right, my prissy pumpkin darling?~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToRumar","GLOBAL",1)
~ EXTERN ~PRISS~ 3
END

IF ~~ THEN BEGIN 6 // from:
  SAY #24968 /* ~Eh! Uh, darling?~ [RUMAR01] */
  IF ~~ THEN EXTERN ~TIANA~ 9
END

IF ~~ THEN BEGIN 7 // from:
  SAY #24970 /* ~Yes, dear...~ [RUMAR02] */
  IF ~~ THEN EXTERN ~PRISS~ 4
END

IF ~~ THEN BEGIN 8 // from:
  SAY #24977 /* ~G-g-girls... ladies... d-don't fight!~ */
  IF ~~ THEN DO ~ActionOverride("Tiana",Attack("Priss"))
ActionOverride("Priss",Attack("Tiana"))
~ EXIT
END

IF WEIGHT #0 ~Dead("Priss")
!Dead("Tiana")
!StateCheck("Tiana",STATE_SLEEPING)~ THEN BEGIN 9 // from:
  SAY #24978 /* ~Tiana...? My wife...? You fought for me...~ */
  IF ~~ THEN EXTERN ~TIANA~ 12
END

IF ~~ THEN BEGIN 10 // from:
  SAY #24982 /* ~Oh, darling! I'm so sorry! Let's go home, all right, sweetums?~ */
  IF ~~ THEN DO ~SetGlobal("RumarDidSpeak","AR0406",1)
ActionOverride("Tiana",EscapeAreaObject("Tran0400"))
EscapeAreaObject("Tran0400")
~ EXIT
END

IF WEIGHT #1 ~Dead("Tiana")
!Dead("Priss")
!StateCheck("Priss",STATE_SLEEPING)~ THEN BEGIN 11 // from:
  SAY #24983 /* ~Priss? Pumpkin? Are you all right?~ */
  IF ~~ THEN EXTERN ~PRISS~ 6
END

IF ~~ THEN BEGIN 12 // from:
  SAY #24985 /* ~I'm so sorry, Prissy pumpkin! I didn't know this would happen!~ */
  IF ~~ THEN EXTERN ~PRISS~ 7
END
