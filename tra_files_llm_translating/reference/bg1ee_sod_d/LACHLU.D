// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : LACHLU.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~LACHLU~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #15479 /* ~О, я лесоруб, мне работать не лень,
Работаю в ночь, а потом сплю весь день!~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #15481 /* ~Я оборотень, детка, и вот я иду!
Я оборотень, детка, и вот я иду!
...*рыгает*~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(2)
~ THEN BEGIN 2 // from:
  SAY #15482 /* ~Моя мама была овчаркой,
Мой папа из гончих был,
И когда я влюбился в тебя, моя крошка,
То как будто снова ожил...~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(3)
~ THEN BEGIN 3 // from:
  SAY #15483 /* ~Эй, всё в порядке, притворщ<MANWOMAN>... Критиковать каждый может...~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
