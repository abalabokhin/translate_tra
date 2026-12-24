// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BJORNI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BJORNI~

IF ~  False()
~ THEN BEGIN 0 // from:
  SAY #15493 /* ~Оставь меня, <GIRLBOY>. Я всё еще залечиваю раны от своей последней схватки.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("HelpBjornin","GLOBAL",0)
~ THEN BEGIN 1 // from:
  SAY #15494 /* ~Изрядно меня помяли эти полуогры. Их там целая банда засела в горах к юго-западу отсюда... Ты окажешь мне большую честь, если дашь им почувствовать вкус правосудия.~ */
  IF ~~ THEN DO ~SetGlobal("HelpBjornin","GLOBAL",2)
~ UNSOLVED_JOURNAL #26883 /* ~Полуогры в окрестностях Берегоста
Паладин Бьорнин, который в данный момент залечивает свои раны в гостинице «Веселый жонглер» в Берегосте, попросил меня истребить банду полуогров. По его словам, они обосновались в горах к юго-западу от города.~ */ EXIT
END

IF ~  Global("HelpBjornin","GLOBAL",2)
GlobalLT("OgresKilled","GLOBAL",4)
~ THEN BEGIN 2 // from:
  SAY #15495 /* ~Ну что, получилось испытать свое оружие на полуограх, о которых я говорил?~ */
  IF ~~ THEN EXIT
END

IF ~  Global("HelpBjornin","GLOBAL",2)
~ THEN BEGIN 3 // from:
  SAY #15496 /* ~Отличная работа! Новости о сражении добрались даже сюда. В качестве поощрения за столь доблестное деяние позволь вручить тебе этот щит... Побережью Меча очень нужны герои, вроде тебя, особенно в эти мрачные времена.~ */
  IF ~~ THEN DO ~SetGlobal("HelpBjornin","GLOBAL",1)
GiveItem("SHLD04",LastTalkedToBy)
AddexperienceParty(400)
ReputationInc(1)
EraseJournalEntry(26883)
~ SOLVED_JOURNAL #26884 /* ~Полуогры в окрестностях Берегоста
Может, полуогры и потрепали тело Бьорнина, но его сердце по-прежнему из чистого золота. Он оказался настолько же щедр, как и храбр. В знак благодарности за мои заслуги в борьбе с этими полуограми он вручил мне свой великолепный щит.~ */ EXIT
END

IF ~  True()
~ THEN BEGIN 4 // from:
  SAY #15497 /* ~Как поживает победите<SONDAUGHTER> полуогров? Если бы только мои раны затянулись быстрее, я бы ринулся в пекло сражения вместе с тобой.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 5 // from:
  SAY #15498 /* ~Пусть я и ранен, но если твоя злоба побуждает тебя напасть на меня, то я еще в состоянии за себя постоять. Да поможет мне Леди Удача, защищайся!~ */
  IF ~~ THEN EXIT
END
