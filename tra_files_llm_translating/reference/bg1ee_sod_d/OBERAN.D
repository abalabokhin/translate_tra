// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : OBERAN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~OBERAN~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 4 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN BEGIN 0 // from:
  SAY #8209 /* ~Тебя, наверное, совсем недавно взяли на работу, в прислугу или стражу. В таком случае, знай свое место! Для тебя должно быть большой честью, работать здесь! Только представь, герцогиня контролирует проведение такой сделки в моем собственном доме. Мои конкуренты позеленеют от зависти!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 4 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN BEGIN 1 // from:
  SAY #8210 /* ~Не знаю, кто ты, но из уважения к своим гостям, я воздержусь от того, чтобы тотчас же убить тебя. Советую тебе побыстрее убраться отсюда, пока я не передумал. Я не потерплю, чтобы всякие проходимцы околачивались в моем доме в такой момент!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #8211 /* ~Стража! Убийца в моем доме! Убейте <HISHER>!~ */
  IF ~~ THEN DO ~CreateCreature("GUARD",[0.0],S)
CreateCreature("GUARD",[0.0],S)
CreateCreature("GUARD",[0.0],S)
CreateCreature("GUARD",[0.0],S)
CreateCreature("GUARD",[0.0],S)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #8212 /* ~Стража! Вторжение в поместье! К оружию!~ */
  IF ~~ THEN DO ~CreateCreature("GUARD",[0.0],S)
CreateCreature("GUARD",[0.0],S)
CreateCreature("GUARD",[0.0],S)
CreateCreature("GUARD",[0.0],S)
CreateCreature("GUARD",[0.0],S)
~ EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 4 // from:
  SAY #9121 /* ~Для меня великая честь, что подобная сделка проходит у меня дома. Дочери Шандалара здесь и Великая Герцогиня тоже. Хорошо, что я нанял дополнительную стражу, хотя тебя, конечно, мне не стоит опасаться, <BROTHERSISTER>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #9122 /* ~Тебе здесь не место! Убирайся, или я вышвырну тебя отсюда!~ */
  IF ~~ THEN EXIT
END
