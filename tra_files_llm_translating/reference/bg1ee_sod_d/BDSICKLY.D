// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDSICKLY.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDSICKLY~

IF ~~ THEN BEGIN 0 // from:
  SAY #51651 /* ~Смотри-ка, Баттукс! У них одна из наших сёстер!~ */
  IF ~~ THEN EXTERN ~BDRAGGEM~ 5
END

IF ~~ THEN BEGIN 1 // from:
  SAY #51660 /* ~Они не хотят драться, Баттукс! Что же нам делать?~ */
  IF ~  OR(2)
CheckStatGT(LastTalkedToBy,16,STR)
Race(LastTalkedToBy,HALFORC)
~ THEN EXTERN ~BDBATTUK~ 11
  IF ~  !CheckStatGT(LastTalkedToBy,16,STR)
!Race(LastTalkedToBy,HALFORC)
~ THEN EXTERN ~BDRAGGEM~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #51679 /* ~Он говорит, что он с Освободительным походом, Баттукс.~ */
  IF ~~ THEN EXTERN ~BDBATTUK~ 5
END

IF ~~ THEN BEGIN 3 // from:
  SAY #51690 /* ~50 золотых.~ */
  IF ~~ THEN EXTERN ~BDRAGGEM~ 4
END

IF ~~ THEN BEGIN 4 // from:
  SAY #51719 /* ~Ей не нужно быть добровольной.~ */
  IF ~~ THEN EXTERN ~BDRAGGEM~ 6
  IF ~  IsValidForPartyDialogue("SAFANA")
~ THEN EXTERN ~BDSAFANJ~ 205
END

IF ~~ THEN BEGIN 5 // from:
  SAY #56434 /* ~Ноющая означает сильная? Потому что она кажется мне довольно ноющей.~ */
  IF ~~ THEN REPLY #56435 /* ~Пошли вон, гоблины, или вам станет хуже, уверяю вас.~ */ EXTERN ~BDBATTUK~ 19
  IF ~~ THEN REPLY #56436 /* ~Это не значит сильная. Это значит тихо плакать или хныкать. Это часто используется в отношении детей.~ */ EXTERN ~BDRAGGEM~ 16
  IF ~~ THEN REPLY #56437 /* ~Я вам покажу, что такое ноющая, ах вы злостные негодники!~ */ EXTERN ~BDRAGGEM~ 15
END

IF ~~ THEN BEGIN 6 // from:
  SAY #56440 /* ~Не как она. Ты видел, как Освободительный поход относится к нам. Мы для них... для всех пустое место. Но мы могли бы быть с кем-то вроде неё. Веди меня, мамулька. Моя дубина принадлежит тебе.~ */
  IF ~~ THEN REPLY #56441 /* ~Ты хочешь, чтобы М'Кхиин вела вас?~ */ EXTERN ~BDMKHIIJ~ 133
  IF ~~ THEN REPLY #56442 /* ~И это хорошая дубина. М'Кхиин, ты хочешь пойти с этими гоблинами? Они тебе подобные и их помощь нам не помешает.~ */ EXTERN ~BDMKHIIJ~ 135
  IF ~~ THEN REPLY #56443 /* ~Она со мной сейчас. Пошли прочь.~ */ EXTERN ~BDMKHIIJ~ 132
END

IF ~~ THEN BEGIN 7 // from:
  SAY #56460 /* ~Хмм, разве не ты был тем, кто назвал её ноющим ребёнком...?~ */
  IF ~~ THEN EXTERN ~BDRAGGEM~ 15
END
