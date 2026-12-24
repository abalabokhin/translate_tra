// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NOBW5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NOBW5~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8239 /* ~Большая честь присутствовать здесь по такому поводу. Этот Саревок — прекрасный молодой человек.~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #8240 /* ~Я думала, на вечере будут только приглашенные. Кто впустил сюда такое отребье?~ */
  IF ~~ THEN EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #8241 /* ~Здесь ходит немало слухов. Большинство из них о Саревоке. Это вполне очевидно, что он станет следующим Великим Герцогом, но главная новость, что он задумал войну... с Амном.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27327 /* ~Возвышение Саревока
На церемонии во Дворце ходит множество слухов. Большинство присутствующих считает, что Саревок станет следующим Великим Герцогом. Кроме того, они полагают, что его первым действием, как герцога, будет объявление войны Амну.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #9129 /* ~Не смей больше подходить ко мне!~ */
  IF ~~ THEN EXIT
END
