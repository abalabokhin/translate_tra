// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL04.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL04~

IF ~  RandomNum(16,1)
~ THEN BEGIN 0 // from:
  SAY #62687 /* ~Нас представили? Я чувствую, что запомню кого-то из твоих, э ... лиц.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(16,2)
~ THEN BEGIN 1 // from:
  SAY #62688 /* ~В наши дни просто НЕЛЬЗЯ выходить на улицы в одиночку. Кареты - единственный безопасный способ передвигаться, но Пламенный Кулак хочет их убрать их с улиц, пока не кончится кризис. Возмутительно!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(16,3)
~ THEN BEGIN 2 // from:
  SAY #62689 /* ~Какую жизнь дает своим последователям Каэлар Аргент? Рыться в грязи с орками и другими не-до-сущностями... эх!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(16,4)
~ THEN BEGIN 3 // from:
  SAY #62690 /* ~Заставлять людей обращать внимание на твои добрые поступки бывает непросто.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(16,5)
~ THEN BEGIN 4 // from:
  SAY #62691 /* ~Оказывается, алмазная вода Амна вызывает страшную сыпь. Я больше никогда не возьму аптечку для путешествий по его совету!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(16,6)
~ THEN BEGIN 5 // from:
  SAY #62692 /* ~Вот в ЭТО сейчас одеваются люди? Кошмар.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(16,7)
~ THEN BEGIN 6 // from:
  SAY #62693 /* ~Великие герцоги ожидают дотошного отчета об этом.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(16,8)
~ THEN BEGIN 7 // from:
  SAY #62694 /* ~В мое время никто не обращался к вышестоящим без позволения. ~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(16,9)
~ THEN BEGIN 8 // from:
  SAY #62695 /* ~Последняя вотердипская мода — это просто... просто слишком.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(16,10)
~ THEN BEGIN 9 // from:
  SAY #62696 /* ~Прочь, попрошайка.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(16,11)
~ THEN BEGIN 10 // from:
  SAY #62697 /* ~Я выгляжу так, как будто у меня есть время для разговоров? Исчезни.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(16,12)
~ THEN BEGIN 11 // from:
  SAY #62698 /* ~От меня ожидают помощи беженцам? Я достаточно потерял на налогах. ~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(16,13)
~ THEN BEGIN 12 // from:
  SAY #62699 /* ~Совет должен остановить этот смехотворный «Освободительный поход». Он истощает до дна ресурсы нашего прекрасного города. ~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(16,14)
~ THEN BEGIN 13 // from:
  SAY #62700 /* ~Утром я никак не могла решить, надеть ли сегодня рубины или сапфиры. Иногда жизнь так тяжела.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(16,15)
~ THEN BEGIN 14 // from:
  SAY #62701 /* ~Извините, я опаздываю на важную встречу.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(16,16)
Global("BD_TALKING_HEADS","GLOBAL",1)
~ THEN BEGIN 15 // from:
  SAY #62701 /* ~Извините, я опаздываю на важную встречу.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(16,16)
Global("BD_TALKING_HEADS","GLOBAL",0)
~ THEN BEGIN 16 // from:
  SAY #62702 /* ~Хорошо... Как я здесь оказался?~ */
  IF ~~ THEN DO ~SetGlobal("BD_TALKING_HEADS","GLOBAL",1)
~ EXIT
END
