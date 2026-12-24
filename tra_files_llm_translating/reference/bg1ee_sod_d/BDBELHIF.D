// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDBELHIF.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDBELHIF~

IF ~  GlobalLT("bd_plot","global",565)
GlobalLT("bd_thrix_plot","global",10)
~ THEN BEGIN 0 // from:
  SAY #39113 /* ~Что это? Отпрыск Баала?.. Проклятие! Я сдеру шкуру с Трикса за это!~ [BD39113] */
  IF ~~ THEN REPLY #39114 /* ~Что тут происходит, Каэлар? Кто этот Аун? Что он имеет общего с твоим крестовым походом?~ */ DO ~SetGlobal("bd_plot","global",565)
~ EXTERN ~BDCAELAR~ 58
  IF ~  GlobalGT("bd_thrix_plot","global",4)
~ THEN REPLY #39115 /* ~Он очень коварный хитрец. Впрочем, он дьявол и его имя Трикс Осквернитель. А чего ты ожидал?~ */ DO ~SetGlobal("bd_plot","global",565)
~ GOTO 9
  IF ~~ THEN REPLY #39116 /* ~Осквернитель — последний, кто тебя должен волновать, демон.~ */ DO ~SetGlobal("bd_plot","global",565)
~ GOTO 10
END

IF ~  GlobalLT("bd_plot","global",565)
GlobalGT("bd_thrix_plot","global",9)
~ THEN BEGIN 1 // from:
  SAY #39117 /* ~А, дитя Баала. Прошу, прошу! Ты как раз успеешь стать свидетелем падения Каэлар Аргент.~ [BD39117] */
  IF ~~ THEN REPLY #39118 /* ~Что тут происходит, Каэлар?~ */ DO ~SetGlobal("bd_plot","global",565)
~ EXTERN ~BDCAELAR~ 58
  IF ~~ THEN REPLY #39119 /* ~Не так давно я бы с удовольствием посмотрел<PRO_HIMHER>, как унизят Сияющую Леди, но теперь, я не уверен<PRO_HIMHER>.~ */ DO ~SetGlobal("bd_plot","global",565)
~ EXTERN ~BDHEPHER~ 17
  IF ~~ THEN REPLY #39120 /* ~Давай поглядим.~ */ DO ~SetGlobal("bd_plot","global",565)
~ EXTERN ~BDCAELAR~ 58
END

IF ~~ THEN BEGIN 2 // from: 3.0
  SAY #39129 /* ~Так долго я был заперт здесь, отрезанный от Материального Плана. И вот, это дитя добровольно и слепо приходит прямо ко мне. Не простая смертная, а аазимар и в добавок Аргент. Она моя, вся моя.~ [BD39129] */
  IF ~~ THEN REPLY #39130 /* ~Я не знаю, какая ложь привела сюда Каэлар, Белхифет, и мне всё равно. Зло, прячущееся за освободительным походом, раскрылось, и ты заплатишь за страдания Побережья Меча!~ */ EXTERN ~BDHEPHER~ 22
  IF ~~ THEN REPLY #39131 /* ~Если она была твоей, то почему сражается против тебя сейчас?~ */ EXTERN ~BDAUN~ 0
  IF ~~ THEN REPLY #39133 /* ~Тогда забирай ее. Потуши свет Сияющей Леди навсегда. Я и слезинки не пророню из-за нее.~ */ EXTERN ~BDCAELAR~ 61
END

IF ~~ THEN BEGIN 3 // from:
  SAY #39137 /* ~Но ты не смогла. Никто не смог бы. И в глубине души ты понимаешь это.~ [BD39137] */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 4 // from:
  SAY #39146 /* ~И теперь у меня есть дитя Баала, которое пополнит мою коллекцию. Ты, Аун Аргент, Каэлар — все будут частью моего паноптикума душ.~ [BD39146] */
  IF ~~ THEN EXTERN ~BDCAELAR~ 61
END

IF ~~ THEN BEGIN 5 // from:
  SAY #39151 /* ~Ты будешь служить мне, Каэлар Аргент? Ты станешь черным стражем на службе у Белхифета?~ [BD39151] */
  IF ~~ THEN REPLY #39152 /* ~Нет, Каэлар, ты не можешь до такой степени опуститься! Сражайся со мной. Смерть Белхифета будет первым камнем заложенным на пути к твоему искуплению.~ */ EXTERN ~BDCAELAR~ 62
  IF ~~ THEN REPLY #39153 /* ~Она итак достаточно для тебя послужила...~ */ EXTERN ~BDCAELAR~ 64
  IF ~~ THEN REPLY #39154 /* ~Черный страж или нет, ее судьба была предрешена в тот момент, когда ее приспешники подняли оружие против меня.~ */ EXTERN ~BDCAELAR~ 64
END

IF ~~ THEN BEGIN 6 // from:
  SAY #39162 /* ~Ценно заполучить отпрыска Баала, и я не упущу его добровольно. Ты, Аун Аргент, и Каэлар — все будут частью моего паноптикума душ.~ [BD39162] */
  IF ~~ THEN EXTERN ~BDCAELAR~ 61
END

IF ~~ THEN BEGIN 7 // from:
  SAY #39166 /* ~Аргент станет моей черной стражницей... Хорошо, Каэлар. Я сделаю, как ты просишь, а затем ты будешь вечно выполнять мои приказания.~ [BD39166] */
  IF ~~ THEN DO ~StartCutSceneMode()
AddJournalEntry(59849,QUEST)
SetGlobal("bd_caelar_fate","global",1)
StartCutSceneEx("bdcut57a",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #39168 /* ~А теперь, Каэлар, моя слуга, докажи мне свою верность. Приведи мне отпрыска Баала.~ [BD39168] */
  IF ~~ THEN EXTERN ~BDCAELAR~ 66
END

IF ~~ THEN BEGIN 9 // from: 0.1
  SAY #39170 /* ~Я разберусь с этим загадывающим загадки негодяем после того, как ты присоединишься к аасимару и к ее дяде в моем паноптикуме душ.~ [BD39170] */
  IF ~~ THEN EXTERN ~BDCAELAR~ 61
END

IF ~~ THEN BEGIN 10 // from: 0.2
  SAY #39171 /* ~Ты считаешь, что боюсь тебя? Каэлар? Ее дядю? Нет, маленький отпрыск Баала, никто из вас меня нисколько не волнует. Но ты прекрасно дополнишь мой паноптикум душ.~ [BD39171] */
  IF ~~ THEN EXTERN ~BDCAELAR~ 61
END
