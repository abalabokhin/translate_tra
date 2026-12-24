// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCHARRA.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCHARRA~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #52708 /* ~Доброго времени суток вам, <PRO_SIRMAAM>. Чем могу помочь?~ */
  IF ~~ THEN REPLY #52709 /* ~Я хочу выпить.~ */ GOTO 1
  IF ~~ THEN REPLY #52710 /* ~Расскажи мне о себе.~ */ GOTO 2
  IF ~~ THEN REPLY #52711 /* ~Что ты можешь рассказать мне об этом месте?~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0 2.0 3.0
  SAY #52712 /* ~Тебе повезло! У нас есть выпивка.~ */
  IF ~~ THEN DO ~StartStore("bd0106",LastTalkedToBy)
~ EXIT
  IF ~  TimeOfDay(NIGHT)
OR(2)
Race(Player1,HALFLING)
Race(LastTalkedToBy,HALFLING)
~ THEN DO ~StartStore("bd0106a",LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1 3.1
  SAY #52714 /* ~О ком, обо мне? Нечего рассказывать. В трактире нужен был кто-то, кто управлял бы баром, а мне нужно было несколько лишних монет в кармане. Мой мужчина — моряк, поэтому его не видно неделями. Это держит меня в тонусе и даёт возможность общаться с народом.~ */
  IF ~~ THEN REPLY #52715 /* ~Я хочу сейчас выпить.~ */ GOTO 1
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #52716 /* ~Временами тебе должно быть одиноко.~ */ GOTO 5
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #52716 /* ~Временами тебе должно быть одиноко.~ */ GOTO 4
  IF ~~ THEN REPLY #52717 /* ~Что ты можешь рассказать мне об этом трактире?~ */ GOTO 3
  IF ~~ THEN REPLY #52718 /* ~Мне пора.~ */ GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 0.2 2.3
  SAY #52719 /* ~«Три старых бочонка» — один из старейших трактиров во Вратах Балдура. Никогда не думала, что буду работать в таком шикарном месте! Нэнтрин Беллоуглим заведует этим местом.~ */
  IF ~~ THEN REPLY #52720 /* ~Интересно. Мне бы хотелось выпить сейчас, пожалуйста.~ */ GOTO 1
  IF ~~ THEN REPLY #52721 /* ~Расскажи мне о себе.~ */ GOTO 2
  IF ~~ THEN REPLY #52722 /* ~Мне пора.~ */ GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 2.2
  SAY #52723 /* ~Я не желаю этого слышать, <PRO_SIRMAAM>. Мой мужчина практически постоянно в море, но я всё равно счастлива с ним. Так ты хочешь выпить или нет?~ */
  IF ~~ THEN DO ~StartStore("bd0106",LastTalkedToBy)
~ EXIT
  IF ~  TimeOfDay(NIGHT)
OR(2)
Race(Player1,HALFLING)
Race(LastTalkedToBy,HALFLING)
~ THEN DO ~StartStore("bd0106a",LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.1
  SAY #52724 /* ~Иди ты! Я счастлива со своим мужчиной, льсти мне, если хочешь. Теперь я могу принести очаровашке выпить?~ */
  IF ~~ THEN DO ~StartStore("bd0106",LastTalkedToBy)
~ EXIT
  IF ~  TimeOfDay(NIGHT)
OR(2)
Race(Player1,HALFLING)
Race(LastTalkedToBy,HALFLING)
~ THEN DO ~StartStore("bd0106a",LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 2.4 3.2
  SAY #52725 /* ~Всего доброго.~ */
  IF ~~ THEN EXIT
END
