// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDREND.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDREND~

IF ~  Global("BD_SDD225_FIGHT","BD7100",0)
Global("BD_SDD225_HAD_FIGHT","BD7100",0)
~ THEN BEGIN 0 // from:
  SAY #50625 /* ~Если ещё не время для битвы, оставь меня в покое.~ */
  IF ~~ THEN REPLY #50626 /* ~Неверный подход.~ */ GOTO 1
  IF ~  OR(2)
Global("BD_SDD225","GLOBAL",1)
Global("BD_SDD225","GLOBAL",2)
~ THEN REPLY #50627 /* ~Что привело тебя и твою группу сюда?~ */ GOTO 5
  IF ~  OR(2)
Global("BD_SDD225","GLOBAL",1)
Global("BD_SDD225","GLOBAL",2)
~ THEN REPLY #50628 /* ~Я хожу там, где хочу. Никто здесь не приказывает мне что-либо делать, и меньше всего ты.~ */ GOTO 2
  IF ~~ THEN REPLY #59884 /* ~Я так и сделаю. Доброго тебе дня.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #50629 /* ~Не нравится - можешь уходить.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.2
  SAY #50634 /* ~Я здесь, чтобы сражаться с освободителями, а не с болтливыми болванами. Если ты не хочешь проглотить свои зубы, то лучше уходи.~ */
  IF ~~ THEN REPLY #50635 /* ~Ты не продержался бы и пяти секунд против освободителя, слабак.~ */ GOTO 3
  IF ~~ THEN REPLY #50636 /* ~А что если я ткну тебя вместо этого? Вот так? И ещё так? Тык, тык, тык!~ */ GOTO 3
  IF ~~ THEN REPLY #50637 /* ~Что ж, тогда не буду тебе мешать.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.1
  SAY #50638 /* ~Хорошо. Я не настолько глуп, чтобы убивать товарища по оружию. Но теперь тебя будет преследовать тень, и похоже на то, что я буду этой тенью.~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD225_FIGHT","BD7100",1)
SetGlobal("BD_SDD225_HAD_FIGHT","BD7100",1)
ApplySpellRES("bdsw1h26","bdkava")
ApplySpellRES("bdsw1h26","bdfarrl")
ApplySpellRES("bdsw1h26","bdrend")
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3 2.2 5.4 9.2
  SAY #50639 /* ~Ага, хорошо. Сделай это.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.1
  SAY #50640 /* ~Освободители. Мы хотим побить их. Столько, сколько сможем.~ */
  IF ~~ THEN REPLY #50641 /* ~Я уже слышал это, но я не могу сказать, что я верю в это. Почему вы действительно здесь?~ */ GOTO 6
  IF ~  Global("BD_SDD225_STASH","GLOBAL",1)
~ THEN REPLY #50643 /* ~Кава сообщила мне, что ты встретил её и Фаррла на дороге. Ты говорил им о сражении с Освободительным походом.~ */ GOTO 9
  IF ~  Race(Player1,HALFORC)
~ THEN REPLY #50644 /* ~Давай поговорим начистоту, как полуорк с полуорком. Я хочу знать правду. Какие твои намерения здесь?~ */ GOTO 8
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN REPLY #50645 /* ~Дорн здесь тоже полуорк. Если ты не хочешь мне рассказать свою историю, может быть расскажешь ему?~ */ EXTERN ~BDDORNJ~ 14
  IF ~~ THEN REPLY #50646 /* ~Я смотрю, что это единственный ответ, который я получу. Я ухожу.~ */ GOTO 4
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #50647 /* ~Почему я должен тебе что-то рассказывать?~ */
  IF ~~ THEN REPLY #50648 /* ~Я здесь, чтобы помочь жителям Бриджфорта и остановить Освободительный поход. Всё, что ты сможешь мне рассказать, может быть полезно.~ */ GOTO 7
  IF ~~ THEN REPLY #50649 /* ~Я герой Врат Балдура, я - отпрыск Баала, и я убил Саревока. Как не мне это рассказывать?~ */ GOTO 7
  IF ~~ THEN REPLY #50650 /* ~Потому что тебе будет больно, если этого не сделаешь.~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0 6.1 6.2
  SAY #50651 /* ~Думаешь, ты заслужил, чтобы знать обо мне? Отлично.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 8 // from: 5.2
  SAY #50653 /* ~Мы разделяем кровь, но кровь утекает гораздо легче, чем секреты - мои секреты, по крайне мере.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 5.1 7.0 8.0
  SAY #50654 /* ~Поскольку ты не перестаёшь настаивать, давай договоримся. Ты сражаешься со мной и с моими друзьями. Только плоские лезвия, ничего смертельного. Первая сторона падёт - проигрыш. Мы проиграем, я говорю. Если ты проиграешь, ты перестаёшь спрашивать. Как тебе это нравится?~ */
  IF ~~ THEN REPLY #50655 /* ~Примитивный метод вести диалог, но так как это то, что, судя по всему, ты предпочитаешь, я принимаю твой вызов.~ */ GOTO 10
  IF ~~ THEN REPLY #50656 /* ~Испытание поединком, да? Ладно. Давай сделаем это.~ */ GOTO 10
  IF ~~ THEN REPLY #50657 /* ~Это бессмысленная трата сил. Я лучше пойду.~ */ GOTO 4
END

IF ~~ THEN BEGIN 10 // from: 9.0 9.1
  SAY #50658 /* ~Кава! Фаррл! Сюда!~ */
  IF ~~ THEN DO ~AddJournalEntry(50671,QUEST)
SetGlobal("BD_SDD225_FIGHT","BD7100",2)
SetGlobal("BD_SDD225_HAD_FIGHT","BD7100",1)
ApplySpellRES("bdsw1h26","bdkava")
ApplySpellRES("bdsw1h26","bdfarrl")
ApplySpellRES("bdsw1h26","bdrend")
~ EXIT
END

IF ~  Global("BD_SDD225_FIGHT","BD7100",1)
Global("bd_sdd225_pc_lost","bd7100",0)
~ THEN BEGIN 11 // from:
  SAY #50659 /* ~Достаточно! Мы поняли. Мы уходим.~ */
  IF ~~ THEN DO ~AddJournalEntry(57238,QUEST)
SetGlobal("BD_SDD225","GLOBAL",3)
ChangeEnemyAlly("BDFARRL",NEUTRAL)
ChangeEnemyAlly("BDREND",NEUTRAL)
ChangeEnemyAlly("bdkava",NEUTRAL)
ActionOverride("BDFARRL",EscapeArea())
ActionOverride("bdkava",EscapeArea())
EscapeArea()
~ EXIT
  IF ~  !Dead("bdkava")
~ THEN EXTERN ~BDKAVA~ 24
END

IF ~  Global("BD_SDD225_FIGHT","BD7100",2)
Global("bd_sdd225_pc_lost","bd7100",0)
~ THEN BEGIN 12 // from:
  SAY #50662 /* ~Ладно, ладно! Ты выиграл. Я расскажу тебе, что ты хочешь знать. Прежде чем я встретил Каву и Фаррла, я был одним из участников охотничьей группы, которая столкнулась с Освободительным походом. Они дали нам выбор: сражаться за них или бежать, как от самого дьявола. Я не побежал, и они заплатили достаточно хорошо.~ */
  IF ~~ THEN REPLY #50663 /* ~Ты был одним из их солдат?~ */ DO ~SetGlobal("BD_SDD225_FIGHT","BD7100",0)
~ GOTO 14
  IF ~~ THEN REPLY #50664 /* ~Время от времени мы все делаем неверный выбор.~ */ DO ~SetGlobal("BD_SDD225_FIGHT","BD7100",0)
~ GOTO 14
  IF ~~ THEN REPLY #50665 /* ~ТЫ ШПИОН!~ */ DO ~SetGlobal("BD_SDD225_FIGHT","BD7100",0)
~ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.2 14.3
  SAY #50666 /* ~Нет, послушай меня - я не хочу ничего, кроме как разорвать этих освободителей в клочья.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 14 // from: 12.0 12.1
  SAY #50667 /* ~Я записался в их ряды, чтобы стать элитным стражем одного из величайших генералов Освободительного похода, полуорка, которого они называют Баргест.~ */
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN REPLY #50674 /* ~Почему ты так сильно хотел служить ему?~ */ EXTERN ~BDCORWIJ~ 75
  IF ~  !IsValidForPartyDialogue("corwin")
~ THEN REPLY #50674 /* ~Почему ты так сильно хотел служить ему?~ */ GOTO 15
  IF ~~ THEN REPLY #50669 /* ~Что случилось потом?~ */ GOTO 15
  IF ~~ THEN REPLY #50670 /* ~Ты хотел служить Баргесту, а теперь ты ополчился против него. Сколько времени пройдёт, когда ты сделаешь то же самое с нами?~ */ GOTO 13
END

IF ~~ THEN BEGIN 15 // from: 13.0 14.1 14.2
  SAY #50676 /* ~Я посмотрел на Баргеста. Он был могущественным воином, очень уважаемым - сколько полуорков ты видишь в таком положении? Я был уверен, что он возьмёт меня к себе в стражу, поможет ещё одному из племени подняться вверх по лестнице. Но нет. Он никогда не давал мне шанса.~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #50677 /* ~Я поклялся, что отомщу ему за то, что он отверг меня. Когда я услышал, что его батальон удерживает Мост Боарескир, я подумал, что у меня есть шанс.~ */
  IF ~~ THEN REPLY #50678 /* ~У нас общий враг. Лучше для всех, если мы будем сражаться против него вместе. Что ты можешь рассказать мне об Освободительном походе?~ */ GOTO 18
  IF ~~ THEN REPLY #50679 /* ~Тебе нужно немедленно покинуть лагерь. Мы не можем доверять бывшему освободителю.~ */ GOTO 17
  IF ~~ THEN REPLY #50680 /* ~Ты служил в Освободительном походе. Есть только один способ, в котором я могу быть уверен, что ты не ополчишься на нас, и это прогнать тебя... или убить.~ */ GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.1 16.2
  SAY #50681 /* ~Так тому и быть. Ты больше не увидишь нас здесь.~ */
  IF ~~ THEN DO ~AddJournalEntry(57238,QUEST)
SetGlobal("BD_SDD225","GLOBAL",3)
ChangeEnemyAlly("BDFARRL",NEUTRAL)
ChangeEnemyAlly("BDREND",NEUTRAL)
ChangeEnemyAlly("bdkava",NEUTRAL)
ActionOverride("BDFARRL",EscapeArea())
ActionOverride("bdkava",EscapeArea())
EscapeArea()
~ EXIT
  IF ~  !Dead("bdkava")
~ THEN EXTERN ~BDKAVA~ 24
END

IF ~~ THEN BEGIN 18 // from: 16.0
  SAY #50682 /* ~Спасибо. Я пробыл с ними совсем чуть-чуть. Есть два вида освободителей: наёмники и истинные верующие. Наёмники, как правило, лучшие воины, но «освещённые» - опасные. Фанатики, готовые - нет, РАДЫ умереть за дело. Не стоит их недооценивать.~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD225","GLOBAL",5)
~ GOTO 19
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN DO ~SetGlobal("BD_SDD225","GLOBAL",5)
~ EXTERN ~BDCORWIJ~ 76
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #50684 /* ~Да, в общем-то. Лейтенант Харм - дворф, который обучает новобранцев Ослепительно Белого батальона... этого достаточно?~ */
  IF ~~ THEN REPLY #50685 /* ~Возможно. Спасибо тебе.~ */ DO ~SetGlobal("bd_pc_knows_kharm","global",1)
~ GOTO 20
  IF ~~ THEN REPLY #50686 /* ~Если мне понадобится какая-нибудь боевая практика, я обязательно его разыщу.~ */ DO ~SetGlobal("bd_pc_knows_kharm","global",1)
~ GOTO 20
  IF ~~ THEN REPLY #50687 /* ~Я разочарован. Я думал, что от тебя будет больше пользы.~ */ DO ~SetGlobal("bd_pc_knows_kharm","global",1)
~ GOTO 21
END

IF ~~ THEN BEGIN 20 // from: 19.0 19.1
  SAY #50688 /* ~Теперь у нас есть дела. Может быть, поговорим позже.~ */
  IF ~~ THEN DO ~ClearAllActions()
ChangeEnemyAlly("bdfarrl",NEUTRAL)
ChangeEnemyAlly("bdkava",NEUTRAL)
ChangeEnemyAlly(Myself,NEUTRAL)
ChangeSpecifics("bdfarrl",ALLIES)
ChangeSpecifics("bdkava",ALLIES)
ChangeSpecifics(Myself,ALLIES)
AddJournalEntry(57239,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 21 // from: 19.2
  SAY #50689 /* ~От меня будет больше пользы, когда придёт время бить освободителей. А теперь убирайся отсюда, у нас есть дела.~ */
  IF ~~ THEN DO ~ClearAllActions()
ChangeEnemyAlly("bdfarrl",NEUTRAL)
ChangeEnemyAlly("bdkava",NEUTRAL)
ChangeEnemyAlly(Myself,NEUTRAL)
ChangeSpecifics("bdfarrl",ALLIES)
ChangeSpecifics("bdkava",ALLIES)
ChangeSpecifics(Myself,ALLIES)
AddJournalEntry(57239,QUEST)
~ EXIT
END

IF ~  GlobalGT("BD_SDD225_FIGHT","BD7100",0)
Global("bd_sdd225_pc_lost","bd7100",1)
~ THEN BEGIN 22 // from:
  SAY #57008 /* ~Хммм. Слабак, я был прав. Думаю, на этом и закончим.~ */
  IF ~~ THEN REPLY #57009 /* ~Я с тобой ещё не закончил.~ */ GOTO 23
  IF ~~ THEN REPLY #57010 /* ~Сейчас ты почувствуешь мой гнев на своей шкуре. У тебя нет шансов!~ */ GOTO 23
  IF ~~ THEN REPLY #57011 /* ~Признаю, мне не победить.~ */ GOTO 24
END

IF ~~ THEN BEGIN 23 // from: 22.0 22.1
  SAY #57012 /* ~Ты можешь только болтать, а не сражаться. Ты проиграл. Смирись. А теперь, проваливай.~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD225","GLOBAL",4)
SetGlobal("BD_SDD225_FIGHT","BD7100",0)
ClearAllActions()
ChangeEnemyAlly("bdfarrl",NEUTRAL)
ChangeEnemyAlly("bdkava",NEUTRAL)
ChangeEnemyAlly(Myself,NEUTRAL)
ChangeSpecifics("bdfarrl",ALLIES)
ChangeSpecifics("bdkava",ALLIES)
ChangeSpecifics(Myself,ALLIES)
AddJournalEntry(57244,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 24 // from: 22.2
  SAY #57013 /* ~От такого сложно отказаться. А теперь вали или я продолжу тебя колотить.~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD225","GLOBAL",4)
SetGlobal("BD_SDD225_FIGHT","BD7100",0)
ClearAllActions()
ChangeEnemyAlly("bdfarrl",NEUTRAL)
ChangeEnemyAlly("bdkava",NEUTRAL)
ChangeEnemyAlly(Myself,NEUTRAL)
ChangeSpecifics("bdfarrl",ALLIES)
ChangeSpecifics("bdkava",ALLIES)
ChangeSpecifics(Myself,ALLIES)
AddJournalEntry(57244,QUEST)
~ EXIT
END

IF ~  !Global("BD_SDD225","GLOBAL",4)
~ THEN BEGIN 25 // from:
  SAY #57017 /* ~В тебе есть стержень. Понятно почему тебя называют «спасите<PRO_SONDAUGHTER>».~ */
  IF ~~ THEN EXIT
END

IF ~  Global("BD_SDD225","GLOBAL",4)
~ THEN BEGIN 26 // from:
  SAY #57018 /* ~Уходи.~ */
  IF ~~ THEN EXIT
END
