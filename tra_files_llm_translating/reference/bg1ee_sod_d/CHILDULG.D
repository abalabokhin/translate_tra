// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : CHILDULG.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~CHILDULG~

IF ~  RandomNum(5,1)
~ THEN BEGIN 0 // from:
  SAY #21305 /* ~Мама говорит, что искатели приключений — вонючие орочьи прихвостни, которых нужно отлавливать и убивать, как волков.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,2)
~ THEN BEGIN 1 // from:
  SAY #21306 /* ~Моя мама говорит, что так называемые герои — это воры, убийцы, насильники, мародеры, ненавистники кобольдов, плохие повара, отбросы общества, любители избивать собак, взяточники, хулиганы, подонки и вообще полные неудачники.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,3)
~ THEN BEGIN 2 // from:
  SAY #21307 /* ~Мама говорит, что искатели приключений лишены всего, что могло бы сделать их ценными членами общества, и поэтому с ними нужно обращаться, как с собаками, которыми они и являются.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,4)
~ THEN BEGIN 3 // from:
  SAY #21309 /* ~Однажды мама сказала, что если ты становишься искателем приключений, это верный признак того, что твои папа и мама являются друг другу еще и братом и сестрой.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,5)
~ THEN BEGIN 4 // from:
  SAY #21310 /* ~Моя мама — госпожа Маллори, одна из самых уважаемых жительниц Бороды Улгота.~ */
  IF ~~ THEN EXIT
END
