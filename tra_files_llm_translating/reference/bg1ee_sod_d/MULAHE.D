// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MULAHE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MULAHE~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 7 even though they appear after this state */
~  Global("CDMulahey","AR5405",0)
~ THEN BEGIN 0 // from:
  SAY #770 /* ~Должно быть, тебя послал Тазок, а мои изменники-кобольды позволили тебе пройти, так? Я знал, что им нельзя доверять! Судя по твоему снаряжению, тебя явно послали убить меня! Клянусь Сириком, ни единой крупицы руды не вышло из этих шахт неиспорченной, и меня всё равно решили казнить?! Я не лишусь своей головы из-за этого!~ */
  IF ~~ THEN REPLY #5803 /* ~Хм... Да... глупец, Тазок... очень недоволен тобой! Покайся в своем предательстве, и, возможно, он пощадит тебя!~ */ DO ~SetGlobal("CDMulahey","AR5405",1)
~ GOTO 1
  IF ~~ THEN REPLY #5804 /* ~Никто не посылал меня, но это не значит, что твоя голова в безопасности! Покайся в своем предательстве, и, возможно, я проявлю милосердие!~ */ DO ~SetGlobal("CDMulahey","AR5405",3)
~ GOTO 2
END

IF WEIGHT #4 /* Triggers after states #: 8 6 7 even though they appear after this state */
~  Global("CDMulahey","AR5405",1)
~ THEN BEGIN 1 // from: 0.0
  SAY #771 /* ~Тазок несправедлив, у меня не было никакого желания обманывать его или тебя! Мои письма докажут это, они вон в том сундуке. Возьми их, возьми, и Тазок всё поймет!~ */
  IF ~~ THEN DO ~SetGlobal("CDMulahey","AR5405",1)
ChangeEnemyAlly(Myself,NEUTRAL)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #772 /* ~Тазок не посылал тебя? Тогда тебе конец! На помощь, мои верные слуги, НА ПОМО-О-ОЩЬ!~ */
  IF ~~ THEN DO ~Enemy()
CreateCreature("cdmhkobo",[116.673],NNE)
CreateCreature("cdmhkobo",[156.693],NNE)
CreateCreature("cdmhkobo",[800.521],SW)
CreateCreature("cdmhkobo",[842.559],SW)
CreateCreature("cdmhkobo",[305.591],S)
CreateCreature("cdmhkobo",[242.391],S)
CreateCreature("cdmhskel",[70.737],NNE)
CreateCreature("cdmhskel",[866.480],SW)
CreateCreature("cdmhskel",[265.502],S)
CreateCreature("cdmhskel",[327.325],S)
GlobalShout(111)
~ EXIT
END

IF WEIGHT #6 /* Triggers after states #: 5 8 6 7 even though they appear after this state */
~  HPPercentLT(Myself,50)
~ THEN BEGIN 3 // from:
  SAY #773 /* ~Я сдаюсь! Я сдаюсь тебе! Ты принимаешь мою капитуляцию?~ */
  IF ~~ THEN REPLY #5805 /* ~Так и быть! Расскажи мне всё, что здесь происходит, и, возможно, останешься жив!~ */ DO ~SetGlobal("CDMulahey","AR5405",4)
SetGlobal("TalkedToMulahey","GLOBAL",1)
~ GOTO 5
  IF ~~ THEN REPLY #5806 /* ~Сегодня ты умрешь, грязное животное!~ */ DO ~SetGlobal("CDMulahey","AR5405",6)
SetGlobal("TalkedToMulahey","GLOBAL",1)
~ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.1
  SAY #774 /* ~Ты не принимаешь мою капитуляцию? Твое сердце черно, как сама тьма!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 8 6 7 even though they appear after this state */
~  Global("CDMulahey","AR5405",4)
~ THEN BEGIN 5 // from: 3.0
  SAY #775 /* ~Благодарю тебя за милосердие! Там, в сундуке, все мои письма. Возьми их и оставь меня. Я не побеспокою тебя больше.~ */
  IF ~~ THEN DO ~SetGlobal("CDMulahey","AR5405",4)
ChangeEnemyAlly(Myself,NEUTRAL)
~ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 7 even though they appear after this state */
~  Global("CDMulahey","AR5405",2)
~ THEN BEGIN 6 // from:
  SAY #776 /* ~Тупица, ты не сможешь ничего взять! Мои слуги, вперед, прикончите <HISHER>!~ */
  IF ~~ THEN DO ~SetGlobal("CDMulahey","AR5405",3)
Enemy()
CreateCreature("cdmhkobo",[116.673],NNE)
CreateCreature("cdmhkobo",[156.693],NNE)
CreateCreature("cdmhkobo",[800.521],SW)
CreateCreature("cdmhkobo",[842.559],SW)
CreateCreature("cdmhkobo",[305.591],S)
CreateCreature("cdmhkobo",[242.391],S)
CreateCreature("cdmhskel",[70.737],NNE)
CreateCreature("cdmhskel",[866.480],SW)
CreateCreature("cdmhskel",[265.502],S)
CreateCreature("cdmhskel",[327.325],S)
GlobalShout(111)
~ EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 7 // from:
  SAY #6308 /* ~Я твой покорный слуга Мулахей. Я существую лишь для того, чтобы угождать тебе. Здесь мои дела идут очень хорошо. Я устроил шахтерам все эти неприятности. Мои кобольды убили нескольких из них и отравили всё железо. Что еще я должен сделать?~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27296 /* ~Исследование шахт Нашкеля
Под воздействием очарования Мулахей рассказал мне, что это его кобольды испортили в шахтах большую часть железа и убили нескольких шахтеров.~ */ EXIT
END

IF WEIGHT #3 ~  Global("CDMulahey","AR5405",5)
~ THEN BEGIN 8 // from:
  SAY #9153 /* ~Я тебе череп расколю за то, что ты здесь! Ты всё испортишь!~ */
  IF ~~ THEN DO ~SetGlobal("CDMulahey","AR5405",6)
Enemy()
CreateCreature("cdmhkobo",[116.673],NNE)
CreateCreature("cdmhkobo",[156.693],NNE)
CreateCreature("cdmhkobo",[800.521],SW)
CreateCreature("cdmhkobo",[842.559],SW)
CreateCreature("cdmhkobo",[305.591],S)
CreateCreature("cdmhkobo",[242.391],S)
CreateCreature("cdmhskel",[70.737],NNE)
CreateCreature("cdmhskel",[866.480],SW)
CreateCreature("cdmhskel",[265.502],S)
CreateCreature("cdmhskel",[327.325],S)
GlobalShout(111)
~ EXIT
END
