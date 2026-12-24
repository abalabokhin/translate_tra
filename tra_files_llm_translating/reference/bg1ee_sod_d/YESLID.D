// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : YESLID.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~YESLID~

IF ~~ THEN BEGIN 0 // from:
  SAY #3370 /* ~Ого! Да ты, как сам огонь, юная леди. Искренне надеюсь, что когда этот огонь догорит, он не погубит тебя. Мы сражаемся за правое дело, но не стоит получать от этого такое удовольствие. И, тем не менее, я предпочел бы сражаться вместе с тобой, чем против тебя.~ */
  IF ~~ THEN EXTERN ~SHARTD~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #3371 /* ~Уверен в этом. Что ж, перейдем к делу. Меня зовут Йеслик, и я обладаю силой, которую Клангеддин посчитал нужным даровать мне. Надеюсь, я смогу быть полезным для общего дела.~ */
  IF ~~ THEN EXTERN ~TIAXD~ 0
END
