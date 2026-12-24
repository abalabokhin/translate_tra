// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MONKEN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MONKEN~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7410 /* ~Кража в священных стенах Кендлкипа?! Это величайшее богохульство. Для тебя есть только один способ загладить свою вину. Отдай всё золото, которое у тебя есть, чтобы оно было использовано на благо библиотеки.~ */
  IF ~  PartyGoldGT(0)
~ THEN REPLY #7411 /* ~Похоже, у меня нет выбора, вот все мои деньги.~ */ DO ~TakePartyGold(1000000)
Shout(2)
ActionOverride("WATCHN2",EscapeArea())
ActionOverride("WATCHN3",EscapeArea())
EscapeArea()
~ EXIT
  IF ~~ THEN REPLY #7412 /* ~Да пошел ты, наглый плешивый девственник.~ */ DO ~Shout(1)
Enemy()
~ EXIT
  IF ~~ THEN REPLY #16356 /* ~У меня нет золота. Нельзя ли просто простить меня и забыть об этом?~ */ GOTO 3
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 1 // from:
  SAY #7413 /* ~Даже не смотря на то, что мы с тобой хорошие друзья, я не могу раскрыть тебе секреты нашей великой библиотеки.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9154 /* ~Здесь у тебя нет друзей! Проваливай!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #16357 /* ~Ах ты, мошенн<MANWOMAN>! Даже твой уважаемый отец не спасет тебя от наказания!~ */
  IF ~~ THEN DO ~Shout(1)
Enemy()
~ EXIT
END
