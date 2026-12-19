// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PPAPH2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PPAPH2~

IF ~~ THEN BEGIN 0 // from:
  SAY #45107 /* ~Is that the rule of all you survey or beyond? W-w-what of those that walk inside and around and through? That stand where you stand now?~ [PPAPHR09] */
  IF ~~ THEN EXTERN ~PPTIAX2~ 2
END

IF ~~ THEN BEGIN 1 // from:
  SAY #45109 /* ~As I see you do now, and beneath others. Do you not see?! See them inside and behind and beyond?!~ [PPAPHR10] */
  IF ~~ THEN EXTERN ~PPNALJ2~ 0
END

IF ~~ THEN BEGIN 2 // from:
  SAY #45119 /* ~He is cold through all the planes... none walk where he does, though they see him not!~ [PPAPHR11] */
  IF ~~ THEN EXTERN ~PPDRA2~ 1
END

IF ~~ THEN BEGIN 3 // from:
  SAY #45156 /* ~In some planes, we've already won... in others, we are mere head lice. Who knows what comes?~ [PPAPHR12] */
  IF ~~ THEN EXIT
END
