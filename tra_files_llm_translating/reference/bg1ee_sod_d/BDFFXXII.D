// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFFXXII.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFFXXII~

IF ~~ THEN BEGIN 0 // from:
  SAY #58407 /* ~Я сказал - убирайся, пьяница!~ */
  IF ~~ THEN REPLY #58408 /* ~Пожалуйста, офицер. Бедняга явно в беде. Что с ним случилось?~ */ GOTO 1
  IF ~  Global("BD_GONE_THROUGH_HERE","BD0030",0)
CheckStatGT(Player1,12,WIS)
~ THEN REPLY #58409 /* ~Лучше уходите отсюда, сэр. Вы же не хотите расстраивать Пламенный Кулак. Они имеют привычку рычать, а, судя по серости вашей кожи и покрасневшим глазам, у вас и так достаточно головной боли.~ */ EXTERN ~BDDAUSTO~ 1
  IF ~  Global("BD_GONE_THROUGH_HERE","BD0030",1)
CheckStatGT(Player1,12,WIS)
~ THEN REPLY #58409 /* ~Лучше уходите отсюда, сэр. Вы же не хотите расстраивать Пламенный Кулак. Они имеют привычку рычать, а, судя по серости вашей кожи и покрасневшим глазам, у вас и так достаточно головной боли.~ */ EXTERN ~BDDAUSTO~ 6
  IF ~  Global("BD_GONE_THROUGH_HERE","BD0030",0)
CheckStatLT(Player1,13,WIS)
~ THEN REPLY #58410 /* ~Лучше сделать, как она сказала. Ты же не хочешь идти против Пламенного Кулака.~ */ EXTERN ~BDDAUSTO~ 1
  IF ~  Global("BD_GONE_THROUGH_HERE","BD0030",1)
CheckStatLT(Player1,13,WIS)
~ THEN REPLY #58410 /* ~Лучше сделать, как она сказала. Ты же не хочешь идти против Пламенного Кулака.~ */ EXTERN ~BDDAUSTO~ 6
  IF ~  Global("BD_GONE_THROUGH_HERE","BD0030",0)
~ THEN REPLY #58411 /* ~Послушай наемника, нищий. У меня нет времени на таких, как ты.~ */ EXTERN ~BDDAUSTO~ 1
  IF ~  Global("BD_GONE_THROUGH_HERE","BD0030",1)
~ THEN REPLY #58411 /* ~Послушай наемника, нищий. У меня нет времени на таких, как ты.~ */ EXTERN ~BDDAUSTO~ 6
END

IF ~~ THEN BEGIN 1 // from: 0.0 8.2 9.1
  SAY #58412 /* ~Под «беднягой» вы подразумеваете лорда Даустона из Ордена Астры? Спросите его сами, если действительно хотите знать... он с удовольствием рассказывает эту историю.~ */
  IF ~~ THEN EXTERN ~BDDAUSTO~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #58417 /* ~О, боги, не поощряйте его...~ */
  IF ~~ THEN EXTERN ~BDDAUSTO~ 3
END

IF ~  Global("BD_COME_BDFFXXII","BD0030",3)
~ THEN BEGIN 3 // from:
  SAY #58425 /* ~Он будет в отключке нескольких дней, ручаюсь. Я бы оставил его стервятникам, но, несмотря на все его недостатки, он хороший, по-своему.~ */
  IF ~~ THEN REPLY #58426 /* ~Кажется, он знал Каэлар Аргент. Он рассказывал что-нибудь о ней?~ */ GOTO 5
  IF ~~ THEN REPLY #58427 /* ~Я поверю на слово. Прежде чем он отключился, он говорил о Каэлар...?~ */ GOTO 5
  IF ~~ THEN REPLY #58428 /* ~Вы попусту тратите время и ресурсы Пламенного Кулака на уход за пьяным бездельником.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.2
  SAY #58429 /* ~Я попусту трачу СВОЁ время, и мой командир не делал мне выговор за помощь Даустону. Занимайтесь своим делом, а я буду заниматься своим.~ */
  IF ~~ THEN DO ~EraseJournalEntry(61637)
AddJournalEntry(61638,INFO)
SetGlobal("BD_COME_BDFFXXII","BD0030",4)
SetGlobal("BD_KICK_DAUSTON","GLOBAL",3)
~ EXIT
  IF ~  Global("BD_GONE_THROUGH_HERE","BD0030",0)
OR(2)
Alignment(Player1,MASK_LCNEUTRAL)
Alignment(Player1,MASK_GOOD)
~ THEN DO ~EraseJournalEntry(61637)
AddJournalEntry(61638,INFO)
AddexperienceParty(200)
SetGlobal("BD_COME_BDFFXXII","BD0030",4)
SetGlobal("BD_KICK_DAUSTON","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.0 3.1
  SAY #58430 /* ~Она стала причиной его падения, так он утверждал, но как именно это произошло не пояснял. Что-то связанное с его наставником... А теперь, если вы меня извините, мне надо падшего паладина затащить в камеру.~ */
  IF ~~ THEN DO ~EraseJournalEntry(61637)
AddJournalEntry(61638,INFO)
SetGlobal("BD_COME_BDFFXXII","BD0030",4)
SetGlobal("BD_KICK_DAUSTON","GLOBAL",3)
~ EXIT
  IF ~  Global("BD_GONE_THROUGH_HERE","BD0030",0)
OR(2)
Alignment(Player1,MASK_LCNEUTRAL)
Alignment(Player1,MASK_GOOD)
~ THEN DO ~EraseJournalEntry(61637)
AddJournalEntry(61638,INFO)
AddexperienceParty(200)
SetGlobal("BD_COME_BDFFXXII","BD0030",4)
SetGlobal("BD_KICK_DAUSTON","GLOBAL",3)
~ EXIT
END

IF ~  Global("BD_COME_BDFFXXII","BD0030",1)
~ THEN BEGIN 6 // from:
  SAY #64880 /* ~Он будет в отключке несколько дней, ручаюсь. Я бы оставил его стервятникам, но, несмотря на все его недостатки, он хороший, по-своему. А теперь, если вы меня извините, мне надо утащить падшего паладина в камеру.~ */
  IF ~~ THEN DO ~SetGlobal("BD_COME_BDFFXXII","BD0030",2)
SetGlobal("BD_KICK_DAUSTON","GLOBAL",3)
~ EXIT
END

IF ~  Global("BD_KICK_DAUSTON","GLOBAL",2)
~ THEN BEGIN 7 // from:
  SAY #64881 /* ~Уверен, у тебя есть занятие поважнее, чем пялиться на меня. Занимайся своими делами, а я займусь своими.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("BD_KICK_DAUSTON","GLOBAL",1)
~ THEN BEGIN 8 // from:
  SAY #58432 /* ~Хо! Мои глаза обманывают меня? Это герой Врат Балдура стоит передо мной?~ */
  IF ~~ THEN REPLY #58433 /* ~Пламенный Кулак - вот настоящие герои этого города.~ */ GOTO 9
  IF ~~ THEN REPLY #58434 /* ~Возможно, твои глаза тебя обманывают. Но в отношении Врат Балдура, их героя и его позиции относительно твоей собственной, они говорят чистую правду.~ */ GOTO 9
  IF ~~ THEN REPLY #58435 /* ~Я <CHARNAME>, это правда. Скажи мне, что случилось с этим беднягой?~ */ GOTO 1
  IF ~~ THEN REPLY #58436 /* ~Отойди в сторону, наёмник. У меня дело к одному из ваших заключенных.~ */ GOTO 10
END

IF ~~ THEN BEGIN 9 // from: 8.0 8.1
  SAY #58437 /* ~Я не могу представить себе такую уважаемую персону, как вы, пришедшую сюда по прихоти...~ */
  IF ~~ THEN REPLY #58438 /* ~На самом деле - нет. Я бы хотел поговорил с человеком, который, как я понимаю, содержится в одной из ваших камер. Капитан Корвин за меня поручится.~ */ GOTO 10
  IF ~~ THEN REPLY #58439 /* ~Я бы хотел поговорить с одним из ваших гостей, но прежде чем я это сделаю... Что за история с этим беднягой?~ */ GOTO 1
  IF ~~ THEN REPLY #58440 /* ~У меня свои причины быть здесь. Посторонись.~ */ GOTO 12
END

IF ~~ THEN BEGIN 10 // from: 8.3 9.0
  SAY #58441 /* ~Зачем ты хочешь говорить с одним из этих хорьков, я не знаю, но ты потратишь время впустую. Удачи.~ */
  IF ~~ THEN DO ~SetGlobal("BD_KICK_DAUSTON","GLOBAL",2)
~ EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #58442 /* ~Да? Тогда я, пожалуй, лучше уйду отсюда. Прощай.~ */
  IF ~~ THEN DO ~SetGlobal("BD_KICK_DAUSTON","GLOBAL",2)
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 9.2
  SAY #58443 /* ~Если бы кто-то другой говорил со мной так, он провёл бы ночь в камере. Но мужчина, убивший Саревока... Я пропущу это мимо ушей. В этот раз.~ */
  IF ~~ THEN DO ~SetGlobal("BD_KICK_DAUSTON","GLOBAL",2)
~ EXIT
END

IF ~  Global("BD_KICK_DAUSTON","GLOBAL",3)
~ THEN BEGIN 13 // from:
  SAY #62026 /* ~Чем я могу помочь?~ */
  IF ~~ THEN REPLY #62027 /* ~Просто продолжайте свою работу, офицер. Вы делаете нужное дело.~ */ GOTO 17
  IF ~~ THEN REPLY #62028 /* ~Сомневаюсь, что даже боги могут мне чем-то сейчас помочь.~ */ GOTO 14
  IF ~~ THEN REPLY #62029 /* ~Что с тем пьяницей?~ */ GOTO 19
END

IF ~~ THEN BEGIN 14 // from: 13.1
  SAY #62030 /* ~Прискорбно слышать. Но если у вас нет здесь дела, я буду благодарен, если вы уйдёте отсюда.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("BD_KICK_DAUSTON","GLOBAL",3)
~ THEN BEGIN 15 // from:
  SAY #58444 /* ~Добрый день. Чем я могу быть полезен?~ */
  IF ~~ THEN REPLY #58445 /* ~Здесь раньше был пьяница. Ты не знаешь, что с ним стало?~ */ GOTO 16
  IF ~~ THEN REPLY #58446 /* ~Иди отсюда.~ */ GOTO 20
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #58447 /* ~Старик Даустон? Он в хорошей, теплой камере, спит пьяный. И будет спать ещё долго, скорее всего.~ */
  IF ~~ THEN REPLY #58448 /* ~Спасибо. Прощай.~ */ GOTO 17
  IF ~~ THEN REPLY #58449 /* ~Жаль. Мне бы хотелось услышать продолжение его истории.~ */ GOTO 18
  IF ~~ THEN REPLY #58450 /* ~Какая же он бесполезная дрянь.~ */ GOTO 19
END

IF ~~ THEN BEGIN 17 // from: 13.0 16.0 19.0
  SAY #58451 /* ~Удачного дня, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 18 // from: 16.1
  SAY #58452 /* ~Значит, у тебя больше терпения, чем у меня. Прощай.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 19 // from: 13.2 16.2
  SAY #58453 /* ~Не моё дело судить других. Я не знаю, что привело его к этому. Но, судя по его теперешнему состоянию, у него была не лёгкая жизнь.~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 20 // from: 15.1
  SAY #58454 /* ~Если бы я мог. Но офицер Пламенного Кулака идёт туда, куда ему прикажет командир. А вот тебе было бы разумно идти отсюда, пока этот офицер не потерял терпение.~ */
  IF ~~ THEN EXIT
END
