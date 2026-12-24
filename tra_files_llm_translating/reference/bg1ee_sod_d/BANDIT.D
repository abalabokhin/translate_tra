// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BANDIT.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BANDIT~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 5 even though they appear after this state */
~  RandomNum(5,1)
~ THEN BEGIN 0 // from:
  SAY #1917 /* ~Долбаные Вызывающие Дрожь! Не работай мы на одного босса, я бы этих мразей укокошил за те монеты, которые позвякивают у них в карманах!~ [GENMG10] */
  IF ~~ THEN JOURNAL #26859 /* ~Тазок и бандиты
Похоже, что бандиты, известные как «Вызывающие Дрожь» не ладят с группой бандитов под названием «Черные Когти».~ */ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 5 even though they appear after this state */
~  RandomNum(5,2)
~ THEN BEGIN 1 // from:
  SAY #1918 /* ~Будь осторожнее! Этого Арденора окружает странная магия. Ни у одного хобгоблина я еще такого не видел!~ [GENMG12] */
  IF ~~ THEN JOURNAL #26860 /* ~Тазок и бандиты
Говорят, что хобгоблина по имени Арденор Краш окружает странная магия.~ */ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 5 even though they appear after this state */
~  RandomNum(5,3)
~ THEN BEGIN 2 // from:
  SAY #1919 /* ~Откуда этот Тазок получает приказы для Черных Когтей?! Насколько я слышал, он у нас не самый главный босс!~ [BANDT02] */
  IF ~~ THEN JOURNAL #26861 /* ~Тазок и бандиты
Хотя Тазок и является главарем бандитов, до меня дошли слухи, что над ним есть еще как минимум один начальник.~ */ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 5 even though they appear after this state */
~  RandomNum(5,4)
~ THEN BEGIN 3 // from:
  SAY #1920 /* ~Завали пасть, тупица! Тазок работает на Зентарим, а они вездесущи! Зачем, как ты думаешь, они притащили нас из Ириаэбора? Подбирают под себя Побережье Меча, и местных это явно не радует.~ [BANDT03] */
  IF ~~ THEN JOURNAL #26862 /* ~Тазок и бандиты
До меня дошли слухи, что Тазок получает приказы от Зентарима. Хотя у меня нет в этом уверенности.~ */ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 5 even though they appear after this state */
~  RandomNum(5,5)
~ THEN BEGIN 4 // from:
  SAY #1922 /* ~На что пялишься?! Отвали!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #6825 /* ~Я бандит, работаю на Черных Когтей. Говорят, что нам платят зентийцы. Хотя, должен сказать, те парни, что приходят и отдают приказы, на зентийцев совсем не похожи.~ */
  IF ~~ THEN JOURNAL #26857 /* ~Тазок и бандиты
Рядовые наемники Черных Когтей считают, что их нанял Зентарим, чтобы устраивать беспорядки вдоль Прибрежного Пути.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #8930 /* ~Я ни капли не доверяю тебе!~ */
  IF ~~ THEN EXIT
END
