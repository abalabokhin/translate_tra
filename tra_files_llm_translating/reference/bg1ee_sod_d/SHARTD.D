// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SHARTD.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SHARTD~

IF ~~ THEN BEGIN 0 // from:
  SAY #3367 /* ~Я не очень люблю все эти дурацкие любезности, но лучше бы знать, вместе с кем придется сражаться бок о бок. Я Шар-Тил, и по эту сторону Вотердипа не найти более умелой мечницы. Мне хорошо заплатили за то, чтобы я пришла сюда, но чем раньше мы покончим с этим, тем лучше. Похоже, этих глупых монахов донимает какая-то дикая собака или что-то подобное. Я предпочитаю сталкиваться с более сложными обстоятельствами. Жизнь становится интересней, когда сокрушаешь своих врагов.~ */
  IF ~~ THEN EXTERN ~SATOS~ 5
END

IF ~~ THEN BEGIN 1 // from:
  SAY #3368 /* ~Лесть ничего тебе не даст.~ */
  IF ~~ THEN EXTERN ~YESLID~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #3369 /* ~Кобольды? Таким малым числом они никогда бы не приблизились к укрепленной цитадели. У них кишка тонка, противостоять врагу с численным преимуществом. Странно...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #3312 /* ~Наглый глупец! Этот гном был слегка не в своем уме, но теперь наш отряд неполон! Без него мы слабее!~ */
  IF ~~ THEN EXTERN ~AJANTD~ 7
END
