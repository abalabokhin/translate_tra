// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BILL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BILL~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #20583 /* ~Приветствую. Полагаю, ты идешь во дворец на коронацию Саревока? Что ж, тогда мне необходимо взглянуть на приглашение.~ */
  IF ~~ THEN REPLY #20584 /* ~У меня нет приглашения. Извиняюсь за беспокойство.~ */ GOTO 1
  IF ~  PartyHasItem("MISC78")
~ THEN REPLY #20585 /* ~Вот приглашение! Может, теперь пропустишь меня? Я тороплюсь.~ */ GOTO 2
  IF ~~ THEN REPLY #20586 /* ~Мне крайне важно попасть внутрь! Не мог бы ты просто пропустить меня?~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #20587 /* ~Тогда иди своей дорогой.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #20588 /* ~Не нужно выказывать такое нетерпение! Дай-ка я взгляну на это приглашение. Хм... да, выглядит подлинным. Хорошо, можешь войти.~ */
  IF ~~ THEN DO ~OpenDoor("DOOR0108")
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #20589 /* ~Прошу прощения, вход только по приглашениям.~ */
  IF ~~ THEN EXIT
END
