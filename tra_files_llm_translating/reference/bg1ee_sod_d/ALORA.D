// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : ALORA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~ALORA~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 10 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN BEGIN 0 // from:
  SAY #3027 /* ~Ой! Как же я испугалась из-за тебя! Похоже, я попалась, да? Я пойду мирно, я не очень хорошо дерусь. Постой-ка. Святые прыгающие сиреневые ящерицы! Ты ведь не из стражи! Ты... ты тоже ворюга, как и я! Это просто здорово! Мы могли бы... мы должны работать вместе! Да! Мне как раз не помешала бы помощь, э-э... я хочу сказать, что мы могли бы помочь друг другу. Но только в этот раз, давай ты постоишь на стреме, а я пока гляну, что ценного тут можно хапнуть. Ты даже можешь оставить себе большую часть добычи! Мне как раз дали наводку, где лучше искать! Что скажешь?~ */
  IF ~~ THEN REPLY #3030 /* ~Неплохая идея. Я постою на стреме и помогу тебе.~ */ GOTO 6
  IF ~~ THEN REPLY #3031 /* ~Мне не интересно работать в паре с воровкой, которую так легко поймать. Отвали!~ */ GOTO 5
  IF ~~ THEN REPLY #3034 /* ~Ты видела меня! Прости, но теперь мне придется тебя убить!~ */ GOTO 11
END

IF WEIGHT #2 /* Triggers after states #: 10 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN BEGIN 1 // from:
  SAY #3028 /* ~Святые кошачьи вопли! Я до смерти испугалась из-за тебя! Конечно, это твоя работа ловить воровок, таких как я, но совсем не обязательно было доводить меня до сердечного приступа! Эй... ты ведь не из стражи! Как здорово! Бес меня подери, если ты тут не за тем же, что и я. Ну, раз уж ты здесь, может, поработаем вместе? Но только в этот раз, я имею в виду. Ты постоишь на стреме, а я гляну, что тут припрятано. Я знаю здесь кучу потайных мест, но поделимся мы поровну, идет?~ */
  IF ~~ THEN REPLY #3029 /* ~Хороший план. Делай свое дело, а я пока постою на стреме.~ */ GOTO 6
  IF ~~ THEN REPLY #3032 /* ~Мне не интересно работать в паре с воровкой, которую так легко поймать. Отвали!~ */ GOTO 5
  IF ~~ THEN REPLY #3033 /* ~Ты видела меня! Прости, но теперь мне придется тебя убить!~ */ GOTO 11
END

IF WEIGHT #3 /* Triggers after states #: 10 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN BEGIN 2 // from:
  SAY #3035 /* ~Что за..?! Вот растяпа! Опять попалась! Эй, погоди. У тебя сапоги не начищены, и застежки на ремне нет. Ты... ты ведь не из стражи. Они выглядят более... представительно. Ну, иди тогда своей дорогой. Я только прихвачу пару вещей и свалю. Добра тут полно, хватит для нас обоих, так что оставь меня в покое. Хм! Как-то даже скучно, если каждый может вломиться сюда.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 10 even though they appear after this state */
~  NumberOfTimesTalkedTo(1)
ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN BEGIN 3 // from:
  SAY #3036 /* ~Просто дай мне спокойно полазить здесь. Я ничего особо ценного не возьму.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 10 even though they appear after this state */
~  NumberOfTimesTalkedTo(1)
ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN BEGIN 4 // from:
  SAY #3039 /* ~Короче, если ты не собираешься всю ночь таскаться следом за мной, мы могли бы поработать вместе. Я хорошо знаю все секреты этого места. Будет здорово. Что скажешь? Постоишь на стреме, пока я буду искать всякие интересные штучки?~ */
  IF ~~ THEN REPLY #3040 /* ~Конечно. Делай свое дело, а я пока постою на стреме.~ */ GOTO 6
  IF ~~ THEN REPLY #3041 /* ~Мне не интересно работать в паре с воровкой, которую так легко поймать. Отвали!~ */ GOTO 5
  IF ~~ THEN REPLY #3042 /* ~Ты видела меня! Прости, но теперь мне придется тебя убить!~ */ GOTO 11
END

IF ~~ THEN BEGIN 5 // from: 0.1 1.1 4.1 7.2
  SAY #3043 /* ~Ну, знаешь! Вовсе не обязательно было так грубить! Мда! Ни разу еще не встречала ни одной приятной личности в нашей профессии! Не удивительно, что многие терпеть не могут воров! Мы, конечно, воруем, и всё такое, НО БЫТЬ ТАКОЙ ДРЯНЬЮ, ПО ЖИЗНИ, ГОВОРЯТ, НЕ ПОМОГАЕТ! Ни капли! Прощай!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.0 1.0 4.0
  SAY #3044 /* ~Вдвойне выгодно, по рукам! О, это так здорово, когда рядом есть кто-то, с кем можно поговорить! Не часто в нашем ремесле можно встретить приятную личность. Только потому, что мы воруем, еще не значит, что мы такие уж плохие. Я, например, просто любопытна, мне интересно, что там у кого есть. В общем, я сейчас прикину, что мы можем стащить, и тогда перейдем к делу. Хи-хи, очень здорово!~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
SetGlobal("AloraLoots","Global",1)
MoveToPoint([769.849])
DialogueInterrupt(TRUE)
~ EXIT
END

IF WEIGHT #6 /* Triggers after states #: 10 even though they appear after this state */
~  Global("AloraLoots","Global",1)
~ THEN BEGIN 7 // from:
  SAY #3046 /* ~Неплохо мы сработали и вроде без особых проблем. Для первого раза просто отлично! Как на счет поработать совместно еще раз? Или будем работать вместе всегда?~ */
  IF ~~ THEN REPLY #3047 /* ~Отличная идея! Добро пожаловать на борт.~ */ GOTO 9
  IF ~~ THEN REPLY #3048 /* ~Сожалею, но мне пока никто не нужен.~ */ GOTO 8
  IF ~~ THEN REPLY #3049 /* ~Очень смешно! Зачем ты мне? Наша работа сделана. А теперь исчезни!~ */ GOTO 5
END

IF ~~ THEN BEGIN 8 // from: 7.1
  SAY #3050 /* ~Ах, ну что ж, тогда я поскакала. Никак у меня не получается завести себе друзей или подруг в этом бизнесе. Особенно приятных. Ладно, пока.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.0
  SAY #3051 /* ~Теперь мы с тобой не разлей вода, это так здорово! Зуб за зуб и всё такое! Будет очень весело, я обещаю!~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 10 // from:
  SAY #5748 /* ~Я всего лишь воровка. Прости, но мне особо нечего рассказать.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 0.2 1.2 4.2
  SAY #14199 /* ~А-а! Я не в силах сражаться с тобой, зато я могу позвать стражу, и позову! Лучше сидеть в тюрьме, чем погибнуть от твоей руки! На помощь! Ты бяка, злюка и гадина!~ */
  IF ~~ THEN DO ~CreateCreature("FLAM",[802.905],S)
CreateCreature("FLAM",[850.886],S)
EscapeArea()
~ EXIT
END

IF WEIGHT #7 ~  False()
~ THEN BEGIN 12 // from:
  SAY #14201 /* ~А-а! Я не в силах сражаться с тобой, зато я могу позвать стражу, и позову! Лучше сидеть в тюрьме, чем погибнуть от твоей руки! На помощь! Ты бяка, злюка и гадина!~ */
  IF ~~ THEN DO ~CreateCreature("FLAM",[802.905],S)
CreateCreature("FLAM",[850.886],S)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 13 // from:
  SAY #14358 /* ~Если ты этого хочешь, хорошо, я уйду! *шмыгает носом*~ */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 14 // from:
  SAY #14359 /* ~Я не хочу уходить, но если ты настаиваешь на этом, я просто поброжу где-нибудь здесь, пока ты не одумаешься и не вернешься за мной.~ */
  IF ~~ THEN DO ~LeaveParty()
SetDialogue("Alorap")
~ EXIT
END
