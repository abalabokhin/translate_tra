// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDLITILA.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDLITILA~

IF ~  NumTimesTalkedTo(0)
AreaCheck("BD5110")
~ THEN BEGIN 0 // from:
  SAY #45801 /* ~Ты падешь от наших клинков, дьявол!~ [BD45801] */
  IF ~  CheckStatGT(Player1,11,CHR)
~ THEN REPLY #45802 /* ~Это просто ошибка. Успокойся, пожалуйста. Я не причиню тебе вреда, обещаю.~ */ EXTERN ~BDSOTUK~ 1
  IF ~  !CheckStatGT(Player1,11,CHR)
~ THEN REPLY #45802 /* ~Это просто ошибка. Успокойся, пожалуйста. Я не причиню тебе вреда, обещаю.~ */ EXTERN ~BDSOTUK~ 0
  IF ~  CheckStatGT(Player1,11,CHR)
~ THEN REPLY #45803 /* ~Очнись, призрак!~ */ EXTERN ~BDSOTUK~ 1
  IF ~  !CheckStatGT(Player1,11,CHR)
~ THEN REPLY #45803 /* ~Очнись, призрак!~ */ EXTERN ~BDSOTUK~ 0
  IF ~~ THEN REPLY #45804 /* ~Ты ищешь вторую смерть, призрак? Я буду рад оказать тебе услугу.~ */ EXTERN ~BDWORIS~ 1
  IF ~  IsValidForPartyDialogue("MKHIIN")
~ THEN REPLY #45805 /* ~М'Кхиин, можно вразумить этих духов?~ */ EXTERN ~BDMKHIIJ~ 81
  IF ~  OR(2)
Class(Player1,CLERIC_ALL)
Class(Player1,SHAMAN)
~ THEN REPLY #45806 /* ~Я священник. Я говорю на духовном языке. Ты слышишь правду моих слов?~ */ EXTERN ~BDSOTUK~ 3
END

IF ~~ THEN BEGIN 1 // from:
  SAY #45829 /* ~Камни падали вокруг нас. Крики умирающих заполнили наши уши... Мы побежали, ища безопасности. Крылья бились в воздухе. Там был огонь - я чувствовал запах горящей плоти. Камень ранил меня, когда рухнула стена.~ [BD45829] */
  IF ~  CheckStatGT(Player1,13,WIS)
~ THEN REPLY #45830 /* ~Ты говоришь о нападении на Замок Драконьего Копья, не так ли? Это было очень давно.~ */ EXTERN ~BDWORIS~ 4
  IF ~~ THEN REPLY #66093 /* ~Это было землетрясение? Или битва?~ */ EXTERN ~BDSOTUK~ 4
  IF ~~ THEN REPLY #45831 /* ~Тогда что случилось?~ */ EXTERN ~BDSOTUK~ 5
END

IF ~~ THEN BEGIN 2 // from:
  SAY #45843 /* ~Теперь мы бесконечно бродим по этому месту, не в состоянии найти путь к Плану Фуги. Все эти пещеры выглядят одинаково для наших мёртвых глаз. Ты можешь нам помочь?~ [BD45843] */
  IF ~  IsValidForPartyDialogue("GLINT")
~ THEN REPLY #45844 /* ~Я помогу тебе, чем смогу.~ */ EXTERN ~BDGLINTJ~ 76
  IF ~  !IsValidForPartyDialogue("GLINT")
~ THEN REPLY #45844 /* ~Я помогу тебе, чем смогу.~ */ EXTERN ~BDSOTUK~ 6
  IF ~  IsValidForPartyDialogue("GLINT")
~ THEN REPLY #45845 /* ~Полагаю, вы будете преследовать меня, если я этого не сделаю.~ */ EXTERN ~BDGLINTJ~ 76
  IF ~  !IsValidForPartyDialogue("GLINT")
~ THEN REPLY #45845 /* ~Полагаю, вы будете преследовать меня, если я этого не сделаю.~ */ EXTERN ~BDSOTUK~ 6
  IF ~~ THEN REPLY #45846 /* ~Все, что я могу предложить таким, как ты, это окончательная смерть.~ */ EXTERN ~BDWORIS~ 5
END

IF ~~ THEN BEGIN 3 // from:
  SAY #45852 /* ~При жизни, меня звали Литла Баркерсдоттир.~ [BD45852] */
  IF ~~ THEN EXTERN ~BDGLINTJ~ 77
END

IF ~~ THEN BEGIN 4 // from:
  SAY #41953 /* ~Спасибо, мой предок. Приятно знать, что мой род продолжается в такой сильной и добродушной родне, как ты.~ [BD41953] */
  IF ~~ THEN EXTERN ~BDGLINTJ~ 81
END
