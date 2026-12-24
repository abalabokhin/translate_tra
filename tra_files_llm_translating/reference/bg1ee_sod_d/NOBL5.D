// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NOBL5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NOBL5~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7781 /* ~Что? Я очень надеюсь, что есть разъяснение этому вторжению! Изволь объясниться!~ */
  IF ~  ReactionGT(LastTalkedToBy(Myself),HOSTILE_UPPER)
~ THEN REPLY #7789 /* ~Мои извинения. Должно быть, произошла какая-то путаница с номерами комнат. Мне очень жаль.~ */ GOTO 1
  IF ~  ReactionLT(LastTalkedToBy(Myself),NEUTRAL_LOWER)
~ THEN REPLY #7790 /* ~Мои извинения. Должно быть, произошла какая-то путаница с номерами комнат. Мне очень жаль.~ */ GOTO 2
  IF ~~ THEN REPLY #7791 /* ~Просто ошибка и нет никакого повода волноваться, так что следи за своими словами, иначе мне придется запихнуть их тебе назад в глотку!~ */ GOTO 3
  IF ~~ THEN REPLY #7792 /* ~Объясниться? Ты просто напыщенный аристократ, и я собираюсь забрать твое имущество. Это достаточно понятно?~ */ GOTO 4
  IF ~~ THEN REPLY #7793 /* ~Просто знакомлюсь с соседями. Ты кто будешь?~ */ GOTO 7
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #7782 /* ~Хм. Да, хорошо, только сделай так, чтобы это не повторилось.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #7783 /* ~Так ты, должно быть, просто тупица! Если это случится снова, я потребую, чтобы тебя вышвырнули из гостиницы!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #7784 /* ~Что?! Со мной НИКОГДА еще так не обращались. Убирайся, пока я не позвал стражу, которая выпроводит тебя отсюда!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #7785 /* ~Да-а-а. Действительно, очень понятно, но этот план не слишком хорош. Если я закричу, стража услышит, и тогда тебе крышка. А если ты сейчас же развернешься и уйдешь отсюда, возможно, я ни о чём сообщать не стану.~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 5 // from:
  SAY #7786 /* ~Снова ты?! Если ты так стремишься нарваться на неприятности, почему бы тебе просто не напасть на стражу? Немедленно убирайся, пока я не поднял тревогу.~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 6 // from:
  SAY #7787 /* ~Хм, мне кажется странным, что ты опять путаешь мою комнату со своей. Пожалуйста, уходи.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.4
  SAY #7788 /* ~Меня зовут Квинси. Всё остальное — мое личное дело и тебя не касается. Уходи, пока я не сообщил страже об этом вторжении.~ */
  IF ~~ THEN EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 8 // from:
  SAY #7794 /* ~Ну, теперь, когда мы подружились, думаю, ты можешь ненадолго остаться в моей комнате.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #9137 /* ~Я не стану с тобой разговаривать после такого поступка!~ */
  IF ~~ THEN EXIT
END
