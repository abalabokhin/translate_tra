// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDBERTA.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDBERTA~

IF ~  Global("BD_WEREWOLF_THIEF","BD0111",0)
Global("BD_Spoken_Rasaad","GLOBAL",1)
!Dead("BDLON")
~ THEN BEGIN 0 // from:
  SAY #59973 /* ~Я знаю, это был ты, Лон! Ты украл его!~ */
  IF ~~ THEN EXTERN ~BDLON~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #59978 /* ~Меня зовут Берта. Я видела, как он смотрел на мой священный символ сегодня утром, а теперь он исчез. Он украл его!~ */
  IF ~~ THEN REPLY #59979 /* ~Вы жрица, миледи?~ */ DO ~SetGlobal("BD_TURNOFF","LOCALS",1)
~ GOTO 2
  IF ~  OR(2)
Class(Player1,PALADIN_ALL)
Class(Player1,CLERIC_ALL)
!Alignment(Player1,MASK_EVIL)
~ THEN REPLY #62627 /* ~Стой на этом, сиди или виси на лодыжках - мне всё равно. Я и так потратил достаточно времени на эту ерунду. Прощай.~ */ GOTO 3
  IF ~~ THEN REPLY #59980 /* ~Как выглядел твой символ?~ */ GOTO 3
  IF ~~ THEN REPLY #59981 /* ~У тебя есть доказательства, что он это сделал?~ */ EXTERN ~BDLON~ 2
END

IF ~~ THEN BEGIN 2 // from: 1.0 3.1
  SAY #59982 /* ~Жрицей была моя бабушка. Она передала этот символ моей матери, а она - мне. Я спрятала его от освободителей и несла всю дорогу от дома сюда. Я хочу его вернуть!~ */
  IF ~~ THEN REPLY #59983 /* ~Опиши мне этот священный символ, пожалуйста.~ */ GOTO 3
  IF ~  OR(2)
Class(Player1,PALADIN_ALL)
Class(Player1,CLERIC_ALL)
!Alignment(Player1,MASK_EVIL)
~ THEN REPLY #62626 /* ~Он будет возвращён, миледи. Я даю слово. Расскажи, пожалуйста, как выглядел этот предмет, и не скупись на детали.~ */ GOTO 3
  IF ~~ THEN REPLY #59984 /* ~У тебя есть какие-нибудь доказательства, что этот человек сделал это?~ */ EXTERN ~BDLON~ 2
  IF ~~ THEN REPLY #59985 /* ~Желаю удачи в поисках твоего священного символа - она тебе понадобится. Прощай.~ */ GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 1.1 1.2 2.0 2.1
  SAY #59986 /* ~Это был круглый серебряный кулон с символом Селуны, семь звёзд вокруг женских глаз.~ */
  IF ~  PartyHasItem("bdamul11")
~ THEN REPLY #59987 /* ~Ты имеешь в виду это? Я обшарил карманы нашего друга. Угадай, что я там нашёл?~ */ EXTERN ~BDLON~ 3
  IF ~  Global("BD_TURNOFF","LOCALS",0)
~ THEN REPLY #59988 /* ~Значит, ты жрица Селуны?~ */ DO ~SetGlobal("BD_TURNOFF","LOCALS",1)
~ GOTO 2
  IF ~~ THEN REPLY #59989 /* ~Какие у тебя доказательства, что этот человек взял твой символ?~ */ GOTO 4
  IF ~~ THEN REPLY #59990 /* ~Сегодня тебе преподнесли трудный урок. Усвой его и двигайся дальше.~ */ GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 3.2
  SAY #59995 /* ~Как я уже сказала, Лон смотрел на символ, когда я полировала его сегодня утром - он не сводил с него глаз. Наверное, он видел, как я положила его в потайной карман моей сумки - иначе никто не смог бы его найти.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #59996 /* ~Когда я вернулась из... ходила по делам, я заметила, что он склонился над моими вещами. Он отскочил с виноватым выражением лица. Сумка была разрезана - мой амулет исчез!~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
SetGlobal("BD_WEREWOLF_THIEF","BD0111",1)
ActionOverride("Rasaad",MoveToPoint([918.566]))
Wait(1)
ActionOverride("Rasaad",Face(SE))
SmallWait(5)
EndCutSceneMode()
ActionOverride("Rasaad",StartDialogNoSet([PC]))
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 2.3 3.3
  SAY #59997 /* ~А, ладно. Прощай.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #60004 /* ~Он украл мой священный символ! Он почти засунул руку в мою сумку, когда я застала его.~ */
  IF ~~ THEN EXTERN ~BDLON~ 4
END

IF ~~ THEN BEGIN 8 // from:
  SAY #60012 /* ~Он вор, который украл мою вещь, вот что произошло!~ */
  IF ~~ THEN EXTERN ~BDLON~ 5
END

IF ~~ THEN BEGIN 9 // from:
  SAY #60019 /* ~Как можно верить, что он невиновен? Я практически застала его с амулетом в руке!~ */
  IF ~~ THEN REPLY #60020 /* ~Лон, ты согласишься, чтобы тебя обыскали, чтобы удостовериться, что у тебя нет амулета?~ */ EXTERN ~BDLON~ 8
  IF ~~ THEN REPLY #60021 /* ~Но ты не видела, что он его взял. Тебе нужны ещё доказательства, прежде чем я признаю вину Лона.~ */ EXTERN ~BDRASAAD~ 17
  IF ~~ THEN REPLY #60022 /* ~Пусть с этим разбирается Пламенный Кулак. Вызывайте офицера.~ */ EXTERN ~BDLON~ 8
END

IF ~  Dead("BDLONWER")
OR(2)
Global("BD_WEREWOLF_THIEF","BD0111",2)
GlobalGT("BD_LON_ATTACKED","BD0111",0)
Global("BD_BERTA_FOLLOWUP","LOCALS",0)
~ THEN BEGIN 10 // from:
  SAY #60025 /* ~Боги всевышние... Он же мог убить нас всех в любое время...~ */
  IF ~~ THEN DO ~SetGlobal("BD_BERTA_FOLLOWUP","LOCALS",1)
~ EXIT
  IF ~  Global("BD_WEREWOLF_THIEF","BD0111",0)
~ THEN DO ~SetGlobal("BD_BERTA_FOLLOWUP","LOCALS",1)
~ EXIT
  IF ~  Global("BD_WEREWOLF_THIEF","BD0111",4)
~ THEN DO ~SetGlobal("BD_BERTA_FOLLOWUP","LOCALS",1)
~ EXIT
  IF ~  Global("BD_LON_ATTACKED","BD0111",3)
~ THEN DO ~SetGlobal("BD_BERTA_FOLLOWUP","LOCALS",1)
~ EXIT
  IF ~  OR(2)
Global("BD_LON_ATTACKED","BD0111",1)
Global("BD_WEREWOLF_THIEF","BD0111",2)
~ THEN DO ~SetGlobal("BD_BERTA_FOLLOWUP","LOCALS",1)
~ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.4
  SAY #60030 /* ~Я никогда не забуду это ужасное зрелище. Никогда! Я не хочу теперь даже видеть этот амулет. Он будет только напоминать мне, насколько близко я была от смерти.~ */
  IF ~~ THEN DO ~AddJournalEntry(61700,QUEST_DONE)
~ EXIT
END

IF ~  OR(2)
Global("BD_WEREWOLF_THIEF","BD0111",2)
Global("BD_BERTA_FOLLOWUP","LOCALS",1)
~ THEN BEGIN 12 // from:
  SAY #60031 /* ~Я просто хочу забыть...~ */
  IF ~~ THEN EXIT
END

IF ~  Global("BD_WEREWOLF_THIEF","BD0111",3)
~ THEN BEGIN 13 // from:
  SAY #60032 /* ~Мне нечего тебе сказать.~ */
  IF ~~ THEN REPLY #60224 /* ~Я ухожу.~ */ GOTO 14
  IF ~  PartyHasItem("bdamul11")
~ THEN REPLY #60225 /* ~ Это ваш амулет? ~ */ GOTO 15
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #60226 /* ~ Благодарю. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 15 // from: 13.1
  SAY #60227 /* ~ Мой амулет! Где ты его нашёл? ~ */
  IF ~~ THEN REPLY #60228 /* ~Да здесь, недалеко.~ */ GOTO 16
  IF ~~ THEN REPLY #60229 /* ~Я бы предпочёл не говорить этого.~ */ GOTO 16
  IF ~~ THEN REPLY #60230 /* ~Я нашёл это на теле Лона. В конце концов, он был вором.~ */ DO ~SetGlobal("BD_LON_DISCOVERED","BD0111",1)
~ EXTERN ~BDLON~ 5
END

IF ~~ THEN BEGIN 16 // from: 15.0 15.1
  SAY #60231 /* ~Я так тебе благодарен, что даже не стану задавать вопросов. Мне особо нечего дать тебе взамен, но вот, возьми это. Это всё, что я могу предложить тебе в качестве награды.~ */
  IF ~~ THEN DO ~SetGlobal("BD_WEREWOLF_THIEF","BD0111",5)
TakePartyItem("BDAMUL11")
EquipItemEx("BDAMUL11",0)
GiveItemCreate("RNDTRE08",LastTalkedToBy,1,0,0)
~ EXIT
END

IF ~  Global("BD_WEREWOLF_THIEF","BD0111",5)
~ THEN BEGIN 17 // from:
  SAY #60232 /* ~Спасибо ещё раз.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("BD_WEREWOLF_THIEF","BD0111",0)
~ THEN BEGIN 18 // from:
  SAY #60307 /* ~Это было прямо здесь. Я точно помню...~ */
  IF ~~ THEN EXIT
END
