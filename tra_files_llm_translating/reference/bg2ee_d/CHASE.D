// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CHASE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CHASE~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #18078 /* ~You sound as if you know her. Does she seem the type to be easily bullied? No, she fought by my side against the violation of my basic rights.~ */
  IF ~~ THEN REPLY #17478 /* ~You have made a mistake, Jaheira. With <PRO_HISHER> imprisonment, I could get sponsored as Herald! But now you fight the Harpers with this monster!~ */ GOTO 1
  IF ~~ THEN REPLY #18089 /* ~How is it that you can enter this sphere? This whole story sounds like fantasy.~ */ GOTO 2
  IF ~~ THEN REPLY #18091 /* ~What you suggest sounds interesting. But will the Cowled Wizards not oppose us?~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18079 /* ~She knew I was in the right! I had little other choice in the matter!~ */
  IF ~~ THEN REPLY #18090 /* ~Why should I trust a murderer? You did kill two of the Cowled Wizards, did you not?~ */ DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18093 /* ~I refuse. I think I prefer the goodwill of the Cowled Wizards and their reward.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #18096 /* ~I do not seek to justify it, but surely I am allowed to defend myself when my rights are threatened?~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
