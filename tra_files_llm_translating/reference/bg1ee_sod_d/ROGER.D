// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : ROGER.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~ROGER~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #17942 /* ~Жаль, что моя работа не позволяет мне спокойно побеседовать, но это очень важная работа. Сообщение необходимо доставить, будь то дождь, жара или гибберлинги. Амну надоели обвинения в подготовке вторжения, и они требует компенсации у Великих Герцогов Врат Балдура. А им это совсем не понравится! Дорогу!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
