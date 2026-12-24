// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FARM5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FARM5~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #3991 /* ~Эй! Ты кто?~ */
  IF ~~ THEN REPLY #3993 /* ~Я работаю по найму.~ */ GOTO 1
  IF ~~ THEN REPLY #3994 /* ~Я странствую в поисках приключений.~ */ GOTO 2
  IF ~~ THEN REPLY #3995 /* ~Я просто путешествую.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #3992 /* ~Наемн<MANWOMAN>, значит. Уж не знаю, что ты делаешь в этих краях, но, надеюсь, не содействуешь загрязнению этого района. Кто-то здорово подпортил природную красоту, и рано или поздно этому кому-то придется за это ответить!~ */
  IF ~~ THEN DO ~EscapeArea()
~ JOURNAL #6601 /* ~Фермер, который повстречался мне в Лесу Острых Зубов, сказал, что кто-то загрязняет этот лес.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #4000 /* ~Никогда раньше не встречал искателей приключений. Ну, раз так, возможно, тебе удастся выяснить, кто сбрасывает мусор в близлежащие озера. Узнай, кто всему виной, и положи этому конец, раз и навсегда.~ */
  IF ~~ THEN DO ~EscapeArea()
~ JOURNAL #6601 /* ~Фермер, который повстречался мне в Лесу Острых Зубов, сказал, что кто-то загрязняет этот лес.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #4004 /* ~Ага, если ты просто путешественн<MANWOMAN>, то я — Эльминстер собственной персоной. Засран<MALEFEMALE>.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #6144 /* ~Извини, но мне пора идти. Жена, наверное, меня уже заждалась.~ */
  IF ~~ THEN EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #6145 /* ~Я всего лишь простой фермер и почти ничего не знаю.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #8987 /* ~Убирайся с глаз моих! Я ничего для тебя делать не буду!~ */
  IF ~~ THEN EXIT
END
