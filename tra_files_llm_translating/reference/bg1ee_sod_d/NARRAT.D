// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NARRAT.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NARRAT~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #20669 /* ~Тебе удалось открыть затвор и затопить шахты Клоаквуда. С трудом спасшись от хлынувшей воды, тебя переполняет гордость за то, что Железному Трону был нанесен тяжелый удар. Ты чувствуешь вину за гибель рабочих, которых смыло бурным потоком, но утешаешь себя тем, что выбор был невелик.~ */
  IF ~~ THEN DO ~DestroySelf()
~ EXIT
END
