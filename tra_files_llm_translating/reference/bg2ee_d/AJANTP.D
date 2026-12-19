// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AJANTP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AJANTP~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #15442 /* ~I hope there isn't another raid. Lehtinan takes care of everything, naturally, but it is such a bother!~ */
  IF ~~ THEN REPLY #15419 /* ~I say, sit by me. You certainly smell better than that fat pig over there.~ */ DO ~~ GOTO 2
  IF ~~ THEN REPLY #15420 /* ~I hope my wife doesn't find out I'm back here. She actually thinks I've gone hunting, the silly dear.~ */ DO ~~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #15443 /* ~I see. Very well then, here is a gold coin for you.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #15444 /* ~Do not toy with me, djinni! I will kill you!~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~false()~ THEN BEGIN 3 // from:
  SAY #15579 /* ~Perhaps you might tell me where I could find an inn, a place where information can easily be obtained.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~false()~ THEN BEGIN 4 // from:
  SAY #15580 /* ~Do you know anything of the Cowled Wizards?~ */
  IF ~~ THEN DO ~~ EXIT
END
