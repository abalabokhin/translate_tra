// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BRILLA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BRILLA~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 9 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7456 /* ~Прошу прощения, но я не знаю тебя. Может быть, скажешь, что ты делаешь в моей комнате.~ */
  IF ~  ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #7465 /* ~Извиняюсь, что мне пришлось забрести так далеко. Я веду с Энтаром кое-какие дела. Я из Вотердипа, и здесь только с сегодняшнего утра. Могу ли я узнать, кто ты такая?~ */ GOTO 1
  IF ~  ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN REPLY #7466 /* ~Извиняюсь, что мне пришлось забрести так далеко. Я веду с Энтаром кое-какие дела. Я из Вотердипа, и здесь только с сегодняшнего утра. Могу ли я узнать, кто ты такая?~ */ GOTO 2
  IF ~  ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #7467 /* ~Я представляю Пламенный Кулак. Мы предполагаем, что Энтар может быть в опасности, и Великие Герцоги послали меня, чтобы обеспечить его защиту.~ */ GOTO 3
  IF ~  ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN REPLY #7468 /* ~Я представляю Пламенный Кулак. Мы предполагаем, что Энтар может быть в опасности, и Великие Герцоги послали меня, чтобы обеспечить его защиту.~ */ GOTO 4
  IF ~~ THEN REPLY #7469 /* ~Я здесь, чтобы в наглую тебя ограбить.~ */ GOTO 5
  IF ~  ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
Gender(LastTalkedToBy,MALE)
~ THEN REPLY #7470 /* ~Я здесь, прекрасная леди, чтобы встретиться с тобой! С момента моего появления во Вратах Балдура, я только и слышу рассказы о твоей красоте. Сначала мне казалось, что эти слухи преувеличены, но теперь я понимаю, что они правдивы. И если подаришь мне всего лишь поцелуй на память, я продолжу свой путь и больше не стану тебя беспокоить.~ */ GOTO 6
  IF ~  ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
Gender(LastTalkedToBy,MALE)
~ THEN REPLY #7471 /* ~Я здесь, прекрасная леди, чтобы встретиться с тобой! С момента моего появления во Вратах Балдура, я только и слышу рассказы о твоей красоте. Сначала мне казалось, что эти слухи преувеличены, но теперь я понимаю, что они правдивы. И если подаришь мне всего лишь поцелуй на память, я продолжу свой путь и больше не стану тебя беспокоить.~ */ GOTO 7
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #7457 /* ~Да ведь я же Брилла! Жена Энтара Сильвершилда. А теперь немедленно покинь мою комнату, иначе я расскажу мужу, как нескромно ты ведешь себя в его доме.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #7458 /* ~Ты наверняка ворюга и мерзав<MALEFEMALE>, и здесь ты, чтобы овладеть мной. СТРАЖА!~ */
  IF ~~ THEN DO ~SaveObjectLocation("GLOBAL","DefaultLocation",Myself)
CreateCreature("GUARD",[1805.519],SW)
CreateCreature("GUARD",[1431.246],SW)
CreateCreature("GUARD",[1402.221],SW)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #7459 /* ~Мой муж! В опасности! О, боги, хотела бы я, чтобы он рассказывал мне о таких вещах. Пожалуйста, продолжай делать то, что считаешь нужным.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #7460 /* ~Ты наверняка ворюга и мерзав<MALEFEMALE>, и здесь ты, чтобы овладеть мной. СТРАЖА!~ */
  IF ~~ THEN DO ~SaveObjectLocation("GLOBAL","DefaultLocation",Myself)
CreateCreature("GUARD",[1805.519],SW)
CreateCreature("GUARD",[1431.246],SW)
CreateCreature("GUARD",[1402.221],SW)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.4
  SAY #7461 /* ~Тебе не удастся ничего украсть! СТРАЖА!~ */
  IF ~~ THEN DO ~SaveObjectLocation("GLOBAL","DefaultLocation",Myself)
CreateCreature("GUARD",[1805.519],SW)
CreateCreature("GUARD",[1431.246],SW)
CreateCreature("GUARD",[1402.221],SW)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.5
  SAY #7462 /* ~Поцеловать такую деревенщину, как ты?! Да никогда! СТРАЖА!~ */
  IF ~~ THEN DO ~SaveObjectLocation("GLOBAL","DefaultLocation",Myself)
CreateCreature("GUARD",[1805.519],SW)
CreateCreature("GUARD",[1431.246],SW)
CreateCreature("GUARD",[1402.221],SW)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.6
  SAY #7463 /* ~Тебе действительно доводилось такое слышать? О, боги, я и не знала, что являюсь главным объектом сплетен в городе. Но теперь, когда я об этом думаю, понимаю, что немногие могут сравниться со мной, благодаря моему обаянию и уму. Ну конечно же, я поцелую тебя. *громкий звук поцелуя* О, *хихикает* а тебе не занимать скромности, да? С язычком и всё такое!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 9 even though they appear after this state */
~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 8 // from:
  SAY #7464 /* ~Почему ты все еще здесь? Если мой муж тебя обнаружит, он будет в ярости.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  OR(3)
StateCheck(Myself,STATE_CHARMED)
IsGabber("SKIE")
IfValidForPartyDialogue("SKIE")
~ THEN BEGIN 9 // from:
  SAY #7472 /* ~О, я так счастлива, что ко мне заглянула такая необыкновенно интересная личность, как ты. Я буду очень рада, если ты согласишься выпить со мной чашку чая.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from:
  SAY #8951 /* ~После такого поступка тебе нет оправдания! Убирайся!~ */
  IF ~~ THEN EXIT
END
