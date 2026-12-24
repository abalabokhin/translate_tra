// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NEGOBB01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NEGOBB01~

IF ~  Global("NEGOBBO1_TOUR","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #28133 /* ~Король Рогдок! Сообщите королю Рогдоку, что пришлые собираются захватить Баргривьека! Защищать Баргривьека!~ [NEG1] */
  IF ~~ THEN REPLY #28134 /* ~Секундочку. Кто такой этот Баргривьек?~ */ DO ~SetGlobal("NEGOBBO1_TOUR","GLOBAL",1)
~ EXTERN ~NEGOBB02~ 0
  IF ~~ THEN REPLY #28135 /* ~На самом деле, я здесь, чтобы увидеть Рогдока.~ */ DO ~SetGlobal("NEGOBBO1_TOUR","GLOBAL",1)
~ EXTERN ~NEGOBB02~ 3
  IF ~~ THEN REPLY #28136 /* ~Вы даже себя защитить не сможете, гоблинское отродье. Умрите!~ */ DO ~SetGlobal("NEGOBBO1_TOUR","GLOBAL",1)
Shout(911)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #28137 /* ~Нет, не так. Правильно... кооров-пер... коров-опер...~ [NEG3] */
  IF ~~ THEN REPLY #28138 /* ~Кооперирования?~ */ GOTO 2
  IF ~~ THEN REPLY #28139 /* ~Коровьих лепешек?~ */ EXTERN ~NEGOBB02~ 1
  IF ~  InParty("ELDOTH")
~ THEN REPLY #28140 /* ~Коровьих опер? Серьезно?~ */ EXTERN ~ELDOTJ~ 16
  IF ~  !InParty("ELDOTH")
~ THEN REPLY #28140 /* ~Коровьих опер? Серьезно?~ */ EXTERN ~NEGOBB02~ 1
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #28141 /* ~Кооперирование! Точно. Наши места обитания и единство, всё это во власти Баргривьека.~ [NEG5] */
  IF ~~ THEN REPLY #28142 /* ~В таком случае мне действительно надо повидать Баргривьека. Я здесь, чтобы обсудить наше кооперирование. И ваши места обитания. И всё такое прочее.~ */ EXTERN ~NEGOBB02~ 2
  IF ~~ THEN REPLY #28143 /* ~Вы без труда произносите «Баргривьек», но почему при слове «кооперирование» у вас заплетается язык? Дайте-ка я лучше поговорю с вашим боссом.~ */ EXTERN ~NEGOBB02~ 2
  IF ~~ THEN REPLY #28144 /* ~Кооперирование, сотрудничество — это не для меня. Мне гораздо легче просто убить вас.~ */ DO ~Shout(911)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #28145 /* ~Баргривьек не просто жалостливый. Он самый жалостливый бог из всех остальных! Он позвал нас сюда жить на этой свободной земле, безопасной от враждебных племен. Кроме племени Рогдока. Но Рогдок теперь король, поэтому мы одно племя.~ [NEG7] */
  IF ~~ THEN REPLY #28146 /* ~Хорошо, отведите меня к Рогдоку.~ */ EXTERN ~NEGOBB02~ 3
  IF ~~ THEN REPLY #28147 /* ~Зачем я вообще трачу время на разговоры с вами? Говорите, где найти этого Рогдока.~ */ EXTERN ~NEGOBB02~ 3
  IF ~~ THEN REPLY #28148 /* ~Очередной недоросток? Ненавижу недоростков! Умрите, недоростки!~ */ DO ~Shout(911)
Enemy()
~ EXIT
END

IF ~  Global("NEGOBBO1_TOUR","GLOBAL",0)
~ THEN BEGIN 4 // from:
  SAY #31435 /* ~Давай, проходи! Не загораживай обзор!~ */
  IF ~~ THEN EXIT
END
