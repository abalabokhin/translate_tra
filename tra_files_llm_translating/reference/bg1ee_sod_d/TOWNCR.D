// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : TOWNCR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~TOWNCR~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #3 /* Triggers after states #: 4 2 1 even though they appear after this state */
~  True()
~ THEN BEGIN 0 // from:
  SAY #2374 /* ~Слушайте! Слушайте! По приказу Келддата Ормлира, Наисиятельнейшего Жреца Латандера, губернатора Берегоста, и в интересах всех жителей города, объявляется награда за голову безумного священника Бассилуса, совершившего преступления, противоречащие самой природе! Любой, кто представит доказательства смерти Бассилуса в Храм Утренней Песни, получит не менее пяти тысяч золотых! Слушайте! Слушайте!~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27205 /* ~Убийца Бассилус
Келддат Ормлир предлагает награду в 5000 золотых за голову человека по имени Бассилус. Келддата можно найти в храме Латандера к востоку от Берегоста.~ */ EXIT
  IF ~  Dead("keldda")
~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 1 // from:
  SAY #6424 /* ~Извини, <GIRLBOY>, но я парень простой и совсем не разбираюсь в политике или в чём-то подобном.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  CheckStatLT(LastTalkedToBy(Myself),6,REPUTATION)
~ THEN BEGIN 2 // from:
  SAY #8751 /* ~Слушайте! Слушайте! По приказу Келддата Ормлира, Наисиятельнейшего Жреца Латандера, губернатора Берегоста, и в интересах всех жителей города, объявляется награда за голову убийцы, по имени <CHARNAME>, за совершенные преступления против добропорядочных граждан Берегоста! Любой, кто принесет доказательства смерти этой личности в Храм Утренней Песни, получит в награду не менее трех тысяч золотых! Слушайте! Слушайте!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #9043 /* ~Отвали! У меня много работы!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  Dead("Bassilus")
~ THEN BEGIN 4 // from:
  SAY #11791 /* ~Слушайте! Слушайте! Преступник Бассилус убит! Говорят, это дело рук героической личности по имени <CHARNAME>! Пусть же <PRO_HISHER> всегда будут радостно приветствовать в нашем городе!~ */
  IF ~~ THEN EXIT
END
