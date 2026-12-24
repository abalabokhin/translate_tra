// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SHOPGE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SHOPGE~

IF ~~ THEN BEGIN 0 // from:
  SAY #14135 /* ~Занимайся своими делами где-нибудь в другом месте! Мне ничего не нужно от таких, как ты!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,1)
~ THEN BEGIN 1 // from:
  SAY #14138 /* ~В последнее время дела во Вратах Балдура идут неважно. Приятно видеть новое лицо в городе.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,2)
~ THEN BEGIN 2 // from:
  SAY #14139 /* ~Думаешь, сейчас жизнь кипит во Вратах Балдура? Город кажется просто вымершим по сравнению с тем, что здесь было до начала этой нехватки железа.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,3)
~ THEN BEGIN 3 // from:
  SAY #14140 /* ~Не имеет значения, что тебе нужно, ты обязательно найдешь это во Вратах Балдура.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,4)
~ THEN BEGIN 4 // from:
  SAY #14141 /* ~Неужели я видел тебя здесь раньше? Нечасто тут можно заметить новые лица, особенно учитывая наши неприятности в последнее время.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,5)
~ THEN BEGIN 5 // from:
  SAY #14142 /* ~Жаль, что тебе не довелось увидеть Врата Балдура до того, как начались все эти неприятности. Размах торговли был потрясающим.~ */
  IF ~~ THEN EXIT
END
