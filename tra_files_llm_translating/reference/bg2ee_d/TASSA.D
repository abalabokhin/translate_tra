// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TASSA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TASSA~

IF ~~ THEN BEGIN 0 // from:
  SAY #36517 /* ~Hold on one moment, Pelanna... don't be a fool.~ */
  IF ~~ THEN EXTERN ~PELANNA~ 15
END

IF ~~ THEN BEGIN 1 // from:
  SAY #36520 /* ~I mean that Aran is expecting <CHARNAME> here. Avidly expecting <PRO_HIMHER>, in fact. He sent me to tell you.~ */
  IF ~~ THEN EXTERN ~PELANNA~ 16
END

IF ~~ THEN BEGIN 2 // from:
  SAY #36522 /* ~Yes, well, I got distracted. It happens.~ */
  IF ~~ THEN DO ~EscapeArea()~ EXTERN ~PELANNA~ 17
END

IF ~NumTimesTalkedTo(0)
CheckStatGT(Player1,15,42)~ THEN BEGIN 3 // from:
  SAY #36528 /* ~Hmmm... so you're that <CHARNAME> that Aran was talking about. My, my, but aren't you a cutie! I just love pretty things... don't you think I'm pretty? *giggle*~ */
  IF ~Global("TalkedToPelanna","GLOBAL",0)~ THEN GOTO 5
  IF ~Global("TalkedToPelanna","GLOBAL",1)~ THEN GOTO 6
END

IF ~NumTimesTalkedTo(0)
CheckStatLT(Player1,16,42)~ THEN BEGIN 4 // from:
  SAY #36529 /* ~Hmmm... so you're that <CHARNAME> that Aran has been talking about all the time. I thought you'd be so much prettier. But that's okay... *giggle*... I like you anyway!~ */
  IF ~Global("TalkedToPelanna","GLOBAL",0)~ THEN GOTO 5
  IF ~Global("TalkedToPelanna","GLOBAL",1)~ THEN GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 3.0 4.0
  SAY #36530 /* ~Aran's in his chambers, yummy little <PRO_MANWOMAN>... go ahead and talk to him. I'm finished with him... for now. *giggle*~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 3.1 4.1
  SAY #36531 /* ~You know where to go, don't you? That cow, Pelanna, told you, I'm sure. Well, you just go on and talk to him then, yummy little <PRO_MANWOMAN>... I'm done with him, for now. *giggle*~ */
  IF ~~ THEN EXIT
END

IF ~True()~ THEN BEGIN 7 // from:
  SAY #36532 /* ~Oh... you don't want to talk to me, silly! You don't have half as much money as my Aran baby! You need a lot of gold to keep Tassa's attention. *giggle*~ */
  IF ~~ THEN EXIT
END
