// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FTOBE5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FTOBE5~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 5 4 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
ReactionGT(LastTalkedToBy(Myself),NEUTRAL_UPPER)
~ THEN BEGIN 0 // from:
  SAY #8142 /* ~Привет. Боюсь, тебе «по ошибке» показалось, что моя незапертая дверь — это приглашение войти. Прости, если это ввело тебя в заблуждение, но в мои планы не входило, позволить заходить в дом всяким незнакомцам с улицы. Пожалуйста, прими мои извинения, но я буду очень признательна, если ты уйдешь. Мой муж — один из стражников, и я думаю, он будет возмущен, если вернувшись, обнаружит, что по его дому кто-то расхаживает.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 5 4 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
ReactionLT(LastTalkedToBy(Myself),FRIENDLY_LOWER)
ReactionGT(LastTalkedToBy(Myself),HOSTILE_UPPER)
~ THEN BEGIN 1 // from:
  SAY #8143 /* ~Не хочу показаться грубой, но ты заявляешься в мой дом без разрешения. Не думаю, что незапертая дверь может расцениваться как приглашение. Уходи, а не то мой муж сам тебя выставит, когда вернется с дежурства.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 5 4 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
ReactionLT(LastTalkedToBy(Myself),NEUTRAL_LOWER)
~ THEN BEGIN 2 // from:
  SAY #8144 /* ~Ты, похоже, не отличаешься большим умом, раз заявляешься в этот дом без приглашения. Тебе лучше уйти, ведь если я вызову стражу, вполне вероятно, что в числе прибывших окажется и мой муж. А уж он, не сомневайся, выставит тебя из своего дома... очень быстро.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 5 4 even though they appear after this state */
~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 3 // from:
  SAY #8145 /* ~Мой муж скоро уже будет здесь, так что думаю, тебе лучше уйти.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 4 // from:
  SAY #8146 /* ~Мне бы хотелось сбежать вместе с тобой, любовь моя, но мой муж бывает очень ревнивым. Я не хочу пробудить в нем гнев. Возьми это кольцо, чтобы всегда помнить обо мне.~ */
  IF ~~ THEN DO ~GiveItem("RING11",LastTalkedToBy)
~ EXIT
END

IF WEIGHT #1 ~  Dead("FLAMHUSB")
~ THEN BEGIN 5 // from:
  SAY #9063 /* ~Отвали от меня!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 ~  NumTimesTalkedToGT(1)
~ THEN BEGIN 6 // from:
  SAY #15755 /* ~Я ведь сказала тебе, что сейчас придет мой муж!~ */
  IF ~  Exists("FLAMINGE")
~ THEN EXIT
  IF ~  !Exists("FLAMINGE")
~ THEN DO ~CreateCreature("FLAMHUSB",[490.458],S)
~ EXIT
END
