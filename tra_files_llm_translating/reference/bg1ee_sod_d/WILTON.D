// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : WILTON.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~WILTON~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 2 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
Global("GaveAnkheg","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #106 /* ~Постой-ка, юное создание, ведь мне известно, что тебе удалось сделать для старого Бруна. Разговоры об этом меня в краску вогнали, ведь я сам не пытался ему помочь. Приятно осознавать, что до сих пор попадаются те, кто готов пройти лишнюю милю ради кого-то другого, даже ради чужака. Возьми эту семейную реликвию, это тебе за труды. Мне теперь не особенно-то до семьи, а тебе наверняка пригодится. Благодаря тебе у старика появилась надежда, что не перевелись еще достойные личности.~ */
  IF ~~ THEN DO ~GiveItem("CLCK03",LastTalkedToBy)
~ JOURNAL #5833 /* ~Некто по имени Вилтон дал мне награду за помощь тому старому фермеру, Бруну. Как говорится, что посеешь, то и пожнешь.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #6431 /* ~Прости, юное создание, но у меня много дел на ферме.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #6432 /* ~Единственное, что напрягает из происходящего здесь в округе — это набеги бандитов. Предупреждаю тебя, <GIRLBOY>, не связывайся ты с этими бандитами, они реально мерзкие типы.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #9036 /* ~Оставь меня в покое. У меня ничего нет для тебя.~ */
  IF ~~ THEN EXIT
END
