// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDELDOTH.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDELDOTH~

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
GlobalGT("bd_joined","locals",0)
~ THEN BEGIN 0 // from:
  SAY #66404 /* ~Ты хочешь, чтобы я ушел? Я бы подумал дважды, прежде чем принимать такое опрометчивое решение — и в третий раз, если ты все еще думаешь, что это хорошая идея.~ */
  IF ~~ THEN REPLY #66405 /* ~Просто оставайся здесь, Элдот. Если ты мне понадобишься, я найду тебя.~ */ GOTO 2
  IF ~  OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("eldoth")
~ THEN REPLY #66406 /* ~Иди. Жди меня у входа в склеп.~ */ DO ~SetGlobal("bd_npc_camp","locals",1)
~ GOTO 2
  IF ~~ THEN REPLY #66407 /* ~Закрой свой рот и следуй за мной.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #66409 /* ~Я полагаю, что ты никогда не слышал, что исходит из моего рта, иначе бы ты не спросил об этом. Что касается второго, веди дальше, я с тобой.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 0.1
  SAY #66410 /* ~Как хочешь.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
Global("bd_joined","locals",0)
~ THEN BEGIN 3 // from:
  SAY #66411 /* ~Ах, <CHARNAME>. Ещё не умер, как я вижу. Молодец.~ */
  IF ~~ THEN REPLY #66412 /* ~Пойдем со мной, Элдот. Ты мне нужен.~ */ GOTO 4
  IF ~~ THEN REPLY #66413 /* ~Знаешь, я думал, что попрошу тебя снова присоединиться к моей команде. Потом ты заговорил. Оставайся здесь.~ */ GOTO 5
  IF ~~ THEN REPLY #66414 /* ~Достаточно. Побудь здесь некоторое время, я тебя найду, если понадобится.~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #66415 /* ~Присоединиться к толпе.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.1 3.2
  SAY #66416 /* ~Конечно, конечно. Как будто у меня нет несколько мест, где я бы предпочел сейчас быть, а не рисковать жизнью и конечностями в каком-то трухлявомом склепе...~ */
  IF ~~ THEN EXIT
END
