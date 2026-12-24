// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDDCLER.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDDCLER~

IF ~  RandomNum(8,1)
~ THEN BEGIN 0 // from:
  SAY #63887 /* ~Думатойн увидит нас сквозь этот кошмар.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,2)
~ THEN BEGIN 1 // from:
  SAY #63888 /* ~Боюсь, что Хранитель не посмотрит на это с одобрением.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,3)
~ THEN BEGIN 2 // from:
  SAY #63889 /* ~На что ты смотришь? Э-э, я имею в виду, что Думатойн благословит тебя.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,4)
OR(3)
Race(Player1,DWARF)
Race(Player1,GNOME)
Race(Player1,HALFLING)
~ THEN BEGIN 3 // from:
  SAY #63890 /* ~Выше топор, друг.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,5)
~ THEN BEGIN 4 // from:
  SAY #63891 /* ~Выше голову, крепче молот.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,6)
~ THEN BEGIN 5 // from:
  SAY #63892 /* ~Святой металл, святая задница...~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,4)
!Race(Player1,DWARF)
!Race(Player1,GNOME)
!Race(Player1,HALFLING)
~ THEN BEGIN 6 // from:
  SAY #63893 /* ~Как там погода? ГАВ!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,7)
~ THEN BEGIN 7 // from:
  SAY #63894 /* ~Я не могу поверить, что это произошло с Колдхертом. Нет Колдхерта...~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,8)
~ THEN BEGIN 8 // from:
  SAY #63895 /* ~Думатойн укрепил мою душу, но выпить я могу.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #64708 /* ~Вот уж не думал, что я буду так рад видеть твою отвратительную физиономию, Семал! Удивительно, как убийство братьев живыми мертвецами меняет точку зрения. Рад, что ты опять с нами, отвратительная ты глыба.~ */
  IF ~~ THEN EXTERN ~BDSEMAHL~ 10
END
