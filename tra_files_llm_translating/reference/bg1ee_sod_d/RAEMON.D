// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : RAEMON.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~RAEMON~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #20140 /* ~Мне плевать, кто ты, никто не может войти в палатку Тазока под страхом смерти.~ */
  IF ~~ THEN REPLY #20142 /* ~Тогда нападай, я не собираюсь уходить отсюда.~ */ GOTO 2
  IF ~~ THEN REPLY #20143 /* ~Я здесь по указанию самого Тазока. Он велел взять его бумаги и документы и доставить их ему как можно скорее.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #20146 /* ~Не утруждай меня своим ничтожным враньем, <CHARNAME>. Как и Эндер Сай, ты больше не встанешь на пути у Железного Трона.~ */
  IF ~~ THEN DO ~ActionOverride("HAKT",Enemy())
ActionOverride("BRITIK",Enemy())
ActionOverride("VENKT",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #20194 /* ~Сдохни, мелкая личинка!~ */
  IF ~~ THEN DO ~ActionOverride("HAKT",Enemy())
ActionOverride("BRITIK",Enemy())
ActionOverride("VENKT",Enemy())
Enemy()
~ EXIT
END
