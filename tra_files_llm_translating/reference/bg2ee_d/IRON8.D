// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : IRON8.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~IRON8~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #4301 /* ~Stay calm, old friend. It was merely a question.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #6268 /* ~Murder? Torture? We have no desire to commit such acts.~ */
  IF ~~ THEN JOURNAL #7034 /* ~Mazzy has challenged Gorf the Squisher

I have convinced Bunkin, Gorf's "girlfriend," to put Festule's potion into his drink, leading her to think that it will make him nicer. This should make him less of a threat to Mazzy.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9212 /* ~I won't lie to you, Yoshimo. There is an excellent chance that you'll lose both of your arms. Perhaps even your face.~ */
  IF ~~ THEN EXIT
END
