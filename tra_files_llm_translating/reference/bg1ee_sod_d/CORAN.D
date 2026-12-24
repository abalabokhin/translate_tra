// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : CORAN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~CORAN~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 12 even though they appear after this state */
~  Global("DXCoran","GLOBAL",0)
ReactionGT(LastTalkedToBy(Myself),NEUTRAL_UPPER)
~ THEN BEGIN 0 // from:
  SAY #896 /* ~Какое облегчение встретить в этом лесу кого-то еще. Меня зовут Коран, я вор и лучник! Я слишком долго блуждал один по этим диким местам. Я бы не прочь вернуться в город, но сначала мне нужно заполучить свой трофей. Я могу и с тобой поделиться наградой, если это ускорит охоту. Хочешь узнать подробности?~ */
  IF ~~ THEN REPLY #905 /* ~Да, расскажи мне подробнее.~ */ GOTO 4
  IF ~~ THEN REPLY #906 /* ~Нет, уходи.~ */ GOTO 3
END

IF WEIGHT #2 /* Triggers after states #: 12 even though they appear after this state */
~  Global("DXCoran","GLOBAL",0)
ReactionLT(LastTalkedToBy(Myself),FRIENDLY_LOWER)
ReactionGT(LastTalkedToBy(Myself),HOSTILE_UPPER)
~ THEN BEGIN 1 // from:
  SAY #897 /* ~Извини, если напугал тебя, но я всегда веду себя осторожно, когда приближаюсь к незнакомцам. Я Коран, охотник и лучник. Ты случайно не хочешь подзаработать немного денег? Если да, я тот, кто может помочь тебе в этом.~ */
  IF ~~ THEN REPLY #907 /* ~Да, расскажи мне подробнее.~ */ GOTO 4
  IF ~~ THEN REPLY #908 /* ~У меня сейчас нет времени на это.~ */ GOTO 3
END

IF WEIGHT #3 /* Triggers after states #: 12 even though they appear after this state */
~  ReactionLT(LastTalkedToBy(Myself),NEUTRAL_LOWER)
~ THEN BEGIN 2 // from:
  SAY #898 /* ~Извини, если покажусь грубым, но у меня нет времени на скучную болтовню.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.1 1.1
  SAY #899 /* ~Без проблем, однако, ты отказываешься от неплохого приключения.~ */
  IF ~~ THEN DO ~SetGlobal("DXCoran","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.0 1.0 7.1
  SAY #900 /* ~Отлично, я рад, что тебе хватило ума не упустить отличную возможность, когда она сама стучится к тебе. Дело в следующем, мэр Берегоста нанял меня, чтобы выследить огромного крылатого дракона, который свирепствует на караванных маршрутах. За голову дракона мэр предложил 2000 золотых. А теперь, прежде чем ты струсишь, позволь развеять твои страхи. Во всех описаниях этого существа, упоминался его смертоносный колючий хвост. Из того, что мне известно о драконах, у них нет на хвосте шипов, это является отличительной чертой лишь виверн. Так что нам нужно лишь найти гнездо этой виверны и убить ее. Единственное, о чём следует беспокоиться, не пригласила ли она подруг на обед! Что решишь, согласишься или нет?~ */
  IF ~  Dead("CORWYVRN")
~ THEN REPLY #32883 /* ~Не так давно мне уже довелось расчистить гнездо виверны. Тварь мертва.~ */ GOTO 17
  IF ~  !Dead("CORWYVRN")
~ THEN REPLY #909 /* ~Да.~ */ GOTO 5
  IF ~~ THEN REPLY #910 /* ~Нет.~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 4.1
  SAY #901 /* ~Так и быть. Мы не должны больше медлить, давай соберем головы этих, в будущем несчастных, виверн.~ */
  IF ~~ THEN DO ~SetGlobalTimer("Coran","GLOBAL",EIGHT_DAYS)
JoinParty()
~ UNSOLVED_JOURNAL #26918 /* ~Коран — охотник на виверн
Ко мне присоединился эльф по имени Коран, чтобы поохотиться на виверн. За голову такого существа назначено весомое вознаграждение. Награду можно будет забрать в храме Латандера к востоку от Берегоста. Именно там можно найти мэра Берегоста, поскольку он также является главой храма.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.2
  SAY #902 /* ~Не хватает смелости? Понимаю, далеко не все из нас этим отличаются.~ */
  IF ~~ THEN DO ~SetGlobal("DXCoran","GLOBAL",1)
~ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 12 even though they appear after this state */
~  Global("DXCoran","GLOBAL",1)
ReactionGT(LastTalkedToBy(Myself),HOSTILE_UPPER)
~ THEN BEGIN 7 // from:
  SAY #904 /* ~Похоже, твое мнение о моем предложении изменилось. Идем же, это будет настоящее приключение.~ */
  IF ~~ THEN REPLY #9669 /* ~Меня это по-прежнему не интересует.~ */ EXIT
  IF ~~ THEN REPLY #10028 /* ~Хорошо, что ты можешь мне рассказать?~ */ GOTO 4
END

IF ~~ THEN BEGIN 8 // from:
  SAY #1556 /* ~У меня есть дочь?! Это... это, э-э... прекрасно.~ */
  IF ~~ THEN EXTERN ~BRIELB~ 1
END

IF ~~ THEN BEGIN 9 // from:
  SAY #1557 /* ~Ее зовут Намара... Проклятие, что за проклятие? Погоди и дай мне...~ */
  IF ~~ THEN EXTERN ~BRIELB~ 2
END

IF ~~ THEN BEGIN 10 // from:
  SAY #1558 /* ~Хорошо, я сделаю это ради своей... эм... дочери. Ну что, <PRO_GIRLBOY>, ты со мной? Потому что, если нет, мне придется заняться этим в одиночку.~ */
  IF ~~ THEN REPLY #1559 /* ~У меня нет времени на дурацкие семейные проблемы, так что разбирайтесь сами.~ */ EXIT
  IF ~~ THEN REPLY #1560 /* ~Конечно, я помогу тебе.~ */ EXTERN ~BRIELB~ 7
END

IF ~~ THEN BEGIN 11 // from:
  SAY #1561 /* ~Мне жаль, Бриель, но у меня нет ни времени, ни желания заниматься твоим... в смысле, нашим ребенком.~ */
  IF ~~ THEN EXTERN ~BRIELB~ 14
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 12 // from:
  SAY #6112 /* ~Что ты хочешь узнать от меня? Я могу рассказать тебе о великолепных лесах Тетира, или прекрасных девицах, которые не устояли перед моим очарованием. Кроме того, я изучал виверн в этой области. У них есть устрашающие шипы на хвосте, с помощью которых они отравляют свои жертвы. Виверны — жестокие твари, они любят истязать свою добычу. А больше мне нечего сказать.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 ~  True()
~ THEN BEGIN 13 // from:
  SAY #6113 /* ~Некогда мне болтать. Пора убивать виверн.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 14 // from:
  SAY #8961 /* ~Я не стану с тобой разговаривать после такого поступка!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 15 // from:
  SAY #14660 /* ~Непросто оставаться незаметным рядом с тобой. Я должен был сразу понять, что к тебе не следует присоединяться.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 16 // from:
  SAY #14679 /* ~Ну что ж, даже самое лучшее рано или поздно заканчивается. Твое общество было мне приятно, пока я имел возможность им наслаждаться. Может, еще встретимся.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 17 // from: 4.0
  SAY #32884 /* ~Тварь мертва? Не забудь взять голову виверны и вернуться за вознаграждением, если тебе его еще не вручили. Я всегда готов помочь, если ты не против... не отказался бы снова наведаться к дамочкам Берегоста. Так что скажешь, да или нет?~ */
  IF ~~ THEN REPLY #909 /* ~Да.~ */ DO ~SetGlobal("CoranReward","GLOBAL",1)
JoinParty()
~ EXIT
  IF ~~ THEN REPLY #910 /* ~Нет.~ */ DO ~EscapeArea()
~ EXIT
END
