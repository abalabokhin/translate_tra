// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : CALDO.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~CALDO~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 7 even though they appear after this state */
~  Global("bd_see_goons","AR5200",1)
ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN BEGIN 0 // from:
  SAY #704 /* ~Мы думаем, это волшебное дерево, потому что оно такое большое и стоит отдельно от других. Наверное, в нём гномы или пикси или что-нибудь еще, так что мы собираемся свалить его и забрать сокровища! Верно, Крумм? Хочешь помочь? Это большое дерево, наверное, золота там хватит на всех!~ */
  IF ~~ THEN REPLY #5044 /* ~Давайте сделаем это, здоровяки! Не сомневаюсь, нас ждут несметные богатства!~ */ GOTO 6
  IF ~~ THEN REPLY #5045 /* ~Вы, в самом деле, хотите это сделать? Только подумайте о том, насколько прекрасно это дерево. Это же настоящее чудо природы.~ */ GOTO 5
  IF ~~ THEN REPLY #5046 /* ~Я не позволю вам сломать ни единой веточки на этом дереве! Сначала вам придется разобраться со мной!~ */ GOTO 2
END

IF WEIGHT #2 /* Triggers after states #: 7 even though they appear after this state */
~  Global("bd_see_goons","AR5200",1)
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN BEGIN 1 // from:
  SAY #705 /* ~Не знаю, кто ты, но я не позволю тебе околачиваться рядом, пока мы работаем! Мы думаем, что в этом дереве есть сокровище, и если хочешь подойти и помочь, то давай. Иначе мы с Круммом сделаем что-нибудь... э-э... ну, что-нибудь очень нехорошее! Верно, Крумм?~ */
  IF ~~ THEN REPLY #5047 /* ~Давайте сделаем это, здоровяки! Не сомневаюсь, нас ждут несметные богатства!~ */ GOTO 6
  IF ~~ THEN REPLY #5048 /* ~Вы, в самом деле, хотите это сделать? Только подумайте о том, насколько прекрасно это дерево. Это же настоящее чудо природы.~ */ GOTO 5
  IF ~~ THEN REPLY #5049 /* ~Я не позволю вам сломать ни единой веточки на этом дереве! Сначала вам придется разобраться со мной!~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.2 1.2
  SAY #706 /* ~Сначала или потом, мы с тобой всё равно разберемся! Действуй, Крумм!~ */
  IF ~~ THEN EXTERN ~KRUMM~ 3
END

IF WEIGHT #3 /* Triggers after states #: 7 even though they appear after this state */
~  Global("bd_see_goons","AR5200",1)
ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN BEGIN 3 // from:
  SAY #707 /* ~Уходи сейчас же, или голову тебе оторву! Это наше волшебное дерево и любое сокровище в нём тоже наше! Верно, Крумм?~ */
  IF ~~ THEN EXTERN ~KRUMM~ 0
END

IF ~~ THEN BEGIN 4 // from:
  SAY #708 /* ~Хорошо! Хочешь, чтобы тебе оторвали голову, я это сделаю!~ */
  IF ~~ THEN DO ~ActionOverride("Krumm",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.1 1.1
  SAY #709 /* ~Ну, если не собираешься помогать, то я не позволю тебе сидеть и смотреть, как мы это делаем! Ты, наверное, ограбить нас хочешь, когда мы закончим, да? Но мы с Круммом совсем не ладим с бандитами! Так ведь, Крумм?~ */
  IF ~~ THEN EXTERN ~KRUMM~ 1
END

IF ~~ THEN BEGIN 6 // from: 0.0 1.0
  SAY #710 /* ~Да! Его тут больше, чем можно себе вообразить! Мы все сегодня отправимся домой богатыми! Ты иди на ту сторону, а мы с Круммом будем рубить здесь.~ */
  IF ~~ THEN EXTERN ~KRUMM~ 2
END

IF WEIGHT #0 ~  OR(2)
Global("bd_dryad_left","AR5200",1)
Dead("CDryad")
~ THEN BEGIN 7 // from:
  SAY #711 /* ~Сокровище для всех? Нет, сокровище только для Кальдо и Крумма!~ */
  IF ~~ THEN DO ~ActionOverride("Krumm",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #5052 /* ~Да! Пора тебе исчезнуть! У нас с Круммом есть дело, которое надо закончить.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~  True()
~ THEN BEGIN 9 // from:
  SAY #6074 /* ~Отвали. Мы не хотим с тобой разговаривать.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from:
  SAY #11801 /* ~А-а-а! Это дриада! Крумм, нам пора сматываться отсюда.~ */
  IF ~~ THEN DO ~ActionOverride("KRUMM",EscapeArea())
ActionOverride("CDRYAD",Enemy())
EscapeArea()
~ EXIT
END
