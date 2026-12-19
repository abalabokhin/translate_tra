// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : LOVEONE2.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~LOVEONE2~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #65963 /* ~J-jaheira? Is... is that you?~ */
  IF ~~ THEN EXTERN ~JAHEI25J~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #65965 /* ~Why did you d-d-do it, my love? Why did you k-kill me? Why?~ [2LOVE02] */
  IF ~~ THEN EXTERN ~JAHEI25J~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #65970 /* ~You... you insisted so on f-following G-gorion's ward... to h-help him. Did... d-d-did you love him even then, Jaheira? D-d-did you leave me for him?~ [2LOVE04] */
  IF ~~ THEN EXTERN ~JAHEI25J~ 3
END

IF ~~ THEN BEGIN 3 // from:
  SAY #65975 /* ~I... I am n-n-not even c-c-cold in the ground! And you are w-with him! You n-n-never loved me, Jaheira! You never loved me, and you wanted me to die!~ [2LOVE01] */
  IF ~~ THEN EXTERN ~JAHEI25J~ 4
END
