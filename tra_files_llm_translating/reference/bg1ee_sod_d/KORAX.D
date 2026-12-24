// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : KORAX.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~KORAX~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #4632 /* ~Стой! Моя не хотеть драться. Моя Коракс, моя друг!~ */
  IF ~~ THEN REPLY #4634 /* ~Извини, приятель, но ты упырь, а искатели приключений всегда убивают упырей. И не надо так удивляться, всё по правилам.~ */ DO ~Enemy()
~ GOTO 1
  IF ~~ THEN REPLY #4636 /* ~Ты мне не друг, но так как ты — говорящий упырь, а мне не часто встречаются говорящие упыри, я позволю тебе жить. А теперь убирайся отсюда!~ */ DO ~EscapeArea()
~ GOTO 2
  IF ~~ THEN REPLY #4638 /* ~Ты можешь быть моим другом, но лучше не делай ничего такого, что могло бы меня разозлить.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #4639 /* ~Ты гадина, ты мне не нравиться.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #4664 /* ~Никто моя не любит. Моя такой грустный.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #4665 /* ~Моя будет хороший мальчик, моя обещать. Моя помогать тебе во всём, что нужно.~ */
  IF ~~ THEN DO ~SetGlobalTimer("KoraxHostile","GLOBAL",600)
ChangeEnemyAlly(Myself,ALLY)
ApplySpell(Myself,CHARM_KORAX)
~ EXIT
END
