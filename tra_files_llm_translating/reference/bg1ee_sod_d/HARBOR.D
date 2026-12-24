// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : HARBOR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~HARBOR~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #3 /* Triggers after states #: 11 9 12 even though they appear after this state */
~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7712 /* ~Эй, что я могу для тебя сделать?~ */
  IF ~  ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN REPLY #7722 /* ~Я расследую кое-какие странные события во Вратах Балдура, и думаю, что Начальник Порта должен многое знать, ведь здесь постоянно курсируют торговые корабли.~ */ GOTO 1
  IF ~~ THEN REPLY #7723 /* ~Мне бы хотелось зафрахтовать корабль.~ */ GOTO 6
  IF ~~ THEN REPLY #7724 /* ~Извиняюсь за беспокойство.~ */ GOTO 5
  IF ~  ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN REPLY #7725 /* ~Я расследую кое-какие странные события во Вратах Балдура, и думаю, что Начальник Порта должен многое знать, ведь здесь постоянно курсируют торговые корабли.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #7713 /* ~Да. Как Начальник Порта, я знаю многое из того, что происходит. Что именно ты хочешь узнать?~ */
  IF ~~ THEN REPLY #7726 /* ~Расскажи, что тебе известно о нехватке железа.~ */ GOTO 2
  IF ~~ THEN REPLY #7727 /* ~Ты что-нибудь знаешь о Железном Троне?~ */ GOTO 3
  IF ~~ THEN REPLY #7728 /* ~Расскажите мне то, что, по твоему мнению, могло бы меня заинтересовать.~ */ GOTO 4
  IF ~~ THEN REPLY #7729 /* ~На самом деле, мне уже пора.~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #7714 /* ~Нехватка железа, говоришь? Ну, тут особо нечего рассказывать. Шахты в Нашкеле, можно считать, закрыты, из-за бандитов стало невозможно доставлять грузы по суше, так что с железом сейчас туго. Однако в последнее время Железный Трон стал ввозить железо при помощи своего торгового флота. Это очень странно, поскольку их главные конкуренты ничего не предпринимают. Похоже, они готовы позволить Железному Трону захватить весь рынок.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27136 /* ~Расследование деятельности Железного Трона
По словам Начальника Порта, Железный Трон при помощи своего торгового флота доставляет в город железо.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #7715 /* ~Железный Трон предпринимает в городе важные шаги. Они пытаются прибрать к рукам весь рынок, хотя внимание сосредотачивают на железе. А их конкуренты просто сидят и ничего не делают. Всё это очень странно.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3 1.2
  SAY #7716 /* ~Я здесь не для того, чтобы кого-то развлекать. Я вынужден попросить тебя уйти, мне нужно работать.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.2 1.3
  SAY #7717 /* ~Приятно было поговорить с тобой, <GIRLBOY>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.1
  SAY #7718 /* ~Хочешь зафрахтовать корабль, да? Ну и куда же ты хочешь отправиться?~ */
  IF ~~ THEN REPLY #7730 /* ~Попасть в Вотердип было бы неплохо.~ */ GOTO 7
  IF ~~ THEN REPLY #7731 /* ~Мне всегда хотелось побывать в Калимпорте.~ */ GOTO 8
  IF ~~ THEN REPLY #7732 /* ~На острова Муншае.~ */ GOTO 8
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #7719 /* ~Обычно в Вотердип корабли ходят каждые пару дней, но из-за всех этих несчастий в Море Мечей, путешествия почти прекратились. Думаю, пройдет пара недель, прежде чем появятся какие-то варианты.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.1 6.2
  SAY #7720 /* ~Сейчас нет ни одного корабля, который бы туда отправлялся. Если появятся варианты, я сообщу капитану, что кое-кто в этом заинтересован.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 /* Triggers after states #: 12 even though they appear after this state */
~  PartyHasItem("MISC55")
~ THEN BEGIN 9 // from:
  SAY #7721 /* ~Во имя дыхания Королевы-Стервы! Это же герцог Эльтан с тобой. Неважно он выглядит. Оставь его здесь у меня, я позабочусь, чтобы с ним было всё в порядке. Так это тебе, значит, довелось в свое время работать на Скара и Эльтана против Железного Трона? Что ж, думаю, у тебя много дел, пора тебе к ним вернуться. Об Эльтане не беспокойся, я за ним пригляжу. Я отведу его в безопасное место, так что удачи.~ */
  IF ~  !Global("TalkedToPang","GLOBAL",1)
~ THEN DO ~DialogueInterrupt(FALSE)
EraseJournalEntry(27137)
EraseJournalEntry(27138)
EraseJournalEntry(27139)
EraseJournalEntry(27140)
EraseJournalEntry(27141)
EraseJournalEntry(27142)
EraseJournalEntry(27143)
EraseJournalEntry(27144)
EraseJournalEntry(26963)
EraseJournalEntry(27145)
EraseJournalEntry(26959)
EraseJournalEntry(26984)
EraseJournalEntry(31466)
AddJournalEntry(31467,QUEST)
SetGlobal("EltanMove","GLOBAL",1)
SetGlobal("BroughtEltan","GLOBAL",1)
TakePartyItem("MISC55")
DestroyItem("MISC55")
AddexperienceParty(2500)
MoveToPoint([431.171])
CreateCreatureImpassable("DELTAN2",[449.121],14)
ChangeAIScript("SHOUT",OVERRIDE)
ActionOverride("eltan2",ChangeAIScript("SHOUT",OVERRIDE))
Wait(1)
MoveToPoint([461.197])
Face(0)
DialogInterrupt(TRUE)
~ SOLVED_JOURNAL #27146 /* ~Болезнь герцога Эльтана
Я принес беспомощного герцога Эльтана к Начальнику Порта, который пообещал о нём позаботиться.~ */ EXIT
  IF ~  Global("TalkedToPang","GLOBAL",1)
~ THEN DO ~DialogueInterrupt(FALSE)
EraseJournalEntry(27137)
EraseJournalEntry(27138)
EraseJournalEntry(27139)
EraseJournalEntry(27140)
EraseJournalEntry(27141)
EraseJournalEntry(27142)
EraseJournalEntry(27143)
EraseJournalEntry(27144)
EraseJournalEntry(26963)
EraseJournalEntry(27145)
EraseJournalEntry(26959)
EraseJournalEntry(26984)
EraseJournalEntry(31466)
SetGlobal("EltanMove","GLOBAL",1)
SetGlobal("BroughtEltan","GLOBAL",1)
TakePartyItem("MISC55")
DestroyItem("MISC55")
AddexperienceParty(2500)
MoveToPoint([431.171])
CreateCreatureImpassable("DELTAN2",[449.121],14)
ChangeAIScript("SHOUT",OVERRIDE)
ActionOverride("eltan2",ChangeAIScript("SHOUT",OVERRIDE))
Wait(1)
MoveToPoint([461.197])
Face(0)
DialogInterrupt(TRUE)
~ SOLVED_JOURNAL #27146 /* ~Болезнь герцога Эльтана
Я принес беспомощного герцога Эльтана к Начальнику Порта, который пообещал о нём позаботиться.~ */ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 11 12 even though they appear after this state */
~  Global("BroughtEltan","GLOBAL",0)
~ THEN BEGIN 10 // from:
  SAY #7733 /* ~Я сейчас очень занят, так что вынужден попросить тебя зайти позже.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 12 even though they appear after this state */
~  Global("BroughtEltan","GLOBAL",1)
~ THEN BEGIN 11 // from:
  SAY #7734 /* ~Эй, тебе не стоит здесь ошиваться. Ты можешь привлечь к герцогу Эльтану ненужное внимание.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 12 // from:
  SAY #7735 /* ~Что ж, <BROTHERSISTER>, пожалуй, тебе будет интересно узнать, что за последние несколько недель здесь пришвартовалось немало кораблей Железного Трона. Они что-то запасают, и если я правильно предполагаю, это железо.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27147 /* ~Расследование деятельности Железного Трона
Под воздействием очарования Начальник Порта рассказал мне, что за последние несколько недель в порт зашло немало торговых кораблей Железного Трона. Он полагает, что на этих кораблях было доставлено железо.~ */ EXIT
END

IF ~~ THEN BEGIN 13 // from:
  SAY #9266 /* ~Здесь у тебя нет друзей! Убирайся из моих доков!~ */
  IF ~~ THEN EXIT
END
