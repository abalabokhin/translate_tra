// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : WELT.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~WELT~

IF ~  False()
~ THEN BEGIN 0 // from:
  SAY #15098 /* ~Это со мной что-то не так, Пуч, или все искатели приключений в последнее время такие уродливые?~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 1 // from:
  SAY #15099 /* ~Привет. Я Велт. Пса зовут Пуч. Он голоден. Можешь принести крыс?~ */
  IF ~~ THEN JOURNAL #15741 /* ~Велт, один тип из трущоб Врат Балдура, который овладел искусством использования односложных слов и который выглядит, нет, даже пахнет, как огр, попросил меня собрать крыс для его пса по кличке Пуч. Он не похож на того, кому можно ответить нет...~ */ EXIT
END

IF ~  False()
~ THEN BEGIN 2 // from:
  SAY #15102 /* ~Много крыс. Пуч любит крыс. Вот, держи варежки Велта.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 3 // from:
  SAY #15104 /* ~Нужно больше крыс. Пуч любит крыс.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 4 // from:
  SAY #15105 /* ~Смотри, Пуч! Теперь у Велта есть <GIRLBOY>!~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 5 // from:
  SAY #15106 /* ~Ты заставляешь Велта З-ЗЛИТЬСЯ!~ */
  IF ~~ THEN EXIT
END
