// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : KESTOR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~KESTOR~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #17430 /* ~Если твои хождения по этой ЧАСТНОЙ комнате закончились, пожалуйста, не стесняйся и УБИРАЙСЯ отсюда куда подальше!~ */
  IF ~  False()
~ THEN EXIT
  IF ~~ THEN REPLY #17431 /* ~Приношу свои глубочайшие извинения. Мне просто хотелось узнать, по какому поводу проводится ваша встреча.~ */ GOTO 1
  IF ~~ THEN REPLY #17432 /* ~Слишком громкие слова для такого жалкого создания. Я хожу там, где пожелаю.~ */ GOTO 3
  IF ~~ THEN REPLY #17433 /* ~Уверяю тебя, это случайность, мне была нужна совсем другая комната. Одно мгновение, и я уже ухожу.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #17434 /* ~Если бы мы хотели, чтобы повод нашей встречи был известен публике, мы повесили бы на дверь объявление, но даже тогда тебе нельзя было бы входить в эту комнату. Драться в этой крепости запрещено, но если ты немедленно не уберешься, мне придется преподнести тебе следующее предупреждение на острие своего клинка!~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 2 // from:
  SAY #17435 /* ~Я предупреждал тебя, но, похоже, твоя тупая башка этого не понимает, и ты продолжаешь совать свой нос туда, куда тебе не следует! Что ж, так и быть!~ */
  IF ~~ THEN DO ~ActionOverride("Bruno",Enemy())
ActionOverride("Rieltar",Enemy())
ActionOverride("Tuth",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #17436 /* ~Ты угрожаешь мне? Вот это дерзость! Оцени свои шансы, тупица, и вали, пока еще можешь!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #17437 /* ~Совсем другая комната? Я закрою глаза на твое вторжение, если ты немедленно свалишь отсюда! Считай, что тебя предупредили!~ */
  IF ~~ THEN EXIT
END
