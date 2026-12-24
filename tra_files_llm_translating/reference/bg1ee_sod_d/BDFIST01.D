// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFIST01.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFIST01~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #55901 /* ~Всё в порядке, <PRO_SIRMAAM>?~ */
  IF ~~ THEN REPLY #55902 /* ~Вполне. Глупо жаловаться в таких обстоятельствах.~ */ GOTO 1
  IF ~~ THEN REPLY #55903 /* ~Я проснулся из-за убийц в моей комнате, а моя подруга может не пережить ночь. Ты как думаешь?~ */ GOTO 1
  IF ~  Global("BD_SHUTUP_1","BD0103",0)
~ THEN REPLY #55904 /* ~Будет, если идиот охранник перестанет задавать мне идиотские вопросы.~ */ DO ~SetGlobal("BD_SHUTUP_1","BD0103",1)
~ GOTO 2
  IF ~  Global("BD_SHUTUP_1","BD0103",1)
~ THEN REPLY #55905 /* ~Не разговаривай со мной больше. Никогда.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 2.1 5.0
  SAY #55906 /* ~Тёмные обстоятельства, да. Кто бы ни стоял за этой атакой, их жизнь не будет стоить ломаного гроша, когда Великий Герцог Белт их найдёт.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.2
  SAY #55907 /* ~Который из охранников, <PRO_SIRMAAM>? Я поговорю с ним.~ */
  IF ~~ THEN REPLY #55908 /* ~Спасибо, но это не требуется. Прости.~ */ GOTO 4
  IF ~~ THEN REPLY #55909 /* ~Извини. Дурацкая шутка.~ */ GOTO 1
  IF ~  Global("BD_SHUTUP_2","BD0103",0)
~ THEN REPLY #55910 /* ~Они снаружи дворца, прямо перед проезжающей каретой. Лучше иди и быстрее найди их.~ */ DO ~SetGlobal("BD_SHUTUP_2","BD0103",1)
~ GOTO 5
  IF ~  Global("BD_SHUTUP_2","BD0103",1)
~ THEN REPLY #55911 /* ~Просто заткнись.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 0.3 2.3
  SAY #55912 /* ~Вы правы, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0
  SAY #55913 /* ~Конечно, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.2
  SAY #55914 /* ~Простите, <PRO_SIRMAAM>. Мой командир с меня голову снимет, если я сейчас покину дворец.~ */
  IF ~~ THEN GOTO 1
END
