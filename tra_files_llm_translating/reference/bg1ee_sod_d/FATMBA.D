// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FATMBA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FATMBA~

IF ~  RandomNum(4,1)
~ THEN BEGIN 0 // from:
  SAY #13983 /* ~Я не толстый, просто у меня кости широкие! Широченные, если быть точным. Необычайно крупные кости, каких никто никогда не видывал у существ без хобота и дыхала.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 1 // from:
  SAY #13984 /* ~Мне хотелось бы помочь тебе, <GIRLBOY>, но сегодня я пропустил завтрак и теперь никак не могу собраться с мыслями. Силы меня покидают.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,2)
~ THEN BEGIN 2 // from:
  SAY #13985 /* ~Уходи, иначе стража сварит тебя в кипящем масле! Или, может быть... сделает из тебя фрикасе... под великолепным розовым соусом из белого вина с маленькими хлебными палочками, которые та-а-акие вкусные. Ням-ням.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,3)
~ THEN BEGIN 3 // from:
  SAY #13986 /* ~Во мне живет утонченная личность, которая так хочет выбраться наружу, что аж кричит. Впрочем, так ей и надо. Не стоило слоняться рядом с буфетом.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,4)
~ THEN BEGIN 4 // from:
  SAY #13988 /* ~Ох, эта нехватка железа просто УЖАСНА! Если бы не столовое серебро, не знаю, как бы я выжил.~ */
  IF ~~ THEN EXIT
END
