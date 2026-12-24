// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : PROST3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~PROST3~

IF ~  Gender(LastTalkedToBy,MALE)
~ THEN BEGIN 0 // from:
  SAY #8233 /* ~Прошу прощения, милорд, но мои услуги на сегодня уже зарезервированы.~ */
  IF ~~ THEN EXIT
END

IF ~  Gender(LastTalkedToBy,FEMALE)
~ THEN BEGIN 1 // from:
  SAY #8234 /* ~О, дорогуша, ты, наверное, ищешь Шванца. Он где-то тут шатается.~ */
  IF ~~ THEN EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #8235 /* ~Не так давно, дорогуша, мужчина по имени Яго начал снимать здесь комнату каждую ночь. Стал, можно сказать, постоянным клиентом. Хотя в последнее время его всё больше клонит к насилию. Он вроде бы маг, так что никто не хочет иметь с ним дело. За твоими плечами ведь не один геройский поступок, любовь моя, так почему бы тебе не разобраться с ним?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #9103 /* ~Ты ничего от меня не получишь!~ */
  IF ~~ THEN EXIT
END
