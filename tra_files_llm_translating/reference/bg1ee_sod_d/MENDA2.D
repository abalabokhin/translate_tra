// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MENDA2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MENDA2~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #20875 /* ~Всё готово, <BROTHERSISTER>. Я плачу за судно и даю тебе копию морских карт.~ */
  IF ~~ THEN DO ~GiveItem("misc1c",Player1)
SetGlobal("TalkedToMendas","GLOBAL",4)
~ UNSOLVED_JOURNAL #27262 /* ~Ученый-затворник
Мендас сделал копии морских карт и нанял для меня судно. Он будет ждать моего прибытия у пристани Бороды Улгота.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #20876 /* ~Судно для тебя оплачено. Провизия и вода для путешествия на нём есть. Всё готово. Отплываешь сейчас?~ */
  IF ~~ THEN REPLY #20877 /* ~Мне нужно еще время, чтобы подготовиться. Наберись терпения.~ */ GOTO 2
  IF ~~ THEN REPLY #20878 /* ~Отплываю немедленно.~ */ GOTO 3
  IF ~  ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN REPLY #20879 /* ~Думаю, всё же мне не следует отправляться в эту несущественную экспедицию. Извини.~ */ GOTO 4
  IF ~  ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN REPLY #20880 /* ~Катись в Бездну со своим дурацким заданием!~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 1.0 7.1
  SAY #20888 /* ~Когда подготовишься, найдешь меня здесь.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1 4.1 6.0 7.0
  SAY #20889 /* ~Отлично, <BROTHERSISTER>. Пусть боги позаботятся о том, чтобы твое путешествие было скорым. Буду ждать твоего возвращения в своем доме здесь, в Бороде Улгота. Удачного пути!~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("ISLON")
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #20890 /* ~Похоже, денег маловато. Могу предложить тебе еще 3000 золотых, искате<SONDAUGHTER> приключений.~ */
  IF ~~ THEN REPLY #20894 /* ~Извини. Меня это не интересует.~ */ GOTO 5
  IF ~~ THEN REPLY #20895 /* ~Да, эта сумма меня вполне устроит, спасибо. Я отправляюсь.~ */ DO ~GiveGoldForce(3000)
~ GOTO 3
  IF ~~ THEN REPLY #20896 /* ~Ты почти убедил меня.~ */ GOTO 5
  IF ~~ THEN REPLY #20897 /* ~Путешествие будет очень трудным. Предложи еще чуть больше и можешь считать, что мы договорились.~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 1.3 4.0 4.2 6.1 7.2
  SAY #20891 /* ~Пожалуйста, подумай об этом еще раз, <BROTHERSISTER>. Это очень важное задание. Буду ждать здесь, если вдруг ты передумаешь.~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToMendas","GLOBAL",4)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.3
  SAY #20892 /* ~Тогда, 4000 золотых. Больше предложить не могу.~ */
  IF ~~ THEN REPLY #22153 /* ~В таком случае, принимается. С твоего позволения, я отправляюсь в путешествие.~ */ DO ~GiveGoldForce(4000)
~ GOTO 3
  IF ~~ THEN REPLY #22154 /* ~Довольно. Доброго дня.~ */ GOTO 5
END

IF ~  Global("TalkedToMendas","GLOBAL",4)
~ THEN BEGIN 7 // from:
  SAY #20893 /* ~Собираешься отправиться в путь прямо сейчас?~ */
  IF ~~ THEN REPLY #20898 /* ~У меня всё готово к отправлению.~ */ GOTO 3
  IF ~~ THEN REPLY #20899 /* ~Не прямо сейчас. Мне нужно еще немного времени.~ */ GOTO 2
  IF ~~ THEN REPLY #20900 /* ~Меня больше не интересует это путешествие.~ */ GOTO 5
  IF ~~ THEN REPLY #20902 /* ~~ */ EXIT
END
