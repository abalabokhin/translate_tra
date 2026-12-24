// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : JAHEIR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~JAHEIR~

IF ~  Global("SpokeToKhalid","GLOBAL",0)
ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
NumberOfTimesTalkedTo(0)
!Dead("Khalid")
~ THEN BEGIN 0 // from:
  SAY #294 /* ~Приветствую тебя, <BROTHERSISTER>! Ты дитя Гориона, верно? Я узнаю тебя по его письмам, он часто писал о тебе. Прости за мои манеры, я Джахейра, а это Кхалид, мой муж.~ */
  IF ~~ THEN DO ~SetGlobal("SpokeToKhalid","GLOBAL",1)
~ EXTERN ~KHALID~ 0
END

IF ~  Global("SpokeToKhalid","GLOBAL",0)
NumberOfTimesTalkedTo(0)
!Dead("Khalid")
~ THEN BEGIN 1 // from:
  SAY #295 /* ~Приветствую. Ты... выглядишь знакомо, хотя это и не из-за твоей внешности. Не уверена, что именно я ожидала увидеть, но думаю, ты дитя Гориона. Я Джахейра, а это Кхалид.~ */
  IF ~~ THEN DO ~SetGlobal("SpokeToKhalid","GLOBAL",1)
~ EXTERN ~KHALID~ 0
END

IF ~~ THEN BEGIN 2 // from:
  SAY #296 /* ~Это почти незаметно, но я тоже это вижу.~ */
  IF ~~ THEN EXTERN ~KHALID~ 4
END

IF ~~ THEN BEGIN 3 // from:
  SAY #297 /* ~Мы давние друзья твоего приемного отца. Он не с тобой? Тогда предполагаю самое худшее. Он бы не позволил своему единственному ребенку бродить без присмотра.~ */
  IF ~~ THEN EXTERN ~KHALID~ 2
END

IF ~~ THEN BEGIN 4 // from:
  SAY #298 /* ~Горион часто говорил, что беспокоится о твоей безопасности, даже в ущерб своей собственной. Он хотел, чтобы мы с Кхалидом стали твоими опекунами, если он преждевременно погибнет. Однако, сейчас ты уже намного старше, и выбор компаньонов должен оставаться за тобой.~ */
  IF ~~ THEN DO ~AddJournalEntry(27181,QUEST_DONE)
~ EXTERN ~KHALID~ 3
  IF ~  GlobalGT("chapter","GLOBAL",1)
~ THEN EXTERN ~KHALID~ 3
END

IF ~~ THEN BEGIN 5 // from:
  SAY #299 /* ~Это было бы подходящей последней услугой Гориону, однако сначала мы должны пойти в Нашкель. Кхалид и я... мы изучаем местные проблемы, ходят слухи о странных вещах, происходящих в шахтах. Ты, конечно же, знаешь о нехватке железа? Твоя помощь нам бы не помешала. Мы должны встретиться с мэром города, Берруном Гасткиллом.~ */
  IF ~~ THEN REPLY #312 /* ~Ваша компания будет мне приятна.~ */ GOTO 6
  IF ~~ THEN REPLY #313 /* ~Я предпочитаю избрать свое будущее и оставить прошлое Гориона позади. Я найду собственный путь.~ */ GOTO 7
  IF ~  InParty("Xzar")
InParty("Montaron")
~ THEN REPLY #314 /* ~Я уже направляюсь в Нашкель. Мои нынешние компаньоны тоже хотят там побывать.~ */ GOTO 8
  IF ~  !InParty("Xzar")
InParty("Montaron")
~ THEN REPLY #16713 /* ~Я и так собираюсь в Нашкель. Один из моих недавних знакомых тоже хочет побывать там.~ */ GOTO 14
  IF ~  InParty("Xzar")
!InParty("Montaron")
~ THEN REPLY #16714 /* ~Я и так собираюсь в Нашкель. Один из моих недавних знакомых тоже хочет побывать там.~ */ GOTO 8
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #300 /* ~Отлично! Мы выступим, когда ты подготовишься, но это надо сделать побыстрее.~ */
  IF ~~ THEN DO ~EraseJournalEntry(31439)
EraseJournalEntry(31440)
AddJournalEntry(31441,QUEST)
SetGlobalTimer("Jaheira","GLOBAL",FOUR_DAYS)
SetGlobalTimer("Khalid","GLOBAL",TWELVE_DAYS)
ActionOverride("Khalid",JoinParty())
JoinParty()
~ UNSOLVED_JOURNAL #27182 /* ~Джахейра и Кхалид
Джахейра и Кхалид предложили мне сопроводить их в Нашкель.~ */ EXIT
  IF ~  GlobalGT("chapter","GLOBAL",1)
~ THEN DO ~ActionOverride("Khalid",JoinParty())
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.1 15.1
  SAY #301 /* ~Похоже, Горион немного переоценил тебя, однако это твое решение, и я желаю тебе удачи на твоем пути.~ */
  IF ~~ THEN DO ~EraseJournalEntry(31439)
EraseJournalEntry(31440)
AddJournalEntry(31441,QUEST)
~ EXIT
  IF ~  GlobalGT("chapter","GLOBAL",1)
~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 5.2 5.4
  SAY #302 /* ~В самом деле? Интересно. В таком случае, мы определенно должны путешествовать вместе. Не стоит недооценивать опасности, которые могут встретиться на дорогах. Откуда бы они ни исходили.~ */
  IF ~~ THEN DO ~SetGlobalTimer("Jaheira","GLOBAL",FOUR_DAYS)
SetGlobalTimer("Khalid","GLOBAL",TWELVE_DAYS)
ActionOverride("Khalid",JoinParty())
EraseJournalEntry(31439)
EraseJournalEntry(31440)
AddJournalEntry(31441,QUEST)
JoinParty()
~ UNSOLVED_JOURNAL #27182 /* ~Джахейра и Кхалид
Джахейра и Кхалид предложили мне сопроводить их в Нашкель.~ */ EXIT
  IF ~  GlobalGT("chapter","GLOBAL",1)
~ THEN DO ~ActionOverride("Khalid",JoinParty())
JoinParty()
~ EXIT
END

IF ~  Global("SpokeToKhalid","GLOBAL",1)
~ THEN BEGIN 9 // from:
  SAY #15439 /* ~Удачи тебе в будущих начинаниях.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 10 // from:
  SAY #16093 /* ~Очень сомневаюсь в правильности твоего решения, но выбор за тобой. В тебе есть задатки лидерства, и я буду рада помочь тебе в будущем.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 11 // from:
  SAY #16094 /* ~Очень сомневаюсь в правильности твоего решения, но выбор за тобой. В тебе есть задатки лидерства, и я буду рада помочь тебе в будущем. Пойдем, Кхалид, нам пора уходить.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 12 // from:
  SAY #16095 /* ~Может, это и к лучшему. Пожалуй, я отправлюсь куда-нибудь еще, поскольку тебе, как мне кажется, уже не помочь. У тебя ум Гориона, но тебе не хватает его мудрости.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 13 // from:
  SAY #16096 /* ~Может, это и к лучшему. Пожалуй, я отправлюсь куда-нибудь еще, поскольку тебе, как мне кажется, уже не помочь. У тебя ум Гориона, но тебе не хватает его мудрости. Пойдем, Кхалид, для нас найдется место получше.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 14 // from: 5.3
  SAY #16715 /* ~В самом деле? Интересно. Думаю, в таком случае мы определенно должны путешествовать вместе. Не стоит недооценивать опасности, которые могут встретиться на дорогах. Откуда бы они ни исходили.~ */
  IF ~~ THEN DO ~SetGlobalTimer("Jaheira","GLOBAL",FOUR_DAYS)
SetGlobalTimer("Khalid","GLOBAL",TWELVE_DAYS)
ActionOverride("Khalid",JoinParty())
EraseJournalEntry(31439)
EraseJournalEntry(31440)
AddJournalEntry(31441,QUEST)
JoinParty()
~ UNSOLVED_JOURNAL #27182 /* ~Джахейра и Кхалид
Джахейра и Кхалид предложили мне сопроводить их в Нашкель.~ */ EXIT
  IF ~  GlobalGT("chapter","GLOBAL",1)
~ THEN DO ~ActionOverride("Khalid",JoinParty())
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 15 // from:
  SAY #32758 /* ~Это было бы подходящей последней услугой Гориону.~ */
  IF ~~ THEN REPLY #312 /* ~Ваша компания будет мне приятна.~ */ DO ~ActionOverride("Khalid",JoinParty())
JoinParty()
~ EXIT
  IF ~~ THEN REPLY #313 /* ~Я предпочитаю избрать свое будущее и оставить прошлое Гориона позади. Я найду собственный путь.~ */ GOTO 7
END
