// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : TETHTO.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~TETHTO~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  Global("Chapter","GLOBAL",6)
~ THEN BEGIN 0 // from:
  SAY #9 /* ~Рад видеть тебя снова. Ты хочешь забрать наследство своего отца? Он оставил тебе несколько вещей, они все в его старой комнате. Пожалуйста, прости за мою резкость, но в эти дни многое требует моего внимания. Нам необходимо поговорить о твоем приемном отце, но не сейчас, позже. Встретимся сегодня снаружи.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27475 /* ~Имущество Гориона
Горион оставил для меня кое-какие вещи в своих покоях.~ */ EXIT
END

IF WEIGHT #1 ~  Global("IronThroneMurder","GLOBAL",1)
~ THEN BEGIN 1 // from:
  SAY #10 /* ~Сдайся страже, дитя. Не усугубляй свое положение.~ */
  IF ~~ THEN REPLY #7231 /* ~Почему ты просишь меня сдаться? За мной нет никаких плохих поступков. Извини, но я не сдамся.~ */ GOTO 7
  IF ~~ THEN REPLY #7232 /* ~Я сдаюсь. Веди меня в тюрьму.~ */ DO ~SetGlobal("TethtorilTalk","GLOBAL",4)
SetGlobalTimer("Ulraunt","GLOBAL",FOUR_MINUTES)
~ EXIT
END

IF WEIGHT #2 ~  Global("Arrested","GLOBAL",1)
~ THEN BEGIN 2 // from:
  SAY #11 /* ~Приветствую тебя, дитя. Мне очень жаль, что приходится встречаться с тобой при таких ужасных обстоятельствах. Я знаю тебя достаточно хорошо, чтобы понять, что все обвинения, выдвинутые против тебя — ложь. Завтра, Улраунт, скорее всего, распорядится отправить тебя во Врата Балдура. Там тебя казнят за совершенные преступления. Я знаю, Горион не хотел бы, чтобы его единственное дитя убили спустя всего несколько недель после его собственной смерти. В память о нём, я помогу тебе спастись. Выбирайся через катакомбы под библиотекой, но не тревожь их. Все твои вещи у меня, возьми их и уходи как можно быстрее.~ */
  IF ~~ THEN REPLY #13 /* ~Ты знаешь кого-нибудь по имени Коверас?~ */ GOTO 3
  IF ~~ THEN REPLY #14 /* ~Спасибо тебе за помощь.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #12 /* ~Я не знаю никого по имени Коверас, но Коверас наоборот — это Саревок, молодой человек, который сопровождал руководителей Железного Трона, когда они появились здесь впервые. Я не знаю, где он сейчас.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 8 even though they appear after this state */
~  Global("Chapter","GLOBAL",0)
NumTimesTalkedTo(0)
~ THEN BEGIN 4 // from:
  SAY #15 /* ~Горион искал тебя, дитя.~ */
  IF ~~ THEN DO ~SetGlobalTimer("Tethtoril","GLOBAL",TWO_TURNS)
~ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 8 even though they appear after this state */
~  Global("Chapter","GLOBAL",0)
NumTimesTalkedTo(1)
~ THEN BEGIN 5 // from:
  SAY #90 /* ~Отправляйся к Гориону и слушай внимательно, ибо жизнь без знания — лишь тень смерти.~ */
  IF ~~ THEN DO ~SetGlobalTimer("Tethtoril","GLOBAL",FOUR_TURNS)
~ EXIT
END

IF WEIGHT #6 /* Triggers after states #: 8 even though they appear after this state */
~  Global("Chapter","GLOBAL",0)
NumTimesTalkedToGT(1)
~ THEN BEGIN 6 // from:
  SAY #264 /* ~Тебе следует перестать избегать своего приемного отца, ему нужно срочно поговорить с тобой!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 1.0
  SAY #7233 /* ~Ты лишь усугубляешь свое положение, дитя.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~  Global("TalkedToTethtoril","GLOBAL",1)
~ THEN BEGIN 8 // from:
  SAY #16027 /* ~Фаербид послал тебя ко мне, да? Хорошо, верни ему этот свиток, но затем беги и поговори с Горионом. Он ждет тебя на ступенях центральной библиотеки. Уверяю тебя, дитя, это дело чрезвычайной важности.~ */
  IF ~~ THEN DO ~SetInterrupt(FALSE)
GiveItem("SCRL75",LastTalkedToBy)
AddJournalEntry(32885,QUEST)
SetGlobal("TalkedToTethtoril","GLOBAL",2)
SetGlobalTimer("Tethtoril","GLOBAL",TWO_TURNS)
SetInterrupt(TRUE)
~ EXIT
END
