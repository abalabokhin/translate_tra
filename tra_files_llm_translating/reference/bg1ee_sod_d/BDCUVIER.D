// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCUVIER.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCUVIER~

IF ~  Global("bd_battle","global",22)
~ THEN BEGIN 0 // from:
  SAY #60396 /* ~Сразите врагов Каэлар! И пусть их поглотит сила, которой владеем мы, служители Сияющей Леди!~ */
  IF ~~ THEN REPLY #60397 /* ~Ты следуешь за ложным пророком, маг! Отрекись от Каэлар и её безумия, пока ещё не слишком поздно!~ */ GOTO 1
  IF ~  Global("bd_battle_team3","global",23)
~ THEN REPLY #60398 /* ~Аузиэль, давай! Атакуй из теней и похорони этих фанатиков!~ */ GOTO 2
  IF ~  Global("bd_battle_team1","global",23)
~ THEN REPLY #60399 /* ~Гаррус! В атаку! Не жалей стрел на этих сумасшедших фанатиков!~ */ GOTO 3
  IF ~  Global("bd_battle_team4","global",23)
~ THEN REPLY #60400 /* ~Мордаус! Покажи этим фанатикам силу тех, кто служит Побережью Меча! Боевые маги, в атаку!~ */ GOTO 4
  IF ~  Global("bd_battle_team2","global",23)
~ THEN REPLY #60401 /* ~Я не боюсь Сияющей Леди, а эти убийцы волшебников не боятся тебя! Стайсич, убей этих фанатиков!~ */ EXTERN ~BDSTYSIC~ 2
  IF ~  Global("bd_battle_team5","global",23)
~ THEN REPLY #69171 /* ~Дипвейн! Покажи слугам Сияющей Леди сияние Тайного Света Думатойна!~ */ EXTERN ~BDDEEP~ 4
  IF ~  Global("bd_battle_team6","global",23)
~ THEN REPLY #69172 /* ~Хочешь увидеть настоящую силу, слуга Каэлар? Да будет так. Приспешники Колдхерта, покажите силу этим шутам.~ */ GOTO 1
  IF ~  !IsValidForPartyDialogue("glint")
~ THEN REPLY #60402 /* ~Ой, кажется, твоя сила не желает поглощать меня. Придётся мне её проучить.~ */ GOTO 1
  IF ~  IsValidForPartyDialogue("glint")
~ THEN REPLY #60402 /* ~Ой, кажется, твоя сила не желает поглощать меня. Придётся мне её проучить.~ */ EXTERN ~BDGLINTJ~ 101
  IF ~~ THEN REPLY #60403 /* ~Сюда, глупцы! Почувствуйте мощь, которой владеет дитя Бога!~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.6 0.7 0.9
  SAY #60404 /* ~Во имя Каэлар, уничтожить неверных!~ */
  IF ~~ THEN EXIT
  IF ~  Global("bd_battle_team3","global",23)
~ THEN DO ~DisplayStringHead(Myself,60407)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #60406 /* ~Атаковать из теней? Что за чушь?~ */
  IF ~~ THEN DO ~DisplayStringHead(Myself,60407)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #60408 /* ~Стрелы! Да нас даже молнии не остановят, а вы пытаетесь ранить нас стрелами? Вашей первой ошибкой было восстать против Каэлар, а только что вы совершили вторую и последнюю!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #60409 /* ~Магия против магии, заклинание за заклинание... Каэлар нельзя остановить, так же, как и её верных последователей! Убейте их всех!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #60411 /* ~Убийцы! Будьте на чеку, эти фанатики послали против нас убийц волшебников!~ */
  IF ~~ THEN EXIT
END
