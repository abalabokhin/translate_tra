// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : THIEFM.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~THIEFM~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  RandomNum(5,1)
~ THEN BEGIN 0 // from:
  SAY #14170 /* ~Нынче уже не прибыльно обирать чужие карманы. Так и до честной работы можно докатиться.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  False()
~ THEN BEGIN 1 // from:
  SAY #14190 /* ~У меня нет времени на твою чушь и ругань. Дай мне спокойно заниматься своим делом.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  RandomNum(5,2)
~ THEN BEGIN 2 // from:
  SAY #14191 /* ~Местным жителям нечем порадовать мои пальцы, в отличие от торговцев издалека. Можно даже подумать, что бандиты с больших дорог соблюдают некую профессиональную любезность в отношении своих собратьев, нарушающих закон в городе, и периодически пропускают к нам одну-две цели.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~  RandomNum(5,3)
~ THEN BEGIN 3 // from:
  SAY #14192 /* ~Обычно местные дела меня интересуют меньше, чем волосы на заднице у крысы, но сейчас из-за этой нехватки железа я даже не могу купить себе новый набор отмычек.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~  RandomNum(5,4)
~ THEN BEGIN 4 // from:
  SAY #14193 /* ~Твоя рожа мне незнакома, похоже, ты в городе недавно, да? Что ж, будь умницей, прогуляйся-ка ты к морю! Ворам тут добычи и так не хватает, так что держи руки в своих собственных карманах, и всё будет нормально.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 /* Triggers after states #: 6 even though they appear after this state */
~  RandomNum(5,5)
~ THEN BEGIN 5 // from:
  SAY #14194 /* ~Клянусь, она уронила кошелек, а я поднял, чтобы вернуть его ей! Я бы никогда... Постой-ка. Ты ведь не стражн<MANWOMAN>, а просто бездельн<MANWOMAN>, и ты мешаешь мне заниматься своим делом! Проваливай! Иначе я тебя к полу пришпилю!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 ~  False()
~ THEN BEGIN 6 // from:
  SAY #14195 /* ~Эй, <GIRLBOY>, ты мне всё испортишь, если будешь постоянно вот так одергивать. Мне нечего тебе такого рассказать, что ты не сможешь выяснить без меня, поэтому дай мне спокойно заниматься своим делом.~ */
  IF ~~ THEN EXIT
END
