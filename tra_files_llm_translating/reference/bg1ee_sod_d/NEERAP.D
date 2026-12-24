// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NEERAP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NEERAP~

IF ~  !InParty("NEERA")
Global("NEERAPARTY","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #28125 /* ~Ты серьезно? После всего, что мы пережили, <CHARNAME>? Похоже, я ошибалась насчет нашей дружбы. Если надумаешь извиниться, найдешь меня в гостинице «Дружеская рука».~ [NEX1] */
  IF ~  !AreaCheck("AR2301")
~ THEN REPLY #28126 /* ~Может, еще встретимся, Нира.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
SetGlobal("NEERAPARTY","GLOBAL",0)
LeaveParty()
EscapeAreaMove("AR2301",755,390,SW)
~ EXIT
  IF ~  AreaCheck("AR2301")
~ THEN REPLY #28126 /* ~Может, еще встретимся, Нира.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
SetGlobal("NEERAPARTY","GLOBAL",0)
LeaveParty()
MoveToPoint([755.390])
~ EXIT
  IF ~~ THEN REPLY #28127 /* ~Раз ты так говоришь, возможно, я совершаю ошибку. Нира, пожалуйста, останься.~ */ DO ~JoinParty()
~ EXIT
END

IF ~  !InParty("NEERA")
~ THEN BEGIN 1 // from:
  SAY #28128 /* ~Значит, отправив меня сюда одну, теперь возвращаешься? Что ж, да будет тебе известно, это заняло гораздо больше... ох, кого я обманываю? Я не хочу еще раз одна столкнуться с кем-нибудь из этих Красных Волшебников. Ты возьмешь меня с собой? Пожалуйста?~ [NEY1] */
  IF ~~ THEN REPLY #28129 /* ~За этим я и здесь, Нира. Прошу, присоединяйся.~ */ GOTO 2
  IF ~~ THEN REPLY #28130 /* ~Прости, Нира. Я тут мимоходом.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #28131 /* ~Да! Я знала, что ты согласишься.~ [NEY2] */
  IF ~  GlobalGT("NEERA_PLOT","GLOBAL",0)
~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
SetGlobal("NEERAPARTY","GLOBAL",1)
SetDialogue("NEERAJ")
ActionOverride("NEERA",ChangeAIScript("NEERA",OVERRIDE))
JoinParty()
~ EXIT
  IF ~  Global("NEERA_PLOT","GLOBAL",0)
~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
SetGlobal("NEERAPARTY","GLOBAL",1)
SetDialogue("NEERAJ")
ActionOverride("NEERA",ChangeAIScript("NEERA",OVERRIDE))
SetGlobalTimer("NEERATIMER","GLOBAL",ONE_DAY)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #28132 /* ~Как всегда! А я уж подумала, что это необузданная магия ненадежна.~ [NEY3] */
  IF ~~ THEN EXIT
END
