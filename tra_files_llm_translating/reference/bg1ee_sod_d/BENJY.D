// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BENJY.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BENJY~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #20517 /* ~Что это за глупость?! Ты пытаешься взять приступом здание Пламенного Кулака?! Тебе не найти здесь друзей, <CHARNAME>! Пламенным Кулаком теперь командует Анджело. По новому приказу Анджело, друзья герцога Эльтана могут ожидать лишь смерти. К оружию, к оружию! <CHARNAME> собирается штурмовать здание!~ */
  IF ~~ THEN DO ~CreateCreature("FLAMANG",[1227.821],S)
CreateCreature("FLAMANG",[1180.883],S)
CreateCreature("FLAMANG",[1094.901],S)
CreateCreature("FLAMANG",[1371.943],S)
CreateCreature("FLAMANG",[1277.991],S)
ActionOverride("DICKSMOK",Enemy())
Enemy()
~ EXIT
END
