// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BKIVAN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BKIVAN~

IF ~  InteractingWith("Viconia")
RandomNum(5,1)
~ THEN BEGIN 0 // from:
  SAY #14460 /* ~Держись от меня подальше, темная эльфийка.~ [KIVAN27] */
  IF ~~ THEN EXTERN ~BVICON~ 1
END

IF ~  InteractingWith("Viconia")
RandomNum(5,2)
~ THEN BEGIN 1 // from:
  SAY #14461 /* ~Как можно верить той, кто поклоняется Паучьей Королеве?~ [KIVAN28] */
  IF ~~ THEN EXTERN ~BVICON~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #14462 /* ~Твои злодеяния погубят тебя, темная эльфийка.~ [KIVAN29] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #14463 /* ~Не заставляй меня повторять, дроу. Твоя следующая ошибка станет для тебя последней.~ [KIVAN30] */
  IF ~~ THEN EXTERN ~BVICON~ 3
END

IF ~~ THEN BEGIN 4 // from:
  SAY #14464 /* ~Ты, злобная сука! За это ты умрешь!~ [KIVAN31] */
  IF ~~ THEN DO ~SetGlobal("Kivanfight","GLOBAL",1)
~ EXIT
END

IF ~  InteractingWith("Viconia")
RandomNum(5,3)
~ THEN BEGIN 5 // from:
  SAY #14584 /* ~Держись от меня подальше, темная эльфийка.~ [KIVAN27] */
  IF ~~ THEN EXTERN ~BVICON~ 5
END

IF ~  InteractingWith("Viconia")
RandomNum(5,4)
~ THEN BEGIN 6 // from:
  SAY #14585 /* ~Как можно верить той, кто поклоняется Паучьей Королеве?~ [KIVAN28] */
  IF ~~ THEN EXTERN ~BVICON~ 6
END

IF ~  InteractingWith("Viconia")
~ THEN BEGIN 7 // from:
  SAY #14586 /* ~Как можно верить той, кто поклоняется Паучьей Королеве?~ [KIVAN28] */
  IF ~~ THEN EXTERN ~BVICON~ 7
END

IF ~~ THEN BEGIN 8 // from:
  SAY #14590 /* ~Твои злодеяния погубят тебя, темная эльфийка.~ [KIVAN29] */
  IF ~~ THEN EXTERN ~BVICON~ 4
END

IF ~~ THEN BEGIN 9 // from:
  SAY #14594 /* ~Твои злодеяния погубят тебя, темная эльфийка.~ [KIVAN29] */
  IF ~~ THEN EXTERN ~BVICON~ 11
END

IF ~~ THEN BEGIN 10 // from:
  SAY #14595 /* ~Твои злодеяния погубят тебя, темная эльфийка.~ [KIVAN29] */
  IF ~~ THEN EXTERN ~BVICON~ 12
END

IF ~~ THEN BEGIN 11 // from:
  SAY #14596 /* ~Не заставляй меня повторять, дроу. Твоя следующая ошибка станет для тебя последней.~ [KIVAN30] */
  IF ~~ THEN EXTERN ~BVICON~ 4
END
