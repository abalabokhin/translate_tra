// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : GALTOK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~GALTOK~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18652 /* ~Эй... постой... пожалуйста, подожди. Мне нужна твоя помощь, они гонятся за мной. Они уже скоро будут здесь.~ */
  IF ~~ THEN REPLY #18653 /* ~Успокойся. Расскажи, что происходит, и посмотрим, чем я смогу помочь тебе.~ */ GOTO 2
  IF ~~ THEN REPLY #18655 /* ~Убирайся отсюда, гном. Только тебя мне сейчас не хватало.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #18656 /* ~Никто мне не поможет. *всхлипывает*~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #18657 /* ~Это кобольды, их десятки! Они схватили меня и обобрали до нитки. А потом эти грязные бесы пытали меня с одной лишь целью, услышать мои крики, но я сбежал. Они скоро будут здесь. Нам надо бежать, убираться отсюда.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #18658 /* ~О, нет, слишком поздно. Они уже здесь!~ */
  IF ~~ THEN DO ~CreateCreature("KOBOLD",[3284.2631],S)
CreateCreature("KOBOLD",[3284.2631],S)
CreateCreature("KOBOLD",[3284.2631],S)
CreateCreature("KOBOLD",[3284.2631],S)
EscapeArea()
~ EXIT
END
