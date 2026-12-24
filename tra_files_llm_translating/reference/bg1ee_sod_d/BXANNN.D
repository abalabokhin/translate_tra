// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BXANNN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BXANNN~

IF ~  InteractingWith("Eldoth")
RandomNum(2,1)
~ THEN BEGIN 0 // from:
  SAY #14386 /* ~Элдот, отойди подальше. Твое зловоние действует мне на нервы.~ [XANNN27] */
  IF ~~ THEN EXIT
END

IF ~  InteractingWith("Eldoth")
RandomNum(2,2)
~ THEN BEGIN 1 // from:
  SAY #14387 /* ~Элдот, ты мог бы быть повежливее со своими компаньонами?~ [XANNN28] */
  IF ~~ THEN EXIT
END

IF ~  InteractingWith("Eldoth")
~ THEN BEGIN 2 // from:
  SAY #14388 /* ~Сделай нам всем одолжение, Элдот, сдохни в следующем бою.~ [XANNN29] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #14389 /* ~Аянтис, ты никогда не задумывался, сколь пусты твои убеждения?~ [XANNN30] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #14390 /* ~Похоже, наш убежденный приверженец самоубийств Аянтис живет в черно-белом мире.~ [XANNN31] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #14395 /* ~~ */
  IF ~~ THEN EXIT
END
