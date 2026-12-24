// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL09.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL09~

IF ~  RandomNum(13,1)
~ THEN BEGIN 0 // from:
  SAY #62778 /* ~Назад! Не толкаться!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,2)
~ THEN BEGIN 1 // from:
  SAY #62779 /* ~Совет услышал твои мольбы. А теперь убирайся!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,3)
~ THEN BEGIN 2 // from:
  SAY #62780 /* ~Откуда берутся эти люди? Освободительный поход, должно быть, движется быстрее, чем мы думаем.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,4)
~ THEN BEGIN 3 // from:
  SAY #62781 /* ~Если толпа не успокоится, мы начнем аресты.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,5)
~ THEN BEGIN 4 // from:
  SAY #62782 /* ~Может они и беженцы, но это не дает им права разрушать чужие жизни.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,6)
~ THEN BEGIN 5 // from:
  SAY #62783 /* ~Здания Железного трона отданы для размещения беженцев, но у нас заканчивается место.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,7)
~ THEN BEGIN 6 // from:
  SAY #62784 /* ~Я слышал шесть разных бардов вместе написали песню, чтобы собрать денег для беженцев.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,8)
~ THEN BEGIN 7 // from:
  SAY #62785 /* ~Стоять!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,9)
~ THEN BEGIN 8 // from:
  SAY #62786 /* ~Успокойтесь. Герцоги работают над улучшением ситуации. Им нужно время, так дайте его им, прокляни вас боги!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,10)
~ THEN BEGIN 9 // from:
  SAY #62787 /* ~Толпа продолжает расти, как клубы мух над трупом.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,11)
~ THEN BEGIN 10 // from:
  SAY #62788 /* ~Вы с трудом пробираетесь по забитым улицам.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,12)
~ THEN BEGIN 11 // from:
  SAY #62789 /* ~Герцоги не могут покинуть дворец, минуя толпу.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,13)
~ THEN BEGIN 12 // from:
  SAY #62790 /* ~Вы видели сборища таких размеров только во врем фестивалей.~ */
  IF ~~ THEN EXIT
END
