// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : JENKAL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~JENKAL~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18243 /* ~Что, во имя Девяти Кругов Ада, ты делаешь в моей норе?! Не знаю, почему ты здесь, но все твои представления о гостеприимстве полуросликов ко мне не относятся. Когда в мой дом вламываются незваные гости, я их убиваю.~ */
  IF ~~ THEN REPLY #18244 /* ~Ты довольно вредный для полурослика. Можешь продолжать свою напыщенную речь, а я пойду своей дорогой.~ */ GOTO 1
  IF ~~ THEN REPLY #18246 /* ~ТЫ! Убьешь меня? Не смеши меня, недомерок.~ */ GOTO 2
  IF ~~ THEN REPLY #18247 /* ~В твоей маленькой норе воняет кобольдами. Интересно, с чего бы это? Мне казалось, полурослики ненавидят кобольдов.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18248 /* ~Думаю, тебе не совсем понятно. Единственное, что ты сделаешь прямо сейчас, так это умрешь.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18249 /* ~Ну всё, тебе конец. Никто не смеет называть меня недомерком.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #18250 /* ~О, нет. Меня раскрыли. Да, это я впустил кобольдов в нашу чудную маленькую деревню. Жаль только, что ты умрешь, так и не успев никому рассказать об этом.~ */
  IF ~~ THEN DO ~SetGlobal("jenkal_letting_in_kobolds","GLOBAL",1)
Enemy()
~ EXIT
END
