// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TIANA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TIANA~

IF ~!Dead("Priss")
Global("TianaMove","GLOBAL",0)
!StateCheck("Priss",STATE_SLEEPING)
!Dead("Rumar")
!StateCheck("Rumar",STATE_SLEEPING)~ THEN BEGIN 0 // from:
  SAY #24929 /* ~You! Have you seen my husband?! I know he's in here somewhere!~ [TIANA01] */
  IF ~~ THEN REPLY #24930 /* ~Er... who, might I ask, is your husband?~ */ DO ~SetGlobal("TalkedToTiana","GLOBAL",1)
~ GOTO 1
  IF ~~ THEN REPLY #24931 /* ~Yes, he just left a few minutes ago.~ */ DO ~SetGlobal("TalkedToTiana","GLOBAL",1)
~ GOTO 4
  IF ~Global("TalkedToRumar","GLOBAL",1)~ THEN REPLY #24933 /* ~Actually, I met him in the back rooms. Perhaps you could find him there.~ */ DO ~SetGlobal("TalkedToTiana","GLOBAL",1)
~ GOTO 5
  IF ~~ THEN REPLY #24932 /* ~No, I don't know where he is.~ */ DO ~SetGlobal("TalkedToTiana","GLOBAL",1)
~ GOTO 6
  IF ~~ THEN REPLY #24934 /* ~I don't have time to talk about such a matter.~ */ DO ~SetGlobal("TalkedToTiana","GLOBAL",1)
~ GOTO 6
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #24935 /* ~Rumar! Lord Rumar! You know who I'm talking about! EVERYONE here knows who I'm talking about! He's meeting HER here again!~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #24936 /* ~Rumar's around here somewhere! No one will tell me where he is! But I'll get him... and his cheap slattern too!~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #24937 /* ~YOU HEAR THAT, RUMAR?! I WILL GET YOU FOR THIS!~ */
  IF ~~ THEN REPLY #24938 /* ~Actually, I think I saw him leave a few minutes ago.~ */ GOTO 4
  IF ~Global("TalkedToRumar","GLOBAL",1)~ THEN REPLY #24940 /* ~I met him in the back rooms, with the escorts.~ */ GOTO 5
  IF ~~ THEN REPLY #24941 /* ~No, I don't know where he is.~ */ GOTO 6
  IF ~~ THEN REPLY #24942 /* ~I don't have time for this.~ */ GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 0.1 3.0
  SAY #24943 /* ~Liar! I know he's here! There has to be somewhere I haven't looked! RUMAR! RUMAR, I'M COMING FOR YOOOOUUU!~ */
  IF ~True()~ THEN EXIT
  IF ~Global("TalkedToRumar","GLOBAL",1)
IsValidForPartyDialog("Viconia")~ THEN EXTERN ~VICONIJ~ 32
  IF ~Global("TalkedToRumar","GLOBAL",1)
!IsValidForPartyDialog("Viconia")
IsValidForPartyDialog("Korgan")~ THEN EXTERN ~KORGANJ~ 54
END

IF ~~ THEN BEGIN 5 // from: 0.2 3.1
  SAY #24944 /* ~What?! Back rooms?!~ */
  IF ~~ THEN DO ~SetGlobal("TianaMove","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.3 0.4 3.2 3.3
  SAY #24945 /* ~I'll find him eventually! I SWEAR I'll find him!~ */
  IF ~True()~ THEN DO ~SetGlobal("TalkedToTiana","GLOBAL",1)
~ EXIT
  IF ~Global("TalkedToRumar","GLOBAL",1)
IsValidForPartyDialog("Viconia")~ THEN EXTERN ~VICONIJ~ 32
  IF ~Global("TalkedToRumar","GLOBAL",1)
!IsValidForPartyDialog("Viconia")
IsValidForPartyDialog("Korgan")~ THEN EXTERN ~KORGANJ~ 54
END

IF ~Global("TianaMove","GLOBAL",1)
!Dead("Rumar")
!StateCheck("Rumar",STATE_SLEEPING)
~ THEN BEGIN 7 // from:
  SAY #24946 /* ~You! Let me into these "back rooms"! This instant!~ */
  IF ~~ THEN EXTERN ~GUARD1~ 3
END

IF ~Global("TianaMove","GLOBAL",2)
!Dead("Priss")
!StateCheck("Priss",STATE_SLEEPING)
!Dead("Rumar")
!StateCheck("Rumar",STATE_SLEEPING)~ THEN BEGIN 8 // from:
  SAY #24966 /* ~Rumar! RUMAR!~ [TIANA02] */
  IF ~~ THEN DO ~SetGlobal("TianaMove","GLOBAL",3)
~ EXTERN ~RUMAR~ 6
END

IF ~~ THEN BEGIN 9 // from:
  SAY #24969 /* ~Don't you "darlin'" me! You will come home with me this very instant!~ [TIANA03] */
  IF ~~ THEN EXTERN ~RUMAR~ 7
END

IF ~~ THEN BEGIN 10 // from:
  SAY #24972 /* ~One more word out of you, wench, and it'll be your last!~ */
  IF ~~ THEN EXTERN ~PRISS~ 5
END

IF ~~ THEN BEGIN 11 // from:
  SAY #24975 /* ~HARPY?! That's IT!~ */
  IF ~~ THEN EXTERN ~RUMAR~ 8
END

IF ~~ THEN BEGIN 12 // from:
  SAY #24980 /* ~You are damned right I did!~ */
  IF ~~ THEN EXTERN ~RUMAR~ 10
END
