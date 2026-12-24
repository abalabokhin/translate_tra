// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : HOUSG6.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~HOUSG6~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8386 /* ~Мне ужасно жаль, но в эту комнату в настоящее время вход воспрещен. Пойми, я не хочу тебя обидеть. Просто у нас есть один довольно раздражительный гость, который настаивает, чтобы его комната всегда была надежно заперта. Извини, но я не могу позволить тебе войти.~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #8387 /* ~Боюсь, я вынужден попросить тебя уйти. Пожалуйста, сделай это, потому что больше я предупреждать не стану, и тогда мне придется применить силу. Также должен напомнить, что в таких вопросах городская стража всегда на стороне местной службы безопасности, так что любое нарушение, которое произойдет здесь, без сомнения, приведет к их скорому появлению.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #8388 /* ~У тебя есть всего пара секунд, чтобы отвалить! Я не могу позволить тебе войти, а если будешь упорствовать, мне придется воспользоваться своим клинком! Пожалуйста, не вынуждай меня делать это!~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(2)
~ THEN BEGIN 3 // from:
  SAY #8389 /* ~У меня нет выбора! Защищайся!~ */
  IF ~~ THEN DO ~Shout(99)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #8390 /* ~У тебя есть единственный шанс уйти, сейчас же. Любое промедление, и ты лишишься головы.~ */
  IF ~~ THEN EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #8391 /* ~Входи, пожалуйста, <BROTHERSISTER>! Уверен, от тебя не будет неприятностей.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #9257 /* ~Тебе здесь не место! Убирайся, или я вышвырну тебя отсюда!~ */
  IF ~~ THEN EXIT
END
