// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDZARE.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDZARE~

IF ~  GlobalLT("bd_plot","global",400)
~ THEN BEGIN 0 // from:
  SAY #49112 /* ~Прости, я думал о... ну, ничего важного. Мне стоит вернуться к работе.~ */
  IF ~  Global("bd_deneld_plot","bd4000",2)
Global("bd_deneld_zare","bd4000",0)
~ THEN REPLY #49113 /* ~Мне хотелось бы знать, о чём ты думал.~ */ GOTO 2
  IF ~~ THEN REPLY #49114 /* ~Тогда пока.~ */ GOTO 1
  IF ~~ THEN REPLY #49115 /* ~Да, тебе стоит.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1 0.2
  SAY #49116 /* ~Пусть свет Сияющей Леди всегда ведёт тебя.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #49117 /* ~Не пойми меня неправильно, но... я думал о Каэлар.~ */
  IF ~~ THEN REPLY #49118 /* ~Это вполне понятно. Она наш лидер.~ */ GOTO 5
  IF ~  IsValidForPartyDialogue("safana")
~ THEN REPLY #49119 /* ~Она привлекательная женщина.~ */ EXTERN ~BDSAFANJ~ 214
  IF ~  !IsValidForPartyDialogue("safana")
~ THEN REPLY #49119 /* ~Она привлекательная женщина.~ */ GOTO 3
  IF ~  IsValidForPartyDialogue("khalid")
~ THEN REPLY #49120 /* ~Тебе стоит больше думать о битве.~ */ EXTERN ~BDKHALIJ~ 86
  IF ~  !IsValidForPartyDialogue("khalid")
~ THEN REPLY #49120 /* ~Тебе стоит больше думать о битве.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.2
  SAY #49123 /* ~Нет! Это совсем не то, что я имею в виду.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 2.4
  SAY #49124 /* ~Я понимаю, понимаю. Тем не менее, она такая завораживающая.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 2.0 3.0 4.0
  SAY #49126 /* ~Когда Каэлар говорила в моей деревне, каждое слово, которое она произнесла, похоже... запечатлелось в моём сердце. Это было похоже на то, что я слушал весника абсолютной правды. Следовать за ней было лёгким решением - это было НЕОБХОДИМО.~ */
  IF ~~ THEN REPLY #49127 /* ~Конечно, она одарённый оратор.~ */ GOTO 7
  IF ~~ THEN REPLY #49128 /* ~А сейчас? Ты всё ещё веришь в то, что она говорит?~ */ GOTO 6
  IF ~~ THEN REPLY #49129 /* ~Талантливые лидеры всегда привлекают талантливых последователей.~ */ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 5.1
  SAY #49130 /* ~Каэлар никогда бы не стала врать, я в этом уверен.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 5.0 5.2 6.0
  SAY #49131 /* ~Она сияет, как утренняя звезда. Если бы кто-нибудь другой пришёл в мой город, я бы не присоединился к Освободительному походу. Но я буду следовать за Сияющей Леди повсюду.~ */
  IF ~~ THEN REPLY #49132 /* ~Я понимаю. Спасибо, что поговорил со мной.~ */ GOTO 8
  IF ~~ THEN REPLY #49133 /* ~Это жутко. Ты понимаешь это, да? Жутко.~ */ GOTO 8
  IF ~~ THEN REPLY #49134 /* ~По-видимому, прямо в Девять Адов.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0 7.1 7.2
  SAY #49135 /* ~Извини, я не расслышал. Я был сосредоточен на другом. Сейчас пришло время тренировок, но я могу поговорить с тобой позже.~ */
  IF ~~ THEN DO ~SetGlobal("bd_deneld_zare","bd4000",1)
~ UNSOLVED_JOURNAL #58811 /* ~Понимание Освободительного похода

После того, как я поговорю с несколькими людьми в лагере об Освободительном походе, я могу вернуться к офицеру по морали Денелду.

Я поговорил с новым рекрутом по имени Зэйр. Он предан Каэлар и готов исполнить всё, что она скажет. Я начинаю понимать, почему он и другие готовы последовать за Каэлар в ад.~ */ EXIT
END
