// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDLUGG.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDLUGG~

IF ~  Global("bd_phossey_plot","global",2)
~ THEN BEGIN 0 // from:
  SAY #38123 /* ~Ох! Освободители зашли с тыла!~ */
  IF ~~ THEN REPLY #38124 /* ~Я не крестоносец. Я <CHARNAME>. Я здесь, чтобы помочь.~ */ DO ~SetGlobal("bd_phossey_plot","global",3)
~ EXTERN ~BDPHOSSE~ 9
  IF ~~ THEN REPLY #38125 /* ~Крестоносец? Я? Маловероятно. Я <CHARNAME>, спасите<PRO_SONDAUGHTER> Врат Балдура.~ */ DO ~SetGlobal("bd_phossey_plot","global",3)
~ EXTERN ~BDPHOSSE~ 12
  IF ~~ THEN REPLY #38126 /* ~Если бы я был<PRO_HIMHER> крестоносцем, ты была бы уже мертва. Я <CHARNAME>. Де Ленси прислал меня помочь тебе со стеной.~ */ DO ~SetGlobal("bd_phossey_plot","global",3)
~ EXTERN ~BDPHOSSE~ 9
END

IF ~  Global("bd_phossey_plot","global",3)
~ THEN BEGIN 1 // from:
  SAY #38159 /* ~Я не хочу умирать. Я не хочу умирать. Пожалуйста, помоги мне выжить, пожалуйста.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_phossey_plot","global",4)
~ THEN BEGIN 2 // from:
  SAY #38162 /* ~О боги, о боги, мы умрем, мы все умрем.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_phossey_plot","global",7)
~ THEN BEGIN 3 // from:
  SAY #38172 /* ~АХ! Освободители!~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #38173 /* ~Оу. Это ты. Э-э-э... привет.~ */
  IF ~~ THEN EXIT
END
