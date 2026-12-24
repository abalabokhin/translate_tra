// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCRUS29.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCRUS29~

IF ~  RandomNum(8,1)
~ THEN BEGIN 0 // from:
  SAY #62932 /* ~Пока мне платят, я буду сражаться с тем, на кого укажут.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,2)
~ THEN BEGIN 1 // from:
  SAY #62933 /* ~Просто отдайте приказ, и я выполню его.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,3)
~ THEN BEGIN 2 // from:
  SAY #62934 /* ~Все здесь выглядят загипнотизированными Каэлар. ~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,4)
~ THEN BEGIN 3 // from:
  SAY #62935 /* ~Конечно, мне нравится Освободительный поход. Они платят вперёд.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,5)
~ THEN BEGIN 4 // from:
  SAY #62936 /* ~Мы, наемники, забираем добычу после того, как захватим город, как только командиры разделят припасы.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,6)
~ THEN BEGIN 5 // from:
  SAY #62937 /* ~Будем делать эту работу, пока не подвернется получше.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,7)
~ THEN BEGIN 6 // from:
  SAY #62938 /* ~Мы много деремся в Освободительном походе. Я люблю драться.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,8)
~ THEN BEGIN 7 // from:
  SAY #62939 /* ~Когда нас ранят в бою, вокруг всегда много священников, чтобы залатать нас!~ */
  IF ~~ THEN EXIT
END
