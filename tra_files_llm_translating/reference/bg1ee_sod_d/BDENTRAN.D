// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDENTRAN.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDENTRAN~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #41288 /* ~Тебе нельзя туда идти. Это секретное место.~ */
  IF ~~ THEN REPLY #41289 /* ~Я — <CHARNAME>, ищу подземную реку. Отсюда можно добраться до нее?~ */ GOTO 2
  IF ~~ THEN REPLY #41290 /* ~И это прекрасный секрет. Однако, мне действительно нужно пройти.~ */ GOTO 2
  IF ~~ THEN REPLY #41291 /* ~Ты с крестовым походом?~ */ GOTO 2
  IF ~~ THEN REPLY #41292 /* ~Если ты меня не пропустишь, я не оставлю тебя в живых.~ */ GOTO 6
  IF ~~ THEN REPLY #41293 /* ~Ох, похоже я не туда свернул<PRO_HIMHER>. Прости меня. Я просто продолжу свой путь.~ */ GOTO 3
END

IF ~  Global("BD_BEGONE","BD5000",1)
~ THEN BEGIN 1 // from:
  SAY #41294 /* ~Моя сказать, что ты не пройдешь здесь.~ */
  IF ~~ THEN REPLY #41295 /* ~Что там такое? Это подземная река, о которой мне довелось слышать?~ */ GOTO 2
  IF ~  PartyHasItem("BDMISC26")
~ THEN REPLY #41296 /* ~Я наемн<PRO_MANWOMAN> Каэлар, мой друг, ты чересчур поспешно прогоняешь меня. Смотри, я ношу с собой знамя Сияющей Леди.~ */ GOTO 4
  IF ~  PartyHasItem("BDMISC04")
~ THEN REPLY #66195 /* ~Я служу Леди. Смотри, у меня в руке её печать.~ */ GOTO 4
  IF ~~ THEN REPLY #41297 /* ~Я дам тебе шанс, циклоп. Отойди в сторону, пока у тебя еще есть такая возможность.~ */ GOTO 6
  IF ~~ THEN REPLY #41298 /* ~Опять ТЫ? Проклятье. Похоже я не туда свернул<PRO_HIMHER>. Пойду дальше.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.0 0.1 0.2 1.0
  SAY #41299 /* ~Моя — крестоносец. Ты выглядишь как крестоносец. Ты уходи, моя оставаться тут и сторожить.~ */
  IF ~  !PartyHasItem("BDMISC26")
!PartyHasItem("BDMISC04")
~ THEN REPLY #62376 /* ~К счастью, на самом деле - я слуга Сияющей Леди.~ */ GOTO 3
  IF ~  PartyHasItem("BDMISC26")
~ THEN REPLY #62377 /* ~Мы служим одной госпоже, друг. Я несу знамя Сияющей Леди.~ */ GOTO 4
  IF ~  PartyHasItem("BDMISC04")
~ THEN REPLY #62378 /* ~Я служу Леди, как и ты. Смотри, у меня есть её печать.~ */ GOTO 4
  IF ~~ THEN REPLY #62379 /* ~Я дам тебе единственный шанс, монстр: отбрось своего лжепророка и беги сейчас же, или умри от моей руки.~ */ GOTO 6
  IF ~~ THEN REPLY #66197 /* ~Тогда я пойду.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 0.4 1.4 2.0 2.4
  SAY #66196 /* ~Ты не служишь Каэлар. Уходи, а то оторву тебе руки.~ */
  IF ~~ THEN DO ~SetGlobal("BD_BEGONE","BD5000",1)
RealSetGlobalTimer("BD_ENTRAN_TIMER","BD5000",FIVE_ROUNDS)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.1 1.2 2.1 2.2
  SAY #41305 /* ~Откуда это у тебя?~ */
  IF ~~ THEN REPLY #41306 /* ~От самой Сияющей Леди, в знак признания моей храбрости.~ */ GOTO 5
  IF ~~ THEN REPLY #41307 /* ~Мне поручили проникнуть в ряды врагов. А эта вещь позволяет другим крестоносцам узнать меня.~ */ GOTO 5
  IF ~~ THEN REPLY #41308 /* ~Получил<PRO_HIMHER> на задании от Леди. Не могу рассказать подробности, сам понимаешь.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0 4.1 4.2
  SAY #41309 /* ~Похоже ты крестоносец, как и я. Мы — друзья. Можешь пройти.~ */
  IF ~~ THEN DO ~SetGlobal("BD_BEGONE","BD5000",3)
TriggerActivation("Trap 3",FALSE)
TriggerActivation("Trap 4",FALSE)
TriggerActivation("Trap 5",FALSE)
~ JOURNAL #61897 /* ~Помощники не потребовались

Я прошёл без боя через пост освободителей, охранявших вход в пещеры под Драконьим Копьем.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.3 1.3 2.3
  SAY #41312 /* ~Моя оторвать тебе руки!~ */
  IF ~~ THEN DO ~SetGlobal("BD_GATE_ATTACK","BD5000",1)
Shout(ALERT)
Enemy()
~ EXIT
END

IF ~  Global("BD_BEGONE","BD5000",3)
~ THEN BEGIN 7 // from:
  SAY #62380 /* ~Ты - Освободительный поход, как я. Мы друзья. Ты проходи.~ */
  IF ~~ THEN EXIT
END
