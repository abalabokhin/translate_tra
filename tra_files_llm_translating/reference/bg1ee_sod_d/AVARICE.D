// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : AVARICE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~AVARICE~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from: 3.0
  SAY #22356 /* ~Я — проклятие воина
Я краду его будущее
Я порочу его прошлое
Чем больше он имеет, тем меньшим оно кажется
Он становится рабом
Сверкающих вещей~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #22357 /* ~Но меня одолевает голод... Накорми меня тем, что блестит сильнее всего остального.~ */
  IF ~~ THEN DO ~SetGlobal("Avarice","GLOBAL",1)
~ UNSOLVED_JOURNAL #26855 /* ~Четверо караульных
Мне повстречался странный фантом. Вот что он сказал:

Я — проклятие воина
Я краду его будущее
Я порочу его прошлое
Чем больше он имеет, тем меньшим оно кажется
Он становится рабом
Сверкающих вещей
Но меня одолевает голод... Накорми меня тем, что блестит сильнее всего остального.

Мне нужно миновать этих четверых караульных, чтобы спуститься на нижний уровень. Предполагаю, у одного из них должен быть охранный камень, необходимый для управления подъемником, который они стерегут. Что же такое блестящее нужно этому караульному? Золото? Драгоценные камни? Мне надо разгадать эту загадку, чтобы пройти дальше.~ */ EXIT
END

IF ~  PartyHasItem("misc1j")
~ THEN BEGIN 2 // from:
  SAY #22358 /* ~Тебе удалось разгадать загадку. Я — АЛЧНОСТЬ. И я принесу тебе погибель в этом проклятом месте.~ */
  IF ~~ THEN DO ~TakePartyItem("misc1j")
SetGlobal("Avarice","GLOBAL",2)
AddexperienceParty(2000)
DestroySelf()
~ EXIT
END

IF ~  Global("Avarice","GLOBAL",1)
!PartyHasItem("misc1j")
~ THEN BEGIN 3 // from:
  SAY #22359 /* ~У тебя еще нет того, что мне нужно.~ */
  IF ~~ THEN GOTO 0
END
