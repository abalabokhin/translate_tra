// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : JASE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~JASE~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18066 /* ~Не подходи ближе, не то я позову маму, и она тебя выпорет!~ */
  IF ~~ THEN REPLY #18067 /* ~Расслабься, малыш, я не хочу причинять тебе вреда.~ */ GOTO 1
  IF ~~ THEN REPLY #18068 /* ~Эй, вали отсюда, малыш. У меня нет времени на твое нытье.~ */ GOTO 2
  IF ~~ THEN REPLY #18069 /* ~Как скажешь. Мне не хотелось пугать тебя.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18070 /* ~Ну, конечно! То же самое говорили и бандиты, а потом они взяли и напали на караван, который только что тут проходил. Они все врали, наверное, так же, как и ты. Проваливай!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18071 /* ~Тупица. Будь мой приятель Альберт здесь, он бы вывернул тебя наизнанку или еще чего похуже. Его мама разрешает ему ходить, куда он захочет, потому что он крутой. Он задал бы тебе хорошую трепку!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #18072 /* ~Может, ты и не сволочь, но это ничего не значит! Те бандиты тоже не казались мерзавцами, пока не напали на старика Брилла. Дурацкие бандиты и их дурацкое железо. Отстань от меня!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
