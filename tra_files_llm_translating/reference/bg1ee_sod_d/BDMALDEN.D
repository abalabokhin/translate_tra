// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDMALDEN.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDMALDEN~

IF ~  AreaCheck("bd3000")
~ THEN BEGIN 0 // from:
  SAY #50836 /* ~Что это?~ */
  IF ~~ THEN REPLY #50837 /* ~Ничего. Продолжай.~ */ GOTO 2
  IF ~  PartyHasItem("bdmisc04")
!HasItem("bdmisc04",Myself)
~ THEN REPLY #67102 /* ~Я нашел эту печать Освободительного похода в твоем кармане. Не хочешь объяснить?~ */ DO ~SetGlobal("SDD303","GLOBAL",1)
~ GOTO 1
  IF ~  Global("SDD303_CANDLE","GLOBAL",2)
~ THEN REPLY #50838 /* ~Мижена считает, что ты, возможно, имеешь какое-то отношение к её пропавшей свечке.~ */ GOTO 3
  IF ~  IsValidForPartyDialogue("glint")
Global("SDD303_GLINT_COL","GLOBAL",1)
~ THEN REPLY #50839 /* ~Мой друг Глинт тут говорит, что ты пытался продать ему свечку.~ */ GOTO 3
  IF ~  Global("SDD303_BOTTLE","GLOBAL",3)
~ THEN REPLY #50840 /* ~Я слышал, что ты вчера ночью играл в карты. Ты что-нибудь выйграл - например, этот флакон?~ */ GOTO 3
  IF ~  Global("SDD303_TWOEDGED_COL","GLOBAL",1)
~ THEN REPLY #61731 /* ~Ты потерял эту страницу из взятой взаймы книги, Кол?~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #67103 /* ~Я взял её у освободителя, которого убил. Больше ничего.~ */
  IF ~  CheckStatGT(Player1,14,INT)
~ THEN REPLY #67104 /* ~Тогда тебе придётся пройти со мной к Маршалу Недерлоку, чтобы ответить на некоторые другие вопросы.~ */ GOTO 3
  IF ~  OR(2)
Class(Player1,PALADIN_ALL)
Class(Player1,CLERIC_ALL)
!Kit(Player1,Blackguard)
~ THEN REPLY #67105 /* ~Тогда ты не будешь возражать против того, чтобы подчиниться заклинанию, которое принуждает к истине, чтобы я мог проверить твою историю. Я уверен, что один из жрецов лагеря сможет помочь.~ */ GOTO 3
  IF ~~ THEN REPLY #67106 /* ~Я тебе не верю. Я думаю, что ты предатель.~ */ GOTO 5
  IF ~~ THEN REPLY #67107 /* ~Я полагаю, у меня нет доказательств обратного.~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #50841 /* ~Ага, хорошо. Удачи тебе.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2 0.3 0.4 0.5 1.0 1.1
  SAY #50842 /* ~Значит, меня раскусили, да? Ну, слишком поздно. Я сообщил большое количество драгоценной информации Каэлар. Сияющая Леди восторжествует и разобьёт всех вас в пух и прах!~ */
  IF ~~ THEN REPLY #61639 /* ~Каэлар падет, и все её освободители с ней вместе. Я позабочусь об этом. Что касается тебя, тебя повесят за измену.~ */ GOTO 4
  IF ~~ THEN REPLY #61640 /* ~Ты выпил вино, которое она наливала?~ */ GOTO 4
  IF ~~ THEN REPLY #61641 /* ~Тебя ждёт виселица, более лёгкой смерти ты не заслуживаешь.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0 3.1 3.2
  SAY #61642 /* ~Моя смерть того стоит, если она послужит Леди!~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
ActionOverride("FF Col Guard 3",DialogueInterrupt(FALSE))
SetGlobal("SDD303_ACCUSED_COL","GLOBAL",1)
ActionOverride("FF Col Guard 3",MoveToPointNoInterrupt([371.278]))
Wait(4)
DropItem("sw1h08",[-1.-1])
ActionOverride("FF Col Guard 3",MoveToPointNoInterrupt([638.181]))
MoveToPointNoInterrupt([681.158])
ActionOverride("FF Col Guard 3",DestroySelf())
DestroySelf()
~ UNSOLVED_JOURNAL #58641 /* ~Предатель

Я должен рассказать Недерлоку о предателе.

Когда я пришёл к Малдену Колу с доказательствами, которые я обнаружил, он во всём признался. Он будет заключён под стражу и в конечном итоге повешен. То, что среди нас был предатель всё это время, вызывает беспокойство. Я должен сообщить об этом маршалу Недерлоку.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.2 1.3
  SAY #67108 /* ~Думай что хочешь, мне без разницы.~ */
  IF ~~ THEN DO ~AddJournalEntry(67109,QUEST)
ChangeSpecifics(Myself,ALLIES_NEUTRAL)
SetGlobal("sdd303_seal_found","bd3000",1)
~ EXIT
END
