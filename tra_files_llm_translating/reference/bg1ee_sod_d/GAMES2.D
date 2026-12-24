// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : GAMES2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~GAMES2~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8362 /* ~За столами народу стало гораздо больше с тех пор, как началась эта нехватка железа. Отчаявшиеся неудачники без надежды и работы. Я бы пожалел их... но их боль доставляет пищу на мой стол. Давай сыграй, в моем заведении всё по-честному!~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #8363 /* ~Играй или отойди, мне надо деньги брать, э-э... в смысле, зарабатывать.~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 2 // from:
  SAY #8364 /* ~Заходите и сыграйте, дамы и господа! Это честный игровой дом и у каждого есть шанс разбогатеть! Тот, кто посмеет утверждать обратное, познакомится с топором трактирщика!~ */
  IF ~~ THEN EXIT
END
