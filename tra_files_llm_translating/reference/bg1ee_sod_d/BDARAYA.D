// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDARAYA.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDARAYA~

IF ~~ THEN BEGIN 0 // from:
  SAY #44453 /* ~Тихо! Мы не одни.~ */
  IF ~~ THEN EXTERN ~BDTHERTO~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #54879 /* ~Я предлагаю, чтобы мы встретились в другой раз. Доброго дня вам всем.~ */
  IF ~~ THEN REPLY #54880 /* ~Единственное место, куда вы пойдёте - это тюрьма.~ */ EXTERN ~BDMAXWEL~ 7
  IF ~  PartyHasItem("BDSCRL01")
~ THEN REPLY #54881 /* ~Я был бы рад вас отпустить, знатный народ, и ещё больше рад вернуть вам это письмо - за определенную плату.~ */ EXTERN ~BDMAXWEL~ 5
  IF ~  !PartyHasItem("BDSCRL01")
~ THEN REPLY #54882 /* ~Я буду рад отпустить вас, знатный народ, своей дорогой. И ещё больше рад забыть то, что я услышал - за определённую плату.~ */ EXTERN ~BDTHERTO~ 4
  IF ~~ THEN REPLY #54883 /* ~Не беспокойтесь, миледи. У меня нет любви к Совету. И в данный момент город очень любит меня. Я мог бы оказаться очень полезным для таких людей, как вы.~ */ EXTERN ~BDTHERTO~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #54885 /* ~Конечно, был бы - если бы мы могли доверять ему. Великий Герцог Белт и Совет очень хорошо относятся к тебе в последнее время, <CHARNAME>. Зачем тебе идти против них?~ */
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #54886 /* ~Это первая возможность, которая мне представилась.~ */ EXTERN ~BDTHERTO~ 2
  IF ~  CheckStatLT(Player1,16,CHR)
~ THEN REPLY #54886 /* ~Это первая возможность, которая мне представилась.~ */ GOTO 4
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #61787 /* ~Я сам себе хозяин, а не какой-то инструмент в чужих руках.~ */ EXTERN ~BDTHERTO~ 2
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #61787 /* ~Я сам себе хозяин, а не какой-то инструмент в чужих руках.~ */ GOTO 4
  IF ~  CheckStatGT(Player1,12,CHR)
Class(Player1,BARD_ALL)
~ THEN REPLY #54887 /* ~Мои лорды и леди! Многие не раз приходили ко мне, прося меня выступить против Совета. У одних была сила, чтобы победить Эльтана. Другие были достойны и мудры, чтобы наметить новый курс развития города. Но только в вас троих я вижу все эти качества, необходимые для эффективного управления. Вы и только вы способны победить и заменить Великих Герцогов.~ */ EXTERN ~BDMAXWEL~ 2
  IF ~  CheckStatLT(Player1,13,CHR)
Class(Player1,BARD_ALL)
~ THEN REPLY #54887 /* ~Мои лорды и леди! Многие не раз приходили ко мне, прося меня выступить против Совета. У одних была сила, чтобы победить Эльтана. Другие были достойны и мудры, чтобы наметить новый курс развития города. Но только в вас троих я вижу все эти качества, необходимые для эффективного управления. Вы и только вы способны победить и заменить Великих Герцогов.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from:
  SAY #54890 /* ~Я готова поверить <CHARNAME>, но мы должны быть единодушны в своём согласии, тогда <PRO_HESHE> сможет присоединиться к нам. Мы не можем принять окончательное решение без Элдрика.~ */
  IF ~~ THEN REPLY #54891 /* ~Кто этот Элдрик?~ */ GOTO 5
  IF ~~ THEN REPLY #54892 /* ~У трёх человек вашего ранга нет полномочий принимать решения о вашем восстании? Возможно, я переоценил вас.~ */ GOTO 5
  IF ~~ THEN REPLY #54893 /* ~К сожалению, у меня нет времени ждать прихода ещё одного из вас, придурков. Отдавайте мне все ваши деньги, и я забуду, что этот никчёмный разговор когда-либо происходил.~ */ EXTERN ~BDTHERTO~ 4
END

IF ~~ THEN BEGIN 4 // from: 2.1 2.3 2.5
  SAY #54894 /* ~Это то, что я хотел услышать. Практически то, что я хотел услышать, чтобы поверить. Доброго тебе дня, <CHARNAME>. Проходите, Максвелл, Тертон. Давайте покинем это место.~ */
  IF ~~ THEN EXTERN ~BDTHERTO~ 3
END

IF ~~ THEN BEGIN 5 // from: 3.0 3.1
  SAY #54898 /* ~Элдрик - пьяница, но влиятельный. Он понадобится нам, когда о нас узнают лорды Вотердипа. Он, наверное, внизу, пьет в таверне.~ */
  IF ~~ THEN REPLY #54899 /* ~Я пойду посмотрю, смогу ли я его найти.~ */ GOTO 6
  IF ~  CheckStatGT(Player1,11,INT)
~ THEN REPLY #54900 /* ~Ах, ЭТОТ Элдрик. Я, кажется, видел его на первом этаже. Я пойду посмотрю, там ли он ещё.~ */ GOTO 6
  IF ~~ THEN REPLY #54902 /* ~Мне не нужно согласие ещё одного из вас, дураков. Забудьте про Великих Герцогов. Давайте поговорим о том, что вы дадите мне. Под этим я подразумеваю всё, что у вас есть.~ */ EXTERN ~BDTHERTO~ 4
END

IF ~~ THEN BEGIN 6 // from: 5.0 5.1
  SAY #54905 /* ~Сделай это, приведи его сюда, и мы сможем покончить с этим.~ */
  IF ~~ THEN DO ~AddJournalEntry(61605,QUEST)
SetGlobal("bd_heard_seditious_talk","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #54903 /* ~Спорить бесполезно, Тертон - он нам ясно дал понять, чего он от нас хочет.~ */
  IF ~~ THEN EXTERN ~BDTHERTO~ 5
END

IF ~~ THEN BEGIN 8 // from:
  SAY #44494 /* ~И вот мой плащ! Пожалуйста, только не делай нам больно!~ */
  IF ~~ THEN DO ~GivePartyGold(600)
AddexperienceParty(300)
ActionOverride("BDTHERTO",GiveItem("BDBOOT02",LastTalkedToBy))
ActionOverride("BDMAXWEL",GiveItem("DAGG02",LastTalkedToBy))
GiveItem("CLCK01",LastTalkedToBy)
~ EXTERN ~BDTHERTO~ 10
END

IF ~~ THEN BEGIN 9 // from:
  SAY #44483 /* ~Бесполезно спорить, Тертон. Нам лучше выполнить то, что этот негодяй требует.~ */
  IF ~~ THEN EXTERN ~BDTHERTO~ 7
END

IF ~~ THEN BEGIN 10 // from:
  SAY #44490 /* ~Не стоит ради этого сражаться, Терон. Отдай ему свои деньги и ботинки.~ */
  IF ~~ THEN EXTERN ~BDTHERTO~ 9
END

IF ~~ THEN BEGIN 11 // from:
  SAY #44492 /* ~Ладно!~ */
  IF ~~ THEN DO ~GivePartyGold(400)
ActionOverride("BDTHERTO",GiveItem("BDBOOT02",LastTalkedToBy))
GiveItem("CLCK01",LastTalkedToBy)
~ EXTERN ~BDTHERTO~ 10
END

IF ~~ THEN BEGIN 12 // from:
  SAY #44494 /* ~И вот мой плащ! Пожалуйста, только не делай нам больно!~ */
  IF ~~ THEN DO ~GivePartyGold(600)
GiveItem("CLCK01",LastTalkedToBy)
ActionOverride("BDTHERTO",GiveItem("BDBOOT02",LastTalkedToBy))
ActionOverride("BDMAXWEL",GiveItem("DAGG02",LastTalkedToBy))
~ EXTERN ~BDTHERTO~ 10
END

IF ~  Global("bd_alerted_corwin","GLOBAL",0)
~ THEN BEGIN 13 // from:
  SAY #55768 /* ~Что могло так задержать Элдрика?~ */
  IF ~~ THEN EXTERN ~BDMAXWEL~ 8
END

IF ~~ THEN BEGIN 14 // from:
  SAY #44501 /* ~Они тоже становятся все хуже. Как они руководят городом, поистине позорно - Ах, <CHARNAME>, вот ты где. Тебе удалось найти Элдрика?~ */
  IF ~~ THEN REPLY #54907 /* ~Я всё ещё ищу его, миледи.~ */ GOTO 15
  IF ~  PartyHasItem("BDSCRL01")
~ THEN REPLY #54908 /* ~Нет. Я нашёл это письмо, которое могло бы вас заинтересовать.~ */ EXTERN ~BDMAXWEL~ 5
  IF ~~ THEN REPLY #54909 /* ~Ах, да. Мне надо найти Элдрика. Я скоро вернусь.~ */ GOTO 16
  IF ~~ THEN REPLY #54910 /* ~Я не нашёл... он, должно быть, там же, где моё терпение. Давайте лучше поговорим о том, что вы мне дадите, чтобы сохранить ваш маленький заговор в тайне от Великих Герцогов.~ */ EXTERN ~BDTHERTO~ 4
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #54911 /* ~Ещё? Дьявол бы побрал этого человека! Если бы нам не нужны были его связи... Ну, тогда иди и найди его. Мы будем ждать тебя здесь.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 16 // from: 14.2
  SAY #54912 /* ~И побыстрее. Мы не можем оставаться здесь всю ночь.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_alerted_corwin","GLOBAL",0)
~ THEN BEGIN 17 // from:
  SAY #44519 /* ~Тайные встречи настолько захватывающие!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_alerted_corwin","GLOBAL",1)
~ THEN BEGIN 18 // from:
  SAY #45185 /* ~<CHARNAME> вернулся.~ */
  IF ~~ THEN EXTERN ~BDTHERTO~ 14
END

IF ~~ THEN BEGIN 19 // from:
  SAY #44551 /* ~Может быть, нам стоит провести встречу, когда Элдрик сможет?~ */
  IF ~~ THEN REPLY #44552 /* ~Я не могу гарантировать, что смогу присутствовать на вашей следующей встрече. Если вам нужна моя помощь, мы должны решить это, как можно скорее.~ */ EXTERN ~BDTHERTO~ 15
  IF ~~ THEN REPLY #44553 /* ~Плохая идея. Вы и так потеряли большую часть ночи. Вы хотите потерять остаток её тоже?~ */ EXTERN ~BDTHERTO~ 15
  IF ~~ THEN REPLY #54914 /* ~У меня нет больше времени. Ты сделаешь это или нет?~ */ EXTERN ~BDTHERTO~ 15
END

IF ~~ THEN BEGIN 20 // from:
  SAY #44556 /* ~Хорошо. Забудьте об Элдрике. Есть вещи, которые мы можем сделать, мероприятия, которые можем начать без его непосредственной помощи.~ */
  IF ~~ THEN EXTERN ~BDMAXWEL~ 11
END

IF ~~ THEN BEGIN 21 // from: 23.0
  SAY #44565 /* ~Отребье с Побережья Меча заполняет наши улицы. Спрос на товар растёт, а с ним и цены... мы позаботимся об этом. Ты открыто выскажешь о неспособности Совета справляться с ситуацией.~ */
  IF ~~ THEN EXTERN ~BDMAXWEL~ 12
END

IF ~~ THEN BEGIN 22 // from:
  SAY #44568 /* ~Мы здесь закончили. Мы встретимся позже - в более уединённом месте.~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
ActionOverride("bdtherto",EscapeArea())
ActionOverride("bdmaxwel",EscapeArea())
MoveToPoint([637.379])
FadeToColor([30.0],0)
MoveToPoint([709.360])
ActionOverride(Player1,LeaveAreaLUA("BD0108","",[520.246],S))
ActionOverride(Player2,LeaveAreaLUA("BD0108","",[520.246],S))
ActionOverride(Player3,LeaveAreaLUA("BD0108","",[520.246],S))
ActionOverride(Player4,LeaveAreaLUA("BD0108","",[520.246],S))
CreateCreature("bdschael",[645.342],SW)
CreateCreature("bdfistcc",[648.345],W)
CreateCreature("bdtyle",[583.402],N)
SetGlobal("bd_uncovered_seditious_plot","BD0108",2)
StartCutSceneEx("bdc116d",TRUE)
~ EXIT
END

IF ~~ THEN BEGIN 23 // from:
  SAY #54916 /* ~Мы можем разобраться с этим. У тебя другая роль.~ */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 24 // from:
  SAY #44580 /* ~ЧТО? Не слушайте его; Тертон главный здесь!~ */
  IF ~~ THEN EXTERN ~BDTYLE~ 1
END

IF ~  AreaCheck("bd0104")
~ THEN BEGIN 25 // from:
  SAY #55770 /* ~Ты пришёл насмехаться над нами? Злодей.~ */
  IF ~~ THEN EXIT
END
