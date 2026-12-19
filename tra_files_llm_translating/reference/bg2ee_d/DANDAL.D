// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DANDAL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DANDAL~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #18660 /* ~Wh-where am I? The force that possessed me is... is gone?~ [LAVOK10] */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18661 /* ~What is this? Some manner of trick?~ [VALYGA74] */
  IF ~~ THEN REPLY #18664 /* ~Who might you be? I... I can barely see you...~ */ GOTO 2
  IF ~~ THEN REPLY #18665 /* ~I am your descendant, Lavok. I am Valygar Corthala, and I will not allow you to take my body to extend your life. Since you yet live, I shall end it now!~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0 3.1
  SAY #18666 /* ~Corthala... yes, I remember this now. My family. Oh, I am dying, Valygar Corthala, of that you can be certain. Nothing would bring me greater relief.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #18667 /* ~Eh? I warn you, necromancer, I shall not be fooled!~ */
  IF ~~ THEN REPLY #18670 /* ~Are you trying to tell me that you are not evil? That you are not the sorcerer who preyed upon his own family as a ghoul would, whose legacy has haunted my family always?~ */ GOTO 4
  IF ~~ THEN REPLY #18671 /* ~No, no. I am he. I am all those things that you have said and more.~ */ GOTO 2
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #18673 /* ~And this should redeem you for all you have done? I say it is a fitting punishment!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
