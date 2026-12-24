// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : QUAYLE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~QUAYLE~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 6 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #117 /* ~Привет тебе, попутч<MANWOMAN>! Похоже, ты странствуешь в поисках приключений. Скажи, куда ты направляешься?~ */
  IF ~  ReactionGT(LastTalkedToBy(Myself),NEUTRAL_UPPER)
~ THEN REPLY #119 /* ~Сегодня я направляюсь на север.~ */ GOTO 1
  IF ~  ReactionLT(LastTalkedToBy(Myself),FRIENDLY_LOWER)
ReactionGT(LastTalkedToBy(Myself),HOSTILE_UPPER)
~ THEN REPLY #134 /* ~Сегодня я направляюсь на север.~ */ GOTO 2
  IF ~  ReactionLT(LastTalkedToBy(Myself),NEUTRAL_LOWER)
~ THEN REPLY #135 /* ~Сегодня я направляюсь на север.~ */ GOTO 3
  IF ~  ReactionGT(LastTalkedToBy(Myself),NEUTRAL_UPPER)
~ THEN REPLY #120 /* ~Я пока что направляюсь на юг, хотя может и передумаю.~ */ GOTO 1
  IF ~  ReactionLT(LastTalkedToBy(Myself),FRIENDLY_LOWER)
ReactionGT(LastTalkedToBy(Myself),HOSTILE_UPPER)
~ THEN REPLY #121 /* ~Я пока что направляюсь на юг, хотя может и передумаю.~ */ GOTO 2
  IF ~  ReactionLT(LastTalkedToBy(Myself),NEUTRAL_LOWER)
~ THEN REPLY #122 /* ~Я пока что направляюсь на юг, хотя может и передумаю.~ */ GOTO 3
  IF ~  ReactionGT(LastTalkedToBy(Myself),NEUTRAL_UPPER)
~ THEN REPLY #136 /* ~Я направляюсь на восток, если тебе это интересно.~ */ GOTO 1
  IF ~  ReactionLT(LastTalkedToBy(Myself),FRIENDLY_LOWER)
ReactionGT(LastTalkedToBy(Myself),HOSTILE_UPPER)
~ THEN REPLY #137 /* ~Я направляюсь на восток, если тебе это интересно.~ */ GOTO 2
  IF ~  ReactionLT(LastTalkedToBy(Myself),NEUTRAL_LOWER)
~ THEN REPLY #138 /* ~Я направляюсь на восток, если тебе это интересно.~ */ GOTO 3
  IF ~  ReactionGT(LastTalkedToBy(Myself),NEUTRAL_UPPER)
~ THEN REPLY #139 /* ~На запад до рассвета, если планы не изменятся.~ */ GOTO 1
  IF ~  ReactionLT(LastTalkedToBy(Myself),FRIENDLY_LOWER)
ReactionGT(LastTalkedToBy(Myself),HOSTILE_UPPER)
~ THEN REPLY #140 /* ~На запад до рассвета, если планы не изменятся.~ */ GOTO 2
  IF ~  ReactionLT(LastTalkedToBy(Myself),NEUTRAL_LOWER)
~ THEN REPLY #141 /* ~На запад до рассвета, если планы не изменятся.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.3 0.6 0.9
  SAY #123 /* ~Так же, как и я! Это определенно связывает нас этакими родственными узами. Путешествовать вместе было бы разумно, учитывая количество бандитов в этой области. Кроме того, тебе наверняка пригодится мой ум в качестве компенсации отсутствия своего.~ */
  IF ~~ THEN REPLY #128 /* ~Думаю, если ты присоединишься, вреда от этого не будет.~ */ GOTO 4
  IF ~~ THEN REPLY #129 /* ~Нет, и даже не думай.~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 0.1 0.4 0.7 0.10
  SAY #124 /* ~Ах ты, недотепа, я направляюсь туда же. Судьба свела нас, и мы оба выиграем, если будем путешествовать вместе. Получится классическое сочетание, твоей смелости и решительности, и моего удивительного ума. Как ты можешь отказаться?~ */
  IF ~~ THEN REPLY #130 /* ~Мне без разницы. Пошли со мной, если тебе так нужно, но следи за своим языком.~ */ GOTO 4
  IF ~~ THEN REPLY #131 /* ~Как я могу отказаться? А вот так. Иди-ка ты лесом!~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 0.2 0.5 0.8 0.11
  SAY #125 /* ~О нет, нам не по пути. Однако тебе явно требуется наставления от того, у кого не было в родстве орков, так что я изменю свои планы и пойду с тобой. И не благодари меня, можешь просто хрюкнуть в знак согласия.~ */
  IF ~~ THEN REPLY #132 /* ~Угу-у. Если так нужно.~ */ GOTO 4
  IF ~~ THEN REPLY #133 /* ~Ты явно с приветом. Убирайся.~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 1.0 2.0 3.0
  SAY #126 /* ~Что ж, думаю, я пойду своим путем, а ты, идио... Ты говоришь ДА! В смысле, конечно, я пойду с тобой. Мой ум и навыки священника, без сомнения, сослужат хорошую службу. Вперед.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.1 2.1 3.1
  SAY #127 /* ~Мне следовало догадаться по твоей шаркающей походке и крошечному носу, что ты тупица в прямом и полном смысле этого слова, ведь так?~ */
  IF ~~ THEN JOURNAL #27373 /* ~Квейл
Возле Врат Балдура мне повстречался некий Квейл, который хотел присоединиться ко мне. Пришлось прогнать его взашей, слишком уж любезным он мне показался.~ */ EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 6 // from:
  SAY #6367 /* ~Ты увидишь, из меня получится самый замечательный друг!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  True()
~ THEN BEGIN 7 // from:
  SAY #6368 /* ~Простофиля с кривыми ногами, прочь с моей дороги! Если, конечно, тебе не нужны мои услуги. Ну, так что?~ */
  IF ~~ THEN REPLY #10891 /* ~Я не нуждаюсь в твоих услугах... коротышка.~ */ EXIT
  IF ~~ THEN REPLY #10892 /* ~Ладно, можешь присоединиться ко мне.~ */ DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #14745 /* ~Хм! Мое благополучие от тебя никак не зависит, и не могу сказать, что буду скучать по твоей орочьей морде и тролльему дыханию по утрам! Наконец-то я избавлюсь от тупого отребья!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #14746 /* ~Пожалуйста, не оставляй меня здесь! Ты слышишь стервятников? А я их слышу.~ */
  IF ~~ THEN EXIT
END
