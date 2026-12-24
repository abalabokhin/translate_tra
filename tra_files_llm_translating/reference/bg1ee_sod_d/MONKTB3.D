// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MONKTB3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MONKTB3~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #31126 /* ~Взаимодействия с окружающими по умолчанию заключаются в разговоре, если объект нейтрален, и в атаке, если объект враждебен. Чтобы поговорить с нейтральным персонажем (обозначается голубым кругом), нужно просто нажать на него. Но перед этим нужно выбрать одного из своих персонажей для разговора. Чтобы пообщаться с враждебным персонажем, нужно нажать значок «Разговор» и нажать на противника. Чтобы атаковать нейтрального персонажа, нужно выбрать значок с оружием и нажать на объект.~ */
  IF ~~ THEN EXIT
END
