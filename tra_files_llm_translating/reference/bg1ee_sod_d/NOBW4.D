// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NOBW4.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NOBW4~

IF ~~ THEN BEGIN 0 // from:
  SAY #7769 /* ~О, да, дорогой, они КРАЙНЕ замкнуты.~ */
  IF ~~ THEN REPLY #7773 /* ~Они ведут здесь достаточно уединенный образ жизни и не привыкли к обилию гостей. Вы, пожалуй, немного... ярче, чем те, кого они обычно видят.~ */ GOTO 1
  IF ~  ReactionLT(LastTalkedToBy(Myself),FRIENDLY_LOWER)
~ THEN REPLY #7774 /* ~Следи за своим языком! Это место было моим домом большую часть моей жизни, и я не позволю так неуважительно к ним относиться в их же собственной крепости!~ */ GOTO 2
  IF ~  ReactionGT(LastTalkedToBy(Myself),NEUTRAL_UPPER)
~ THEN REPLY #7775 /* ~Следи за своим языком! Это место было моим домом большую часть моей жизни, и я не позволю так неуважительно к ним относиться в их же собственной крепости!~ */ EXTERN ~NOBL4~ 2
  IF ~  ReactionLT(LastTalkedToBy(Myself),FRIENDLY_LOWER)
~ THEN REPLY #7776 /* ~О, мне бы не хотелось, чтобы это беспокоило вас, миледи. Возможно, они не привыкли к такому богатству, как ваше. Вы ведь весьма обеспеченны, не так ли? И при вас всегда полно дорогих украшений?~ */ EXTERN ~NOBL4~ 4
  IF ~  ReactionGT(LastTalkedToBy(Myself),NEUTRAL_UPPER)
~ THEN REPLY #7777 /* ~О, мне бы не хотелось, чтобы это беспокоило вас, миледи. Возможно, они не привыкли к такому богатству, как ваше. Вы ведь весьма обеспеченны, не так ли? И при вас всегда полно дорогих украшений?~ */ GOTO 3
  IF ~~ THEN REPLY #7778 /* ~Возможно, они и не были так дружелюбны, как могли бы, но ведь вы ДЕЙСТВИТЕЛЬНО незнакомцы, пришедшие в их дом.~ */ EXTERN ~NOBL4~ 6
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #7770 /* ~Ярче? Дорогой, может быть, нам стоит одеваться попроще, чтобы не слишком выделяться?~ */
  IF ~~ THEN EXTERN ~NOBL4~ 1
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #7771 /* ~Ну что ж! По крайней мере, монахи выражали свое неодобрение МОЛЧА. Мда!~ */
  IF ~~ THEN EXTERN ~NOBL4~ 3
END

IF ~~ THEN BEGIN 3 // from: 0.4
  SAY #7772 /* ~Может быть, дело в этом? Возможно, им показалось, что мы хвастаемся. Дорогой, пожалуй, я запру все свои драгоценности под замок в комнате, чтобы снова их не обидеть.~ */
  IF ~~ THEN EXTERN ~NOBL4~ 5
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 4 // from:
  SAY #7779 /* ~Ох! Хоть я и считаю тебя милашкой, не думаю, что Турстону понравится, если ко мне будет подкатывать незнаком<MALEFEMALE>.~ */
  IF ~~ THEN EXIT
END

IF ~  !StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #9130 /* ~Будет гораздо лучше, если ты оставишь меня в покое!~ */
  IF ~~ THEN EXIT
END
