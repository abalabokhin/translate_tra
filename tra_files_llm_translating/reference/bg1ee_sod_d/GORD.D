// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : GORD.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~GORD~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18579 /* ~Хм, еще искате<SONDAUGHTER> приключений, да? На твоем месте я бы убрался отсюда, пока еще есть возможность. Я слышал ужасные истории о тех, кто глубоко спускается в шахты.~ */
  IF ~~ THEN REPLY #18580 /* ~Почему? Что ты слышал?~ */ GOTO 1
  IF ~~ THEN REPLY #18581 /* ~О, со мной всё будет в порядке, но спасибо за предупреждение.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18582 /* ~Ну, мой приятель Руффи едва спас свою шкуру. Какие-то мелкие демоны выпрыгнули прямо из самих стен и погнались за ним. Он был бы уже на том свете, если бы не подоспели стражники. А так, погибли стражники. Старина Руффи где-то тут поблизости. Спроси его, что он видел, и он тебе расскажет.~ */
  IF ~~ THEN DO ~EscapeArea()
~ UNSOLVED_JOURNAL #26922 /* ~Исследование шахт Нашкеля
Шахтеры поговаривают о каких-то злых существах на нижних уровнях шахт.~ */ EXIT
  IF ~  GlobalGT("CHAPTER","GLOBAL",2)
~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18583 /* ~Хм. Если собираешься пойти туда и встретить свою смерть, меня это не касается.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
