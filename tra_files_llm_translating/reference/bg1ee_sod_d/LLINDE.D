// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : LLINDE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~LLINDE~

IF ~  False()
~ THEN BEGIN 0 // from:
  SAY #14999 /* ~Привет.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 1 // from:
  SAY #15002 /* ~Пожалуй, лучник мне мог бы помочь.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 2 // from:
  SAY #15003 /* ~Я потерял свою счастливую стрелу где-то здесь и никак не могу ее найти.~ */
  IF ~~ THEN JOURNAL #15731 /* ~А вот и я, еще один ничтожный искатель приключений, ползаю по кустам и жажду встречи со счастливой стрелой какого-то незнакомца. В смысле, Ллинделлин вполне приятный парень, но... разве мне не следует отправиться на охоту за таррасками или куда-нибудь еще?~ */ EXIT
END

IF ~  False()
~ THEN BEGIN 3 // from:
  SAY #15004 /* ~Ну что, удалось найти мою стрелу?~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 4 // from:
  SAY #15005 /* ~Отлично, спасибо. Вот, позволь дать тебе кое-что взамен... Удачной охоты.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 5 // from:
  SAY #15006 /* ~Я знаю, это звучит глупо, но мне было как-то не по себе без своей счастливой стрелы. Вот, позволь дать тебе кое-что взамен. Они прекрасно подходят для пробивания толстых шкур.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 6 // from:
  SAY #15007 /* ~Моя счастливая стрела! Может, другие и летят точнее или наносят больше урона, но без своей счастливой стрелы я с тем же успехом мог бы размахивать дубиной. Вот, позволь дать тебе несколько стрел взрыва. Никакого подвоха, они действительно взрываются!~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 7 // from:
  SAY #15008 /* ~О, вот это будет здорово.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 8 // from:
  SAY #15009 /* ~Как те стрелы, что я дал тебе?~ */
  IF ~~ THEN EXIT
END
