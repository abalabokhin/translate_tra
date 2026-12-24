// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDQUAYLJ.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDQUAYLJ~

IF ~~ THEN BEGIN 0 // from:
  SAY #57707 /* ~Ну, это определённо заняло тебя надолго. Я полагаю, ты хочешь пересмотреть план ЕЩЁ раз.~ */
  IF ~~ THEN EXTERN ~BDFF1000~ 14
END

IF ~~ THEN BEGIN 1 // from:
  SAY #57788 /* ~Это возможно, потому что это был не ребёнок. Это был доппельгангер, с кем мы встретились несколько минут назад, ЯВНО.~ */
  IF ~~ THEN EXTERN ~BDFF1000~ 24
END

IF ~~ THEN BEGIN 2 // from:
  SAY #57789 /* ~Есть способ, очевидный способ для любого, кто немного подумает. Ясно, что этот «ребенок», с которым мы столкнулись несколько минут назад, был доппельгангером. Клянусь, ты глупеешь с каждой секундой.~ */
  IF ~~ THEN EXTERN ~BDFF1000~ 24
END

IF ~~ THEN BEGIN 3 // from:
  SAY #57793 /* ~Я с тобой, горшок. Этот котелок в самом деле довольно чёрный.~ */
  IF ~~ THEN EXTERN ~BDKORLAS~ 20
END
