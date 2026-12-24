// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : ELDOTJ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~ELDOTJ~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #3 /* Triggers after states #: 10 7 6 even though they appear after this state */
~  AreaCheck("AR0100")
Global("EldothMove","GLOBAL",0)
InParty("Eldoth")
~ THEN BEGIN 0 // from:
  SAY #16745 /* ~Помнишь о нашем соглашении? Мы договаривались, что ты поможешь мне похитить Ски из поместья Энтара Сильвершилда. Что ж, думаю, сейчас самое время. Я могу провести нас к поместью прямо сейчас.~ */
  IF ~~ THEN REPLY #16746 /* ~Не сейчас.~ */ DO ~SetGlobal("EldothMove","GLOBAL",1)
SetGlobalTimer("RescueSkie","GLOBAL",ONE_DAY)
~ GOTO 1
  IF ~~ THEN REPLY #16747 /* ~Конечно, показывай дорогу.~ */ DO ~SetGlobal("EldothMove","GLOBAL",1)
SetGlobalTimer("RescueSkie","GLOBAL",ONE_DAY)
~ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #16748 /* ~Мы ведь договаривались. Если не собираешься выполнять свою часть сделки, я найду кого-нибудь еще, кто сделает это.~ */
  IF ~~ THEN REPLY #16749 /* ~Скатертью дорога.~ */ DO ~LeaveParty()
EraseJournalEntry(27035)
EscapeArea()
~ EXIT
  IF ~~ THEN REPLY #16750 /* ~Эй, извини. Веди к поместью.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.1
  SAY #16751 /* ~Просто следуй за мной.~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("Eldcut01")
~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #16752 /* ~Так ты идешь?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #16753 /* ~Вот это поместье. Ски сказала мне, что в северной части стены есть потайная дверь. Я найду ее.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 10 7 6 even though they appear after this state */
~  Global("EldothMove","GLOBAL",2)
InParty("Eldoth")
~ THEN BEGIN 5 // from:
  SAY #16754 /* ~Мы должны пробраться внутрь и найти ее комнату. Оказавшись там, мы выкрадем ее. Нам нельзя убивать стражников, это навлечет гнев Пламенного Кулака на наши головы.~ */
  IF ~~ THEN DO ~SetGlobal("EldothMove","GLOBAL",3)
~ EXIT
END

IF WEIGHT #0 ~  Global("RescuedSkie","GLOBAL",0)
GlobalTimerExpired("RescueSkie","GLOBAL")
InParty("Eldoth")
~ THEN BEGIN 6 // from:
  SAY #16755 /* ~Похоже, когда слово «глупость» появилось в языке, имели в виду именно тебя. Я больше не собираюсь оставаться в твоем обществе.~ */
  IF ~~ THEN DO ~LeaveParty()
EraseJournalEntry(27035)
EscapeArea()
~ EXIT
END

IF WEIGHT #1 ~  See("Skie")
!InParty("Skie")
~ THEN BEGIN 7 // from:
  SAY #16756 /* ~Ски! Как приятно видеть тебя снова. Я здесь, чтобы увести тебя подальше из этого места. Это со мной, мы друзья. Мы те, кого ты могла бы называть искателями приключений.~ */
  IF ~~ THEN DO ~SetGlobal("RescuedSkie","GLOBAL",1)
~ EXTERN ~SKIE~ 6
END

IF ~~ THEN BEGIN 8 // from:
  SAY #16757 /* ~Давай уберемся отсюда как можно скорее.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #16758 /* ~Если не возьмешь Ски, то и меня рядом с тобой не будет.~ */
  IF ~~ THEN DO ~ActionOverride("Skie",EscapeArea())
LeaveParty()
EraseJournalEntry(27035)
EscapeArea()
~ SOLVED_JOURNAL #27036 /* ~Элдот и Ски
Мы благополучно освободили Ски, но когда я не позволил ей присоединиться, Элдот разгневался и ушел вместе с ней.~ */ EXIT
END

IF WEIGHT #2 ~  Global("fl#eldothransomtalk","LOCALS",1)
InParty("Eldoth")
InParty("Skie")
~ THEN BEGIN 10 // from:
  SAY #16759 /* ~Я связался с одним из агентов Энтара Сильвершилда. Похоже, папочка очень волнуется за свою маленькую девочку. Он так обеспокоен, что готов платить немалые деньги, только бы с ней ничего не случилось. Каждые два дня мы будем заходить в гостиницу «Клинок и звезды», и встречаться с неким типом по имени Элкарт. Элкарт будет передавать нам выкуп, и мы сможем идти дальше.~ */
  IF ~~ THEN DO ~SetGlobal("RansomStarted","GLOBAL",1)
IncrementGlobal("fl#eldothransomtalk","LOCALS",1)
~ EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #16760 /* ~Я вернулся! Надеюсь, тебе очень меня не хватало.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 ~  HappinessLT(Myself,-290)
!InParty("Skie")
~ THEN BEGIN 12 // from:
  SAY #16761 /* ~Я лучше буду путешествовать в одиночку, чем проведу еще хоть секунду в обществе невежды, типа тебя. Прощай и скатертью дорога.~ */
  IF ~~ THEN DO ~LeaveParty()
EraseJournalEntry(27035)
EscapeArea()
~ EXIT
END

IF WEIGHT #6 ~  HappinessLT(Myself,-290)
InParty("Skie")
~ THEN BEGIN 13 // from:
  SAY #16763 /* ~Я лучше буду путешествовать в одиночку, чем проведу еще хоть секунду в обществе невежды, типа тебя. Прощай и скатертью дорога. Пойдем, Ски.~ */
  IF ~~ THEN DO ~ActionOverride("Skie",LeaveParty())
ActionOverride("Skie",EscapeArea())
LeaveParty()
EraseJournalEntry(27035)
EscapeArea()
~ EXIT
END

IF WEIGHT #7 ~  False()
~ THEN BEGIN 14 // from:
  SAY #16764 /* ~Очень жаль. Время, которое мы провели вместе, было незабываемым. Может, мы еще встретимся?~ */
  IF ~~ THEN DO ~LeaveParty()
SetDialogue("EldotP")
~ EXIT
END

IF WEIGHT #8 ~  False()
~ THEN BEGIN 15 // from:
  SAY #16765 /* ~Очень жаль. Время, которое мы провели вместе, было незабываемым. Может, мы еще встретимся? Пойдем, Ски.~ */
  IF ~~ THEN DO ~ActionOverride("Skie",LeaveParty())
ActionOverride("Skie",SetDialogue("SkieP"))
LeaveParty()
SetDialogue("EldotP")
~ EXIT
END

IF ~~ THEN BEGIN 16 // from:
  SAY #28176 /* ~По словам историка Йерсо Наивного, коровы были первыми из смертных созданий, которые исполняли оперы. Как думаешь, почему все эти толстые дамы носят рогатые шлемы на сцене?~ [NEG3A] */
  IF ~  InParty("Skie")
~ THEN EXTERN ~SKIEJ~ 4
  IF ~  !InParty("Skie")
~ THEN EXTERN ~NEGOBB02~ 1
END

IF ~~ THEN BEGIN 17 // from:
  SAY #30407 /* ~Ты, наверное, шутишь. Каждый знает, что бардам можно доверять.~ */
  IF ~~ THEN EXTERN ~DORNJ~ 106
END

IF ~~ THEN BEGIN 18 // from:
  SAY #30554 /* ~Не смеши. Будь мне что сказать этому грубияну...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 157
END

IF ~~ THEN BEGIN 19 // from:
  SAY #30407 /* ~Ты, наверное, шутишь. Каждый знает, что бардам можно доверять.~ */
  IF ~~ THEN EXTERN ~DORNJ~ 197
END

IF ~~ THEN BEGIN 20 // from:
  SAY #30554 /* ~Не смеши. Будь мне что сказать этому грубияну...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 248
END

IF ~~ THEN BEGIN 21 // from:
  SAY #32856 /* ~Пошли, Ски. Мне жаль твоего старика.~ */
  IF ~~ THEN EXIT
END
