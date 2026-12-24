// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : HALFGU.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~HALFGU~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 6 even though they appear after this state */
~  RandomNum(6,1)
~ THEN BEGIN 0 // from:
  SAY #390 /* ~Фаервайн был эльфийским торговым городом, разрушенным в глупом поединке этак лет двести с лишним назад. Спроси у обломков, волнует ли их, кто вышел победителем.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27116 /* ~Руины Фаервайна
Мост Фаервайна — это всё, что осталось от эльфийского торгового города, разрушенного более двухсот лет назад.~ */ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 6 even though they appear after this state */
~  RandomNum(6,2)
~ THEN BEGIN 1 // from:
  SAY #391 /* ~Это твой нос, и если уж тебе так хочется сунуть его в эти подземелья, то оторвут его именно тебе.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 6 even though they appear after this state */
~  RandomNum(6,3)
~ THEN BEGIN 2 // from:
  SAY #392 /* ~Множество рослых воинов прошло через Галликин, и все они задавали один и тот же вопрос. И вот ответ, который они всегда получали: «Никто, ростом с полурослика, не знает, где может быть ключ к замку от камеры!»~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 6 even though they appear after this state */
~  RandomNum(6,4)
~ THEN BEGIN 3 // from:
  SAY #393 /* ~Да, мы решили оставить в покое эти руины. Кто глупее? Тот, кто просто сидит в своем старом кресле и греется в лучах солнца, или тот, кто трудится не покладая рук ради нового кресла, в котором он когда-нибудь сможет сидеть?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 6 even though they appear after this state */
~  RandomNum(6,5)
~ THEN BEGIN 4 // from:
  SAY #394 /* ~Возможно, за пределами нашего любимого Галликина и находятся огромные богатства, но Даллиллия, наша кормилица, дает всё, что нам нужно. Зачем нам что-то еще?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 /* Triggers after states #: 6 even though they appear after this state */
~  RandomNum(6,6)
~ THEN BEGIN 5 // from:
  SAY #395 /* ~Мы уже убивали кобольдов раньше, но в руинах Фаервайна они кажутся более организованными. На них это совсем не похоже. Хотя они по-прежнему воняют как кобольды.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27117 /* ~Руины Фаервайна
В руинах Фаервайна водятся кобольды, но они кажутся более организованными, чем свойственно их расе.~ */ EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 6 // from:
  SAY #7825 /* ~Не слишком многое могу я рассказать тебе, <GIRLBOY>. Большую часть дня я провожу на крыльце, затягиваясь из своей старой трубки. Не хочешь присоединиться ко мне?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #9300 /* ~Не сочти за грубость, но тебе лучше убраться немедленно.~ */
  IF ~~ THEN EXIT
END
