// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : CHILNA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~CHILNA~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #3 /* Triggers after states #: 5 3 2 even though they appear after this state */
~  RandomNum(3,1)
~ THEN BEGIN 0 // from:
  SAY #290 /* ~Я очень долго вел себя хорошо и теперь могу пойти на ярмарку!~ */
  IF ~~ THEN JOURNAL #5815 /* ~К востоку от Нашкеля сейчас проходит карнавал. Там собирается много народу.~ */ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 7 5 3 2 even though they appear after this state */
~  RandomNum(3,2)
~ THEN BEGIN 1 // from:
  SAY #291 /* ~Папа остался в шахтах, но мама говорит, что теперь он с Всевышней Матерью.~ */
  IF ~~ THEN JOURNAL #26912 /* ~Неприятности в регионе
Что-то убивает рабочих в шахтах. Стража Амна не в состоянии остановить это.~ */ EXIT
  IF ~  GlobalGT("chapter","GLOBAL",2)
~ THEN EXIT
END

IF WEIGHT #0 ~  False()
~ THEN BEGIN 2 // from:
  SAY #292 /* ~Мама просила не разговаривать с незнакомыми.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  False()
~ THEN BEGIN 3 // from:
  SAY #293 /* ~Ты смешно выглядишь.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #6104 /* ~Я слышал о тебе! Я тоже хочу стать героем, как ты, когда вырасту.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #6105 /* ~Я просто ребенок. Я люблю печенье, люблю игрушки, и еще много чего люблю, но тебе же это не интересно, правда?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #8960 /* ~Отстань от меня! Ты злюка!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~  RandomNum(3,3)
~ THEN BEGIN 7 // from:
  SAY #17965 /* ~Капитан Брейг пропал несколько дней назад. Мама и папа говорят, что он спятил. Иногда мне кажется, что по ночам он бродит в лесу неподалеку от нашего дома, но я очень боюсь выходить на улицу.~ */
  IF ~~ THEN EXIT
END
