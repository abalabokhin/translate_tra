// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FTOBE2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FTOBE2~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 5 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8035 /* ~А-а-а! По какому праву ты находишься в моем доме?!~ */
  IF ~~ THEN REPLY #8040 /* ~Извиняюсь за вторжение, но мне просто было интересно, чем ты занята.~ */ GOTO 1
  IF ~~ THEN REPLY #8041 /* ~Побереги дыхание, я не собираюсь причинять тебе вред.~ */ GOTO 2
  IF ~~ THEN REPLY #8042 /* ~По праву того, кто сильнее! И думаю, тебе лучше посодействовать, пока я буду собирать твои ценности.~ */ GOTO 3
  IF ~~ THEN REPLY #8043 /* ~Приношу свои извинения! Похоже, я не по адресу. Я уже ухожу.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #8036 /* ~Чем я занимаюсь, не твое дело! Уходи немедленно, иначе я позову стражу!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #8037 /* ~Тогда оставь в покое меня и мою семью! Тебя в мой дом никто не приглашал, так что уходи!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #8038 /* ~Я ничего не могу сделать, чтобы остановить тебя, но я могу позвать тех, кто сумеет с тобой справиться. Уходи сейчас же, иначе тобой займется стража.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #8039 /* ~Вот и хорошо! Если бы мой муж застал тебя здесь, он бы тебя точно прикончил!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #8044 /* ~Я простая городская девушка и думаю, что мои знания окажутся бесполезными для искателей приключений, вроде тебя.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  True()
~ THEN BEGIN 6 // from:
  SAY #8045 /* ~Я уже говорила. Нечего тебе здесь делать! А теперь, убирайся!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #9066 /* ~Тебе здесь больше не рады!~ */
  IF ~~ THEN EXIT
END
