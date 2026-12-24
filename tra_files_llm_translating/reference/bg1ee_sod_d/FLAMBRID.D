// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FLAMBRID.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FLAMBRID~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #20556 /* ~Извини, путешественн<MANWOMAN>, но вход во Врата Балдура закрыт. После всех инцидентов с бандитами в окрестностях мы вынуждены держать ворота запертыми. Если вернешься позже, быть может, что-нибудь изменится, и город вновь будет открыт для всех.~ */
  IF ~~ THEN REPLY #20557 /* ~Это же Врата Балдура! Вас же защищает могучий Пламенный Кулак. С чего вам бояться вторжения каких-то бандитов?~ */ GOTO 1
  IF ~~ THEN REPLY #20559 /* ~Всё понятно. Вернусь чуть позже.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #20560 /* ~В целом, ты говоришь верно, но сейчас большая часть Пламенного Кулака отправлена на юг, и Великие Герцоги считают, что город уязвим. Прошу прощения за неудобство, но я ничего не могу поделать.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #20561 /* ~Удачи тебе в путешествиях.~ */
  IF ~~ THEN EXIT
END
