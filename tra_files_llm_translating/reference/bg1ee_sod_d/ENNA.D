// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : ENNA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~ENNA~

IF ~  False()
~ THEN BEGIN 0 // from:
  SAY #14220 /* ~Кыш! Это не твои куры! Эрлин! Эрлин, кто-то гоняется за нашими курами!~ */
  IF ~~ THEN REPLY #14360 /* ~Я знаю твои тайны, старая ведьма. Может быть, и в твоей глотке что-нибудь есть!~ */ GOTO 7
  IF ~~ THEN REPLY #14361 /* ~Это мое с курами дело, мадам, и я хочу очень вежливо попросить вас не вмешиваться.~ */ EXIT
END

IF ~  False()
~ THEN BEGIN 1 // from:
  SAY #14223 /* ~Что тебе нужно?~ */
  IF ~~ THEN REPLY #14224 /* ~Можешь рассказать, как добраться до Берегоста?~ */ GOTO 2
  IF ~~ THEN REPLY #14225 /* ~Сколько ты просишь за этих кур?~ */ GOTO 3
  IF ~~ THEN REPLY #14226 /* ~Кто владеет фермой к востоку отсюда?~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #14227 /* ~Никогда не бывала там.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #14228 /* ~Они не продаются.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #14229 /* ~Так ведь это ферма Джеба. От этого негодяя никогда добра не было. Во всяком случае, с тех пор, как умерла его жена.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 5 // from:
  SAY #14230 /* ~Пожалуйста, оставь нас. Здесь и так слишком много смертей повсюду.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 6 // from:
  SAY #14231 /* ~Не представляю, что могло бы тебя так заинтересовать, <BROTHERSISTER>. Поговори лучше с Эрлином.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.0
  SAY #14376 /* ~Убирайся с моей фермы, бездельн<MANWOMAN>!~ */
  IF ~~ THEN EXIT
END
