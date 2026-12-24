// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDHESTER.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDHESTER~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 16 even though they appear after this state */
~  AreaCheck("bd4000")
GlobalLT("bd_plot","global",440)
~ THEN BEGIN 0 // from:
  SAY #67269 /* ~Это хуже, чем я когда-либо думал, но я должен продолжать бороться.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 16 even though they appear after this state */
~  AreaCheck("bd4000")
!GlobalLT("bd_plot","global",440)
~ THEN BEGIN 1 // from:
  SAY #66675 /* ~Проклятье! Я думаю, мы можем выиграть это дело...~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 16 even though they appear after this state */
~  Global("BD_TROOP_TRAIN","BD3000",1)
~ THEN BEGIN 2 // from:
  SAY #47969 /* ~Готова выдвигаться, <PRO_SIRMAAM>! Просто дайте мне врага! Убью их всех!~ */
  IF ~~ THEN REPLY #47970 /* ~Спокойно, рядовой. Посмотрим, что у тебя есть. Атакуй!~ */ GOTO 3
  IF ~~ THEN REPLY #58243 /* ~Мне нравится твоё отношение. Сразись с одним из новобранцев и сделай всё возможное.~ */ GOTO 3
  IF ~~ THEN REPLY #58244 /* ~Делай, как я говорю, и у тебя получится, да. Но прежде чем это произойдет, я хочу посмотреть, как ты работаешь. Ударь одного из новобранцев так сильно, как сможешь.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.1 2.2
  SAY #47972 /* ~Так точно, <PRO_SIRMAAM>! Э-э, на которого рекрута я должна напасть...?~ */
  IF ~~ THEN REPLY #47973 /* ~Это не имеет значения. Просто выбери одного и ударь его.~ */ GOTO 4
  IF ~~ THEN REPLY #47974 /* ~Уродливого.~ */ GOTO 4
  IF ~  CheckStatGT(Player1,15,WIS)
~ THEN REPLY #47975 /* ~Увиливаешь, солдат?~ */ GOTO 6
  IF ~~ THEN REPLY #47976 /* ~Любого из них, давай побыстрее. Ты зря тратишь моё время.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0 3.1 3.3
  SAY #47978 /* ~Так точно, <PRO_SIRMAAM>! Хотели бы вы, чтобы я начала с моим мечом или с моим арбалетом?~ */
  IF ~~ THEN REPLY #47979 /* ~Меч.~ */ GOTO 5
  IF ~~ THEN REPLY #47980 /* ~Арбалет.~ */ GOTO 5
  IF ~  CheckStatGT(Player1,13,WIS)
~ THEN REPLY #47981 /* ~Пытаешься увильнуть, Хестер?~ */ GOTO 6
  IF ~~ THEN REPLY #47982 /* ~Не имеет значения. Нападай уже!~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0 4.1 4.3
  SAY #47984 /* ~Так точно, <PRO_SIRMAAM>! ...Э-э, моё оружие, похоже, сломано. Может быть, вы могли бы обучить одного из других рекрутов, а потом вернулись бы ко мне?~ */
  IF ~~ THEN REPLY #47985 /* ~Увиливаешь, солдат?~ */ GOTO 6
  IF ~~ THEN REPLY #47986 /* ~Попробуй попросить врага вернуться тогда, когда ты будешь готова. Увидишь, что из этого выйдет.~ */ GOTO 7
  IF ~~ THEN REPLY #47987 /* ~Нападай на рекрута или я нападу на тебя. Что тебе больше подойдёт?~ */ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 3.2 4.2 5.0
  SAY #47988 /* ~Н-нет, конечно, нет.~ */
  IF ~  OR(3)
Class(Player1,FIGHTER_ALL)
Class(Player1,RANGER_ALL)
Class(Player1,PALADIN_ALL)
~ THEN REPLY #47989 /* ~Время от времени каждый боец нервничает. В этом нет никакого стыда. Я могу научить тебя некоторым трюкам, которые помогут тебе сосредоточиться.~ */ GOTO 11
  IF ~  Class(Player1,BARD_ALL)
~ THEN REPLY #47990 /* ~Ты никогда раньше не была в битве, не так ли?~ */ GOTO 14
  IF ~  Class(Player1,CLERIC_ALL)
~ THEN REPLY #47991 /* ~Ты никогда раньше не была в битве, не так ли?~ */ GOTO 14
  IF ~  IsValidForPartyDialogue("Viconia")
~ THEN REPLY #47992 /* ~Викония, ты выглядишь так, как будто тебе есть что сказать?~ */ EXTERN ~BDVICONJ~ 136
  IF ~  IsValidForPartyDialogue("Mkhiin")
~ THEN REPLY #47993 /* ~М'Кхиин? Похоже, ты хочешь что-то сказать.~ */ EXTERN ~BDMKHIIJ~ 148
  IF ~  CheckStatGT(Player1,10,WIS)
~ THEN REPLY #47994 /* ~Время от времени каждому солдату приходится нервничать. Ты должна игнорировать всё вокруг и сосредоточиться на том, почему ты здесь.~ */ GOTO 11
  IF ~  CheckStatLT(Player1,11,WIS)
~ THEN REPLY #47995 /* ~Если ты боишься боевых действий, представьте себе, как ты умираешь в таких кровавых деталях, как только можешь. Как только ты представишь картину, ты перестанешь этого бояться.~ */ GOTO 12
END

IF ~~ THEN BEGIN 7 // from: 5.1 5.2
  SAY #47996 /* ~Так точно, <PRO_SIRMAAM>. Извините, <PRO_SIRMAAM>.~ */
  IF ~  OR(3)
Class(Player1,FIGHTER_ALL)
Class(Player1,RANGER_ALL)
Class(Player1,PALADIN_ALL)
~ THEN REPLY #47997 /* ~Время от времени каждый боец нервничает. В этом нет никакого стыда. Я могу научить тебя некоторым трюкам, которые помогут тебе сосредоточиться.~ */ GOTO 11
  IF ~  Class(Player1,BARD_ALL)
~ THEN REPLY #47998 /* ~Ты никогда раньше не была в битве, не так ли?~ */ GOTO 14
  IF ~  Class(Player1,CLERIC_ALL)
~ THEN REPLY #47999 /* ~Ты никогда раньше не была в битве, не так ли?~ */ GOTO 14
  IF ~  IsValidForPartyDialogue("Viconia")
~ THEN REPLY #48000 /* ~Викония, ты выглядишь так, как будто тебе есть что сказать?~ */ EXTERN ~BDVICONJ~ 136
  IF ~  IsValidForPartyDialogue("Mkhiin")
~ THEN REPLY #48001 /* ~М'Кхиин? Похоже, ты хочешь что-то сказать.~ */ EXTERN ~BDMKHIIJ~ 148
  IF ~  CheckStatGT(Player1,10,WIS)
~ THEN REPLY #48002 /* ~Время от времени каждому солдату приходится нервничать. Ты должна игнорировать всё вокруг и сосредоточиться на том, почему ты здесь.~ */ GOTO 11
  IF ~  CheckStatLT(Player1,11,WIS)
~ THEN REPLY #48003 /* ~Если ты боишься боевых действий, представьте себе, как ты умираешь в таких кровавых деталях, как только можешь. Как только ты представишь картину, ты перестанешь этого бояться.~ */ GOTO 12
END

IF ~~ THEN BEGIN 8 // from:
  SAY #48006 /* ~Значит, пытаясь избежать битвы и всё, что к этому прилагается, я упускаю в своей жизни сейчас...?~ */
  IF ~~ THEN EXTERN ~BDVICONJ~ 137
END

IF ~~ THEN BEGIN 9 // from:
  SAY #48006 /* ~Значит, пытаясь избежать битвы и всё, что к этому прилагается, я упускаю в своей жизни сейчас...?~ */
  IF ~~ THEN EXTERN ~BDMKHIIJ~ 147
END

IF ~~ THEN BEGIN 10 // from: 14.1
  SAY #48008 /* ~Я... я постараюсь.~ */
  IF ~~ THEN DO ~AddJournalEntry(61857,QUEST)
SetGlobal("BD_TRAINED_HESTER","BD3000",1)
IncrementGlobal("BD_TROOPS_TRAINED","BD3000",1)
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 6.0 6.5 7.0 7.5
  SAY #48009 /* ~Мне кажется, что я поняла. Если я сосредоточусь на том, почему мы здесь, несправедливости, совершённой Каэлар на Побережье Меча, возможно, я смогу перестать нервничать.~ */
  IF ~~ THEN REPLY #48010 /* ~Вот она, сила духа. Продолжай практиковаться и сосредоточься на причинах, а не на своих страхах.~ */ DO ~IncrementGlobal("BD_FIGHTERS_SKILL","BD3000",2)
SetGlobal("bd_sdd301_hester_skill","global",2)
~ GOTO 13
  IF ~  CheckStatGT(Player1,15,STR)
~ THEN REPLY #58246 /* ~Конечно, это сработает. А если этого не произойдет, знай: если я узнаю, что ты подвела кого-то из своих товарищей в битве, я найду тебя. И то, что я с тобой сделаю, заставит тебя захотеть, чтобы ты лучше попала к освободителям. Ты поняла?~ */ DO ~IncrementGlobal("BD_FIGHTERS_SKILL","BD3000",1)
SetGlobal("bd_sdd301_hester_skill","global",1)
~ GOTO 13
END

IF ~~ THEN BEGIN 12 // from: 6.6 7.6
  SAY #48011 /* ~Думаю, что я могла бы попробовать это. Если я не могу выкинуть из головы эти дурные мысли, я могла бы с ними смириться. Спасибо, <PRO_SIRMAAM>.~ */
  IF ~~ THEN DO ~AddJournalEntry(61857,QUEST)
SetGlobal("BD_TRAINED_HESTER","BD3000",1)
IncrementGlobal("BD_TROOPS_TRAINED","BD3000",1)
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 11.0 11.1 15.0 15.1
  SAY #48012 /* ~Спасибо вам, <PRO_SIRMAAM>. Я уже чувствую себя спокойнее.~ */
  IF ~~ THEN DO ~AddJournalEntry(61857,QUEST)
SetGlobal("BD_TRAINED_HESTER","BD3000",1)
IncrementGlobal("BD_TROOPS_TRAINED","BD3000",1)
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 6.1 6.2 7.1 7.2
  SAY #48013 /* ~Нет, <PRO_SIRMAAM>, не была. Я продолжаю думать о том, что могло бы произойти, если меня ранят или я позволю своей команде пасть...~ */
  IF ~~ THEN REPLY #48014 /* ~У каждого солдата есть такие страхи. Ты здесь, потому что ты чувствуешь обязанность служить, а не потому, что это безопасный или лёгкий путь. Запомни это.~ */ GOTO 15
  IF ~~ THEN REPLY #58247 /* ~Все, что ты можешь сделать, это попробовать, Хестер. И если я узнаю, что ты не пробовала, я клянусь, что найду тебя, и то, что я с тобой сделаю, заставит тебя ХОТЕТЬ, чтобы ты пала от освободителей. Ты поняла?~ */ GOTO 10
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #48015 /* ~Мне кажется, я поняла. Сосредоточив внимание на важности моего долга, возможно, я перестану нервничать.~ */
  IF ~~ THEN REPLY #48016 /* ~Вот она, сила духа. Продолжай практиковаться и сосредоточься на причинах, а не на своих страхах.~ */ DO ~IncrementGlobal("BD_FIGHTERS_SKILL","BD3000",2)
SetGlobal("bd_sdd301_hester_skill","global",2)
~ GOTO 13
  IF ~  CheckStatGT(Player1,15,STR)
~ THEN REPLY #58248 /* ~Конечно, это сработает. А если этого не произойдет, знай: если я узнаю, что ты подвела кого-то из своих товарищей в битве, я найду тебя. И то, что я с тобой сделаю, заставит тебя захотеть, чтобы ты лучше попала к освободителям. Ты поняла?~ */ DO ~IncrementGlobal("BD_FIGHTERS_SKILL","BD3000",1)
SetGlobal("bd_sdd301_hester_skill","global",1)
~ GOTO 13
END

IF WEIGHT #0 ~  Global("BD_TRAINED_HESTER","BD3000",1)
~ THEN BEGIN 16 // from:
  SAY #48020 /* ~Мне намного лучше, <PRO_SIRMAAM>!~ */
  IF ~~ THEN EXIT
END
