// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : CULT1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~CULT1~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #21540 /* ~Эй, ты! Куда это ты направляешься?~ */
  IF ~~ THEN REPLY #21547 /* ~Придержи язык, пес! Я не считаю нужным отвечать таким, как ты.~ */ GOTO 1
  IF ~~ THEN REPLY #21549 /* ~Просто осматриваюсь.~ */ GOTO 2
  IF ~~ THEN REPLY #21551 /* ~Мне известно, что в этом месте обосновался культ, и я здесь, чтобы забрать кинжал, который у меня украли.~ */ GOTO 3
  IF ~  PartyGoldGT(199)
~ THEN REPLY #21580 /* ~Не сомневаюсь, что ты пропустишь меня. 200 золотых хватит?~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #21541 /* ~Нечестивым здесь не место! Уходи немедленно.~ */
  IF ~~ THEN REPLY #21583 /* ~Ладно, я ухожу. Незачем так раздражаться.~ */ GOTO 5
  IF ~~ THEN REPLY #21584 /* ~Будь у тебя мозги, ты бы понял, что это тебе лучше уйти. Отходи или сдохнешь!~ */ GOTO 3
  IF ~~ THEN REPLY #21585 /* ~Ты утомляешь меня, культист. Доставай оружие и сражайся!~ */ DO ~CreateCreature("CULTT2",[1040.915],NE)
CreateCreature("CULTT2",[1029.880],NE)
CreateCreature("CULTT2",[987.903],NE)
CreateCreature("CULTT2",[1175.538],SE)
CreateCreature("CULTT2",[1210.511],SE)
CreateCreature("CULTT4",[1470.496],S)
CreateCreature("CULTT4",[1511.476],S)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #21542 /* ~Поищи другое место. Это частная собственность.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2 1.1
  SAY #21543 /* ~Ты! Твоя полезность исчерпана. Наш владыка больше не потерпит вторжений.~ */
  IF ~~ THEN DO ~CreateCreature("CULTT2",[1040.915],NE)
CreateCreature("CULTT2",[1029.880],NE)
CreateCreature("CULTT2",[987.903],NE)
CreateCreature("CULTT2",[1175.538],SE)
CreateCreature("CULTT2",[1210.511],SE)
CreateCreature("CULTT4",[1470.496],S)
CreateCreature("CULTT4",[1511.476],S)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #21544 /* ~Не оскверняй это священное место безнравственными предложениями. Уходи!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.0
  SAY #21545 /* ~Когда пробудится новый владыка, этот мир огнем и кровью будет очищен от таких, как ты.~ */
  IF ~~ THEN DO ~CreateCreature("CULTT2",[1040.915],NE)
CreateCreature("CULTT2",[1029.880],NE)
CreateCreature("CULTT2",[987.903],NE)
CreateCreature("CULTT2",[1175.538],SE)
CreateCreature("CULTT2",[1210.511],SE)
CreateCreature("CULTT4",[1470.496],S)
CreateCreature("CULTT4",[1511.476],S)
Enemy()
~ EXIT
END

IF ~  True()
~ THEN BEGIN 6 // from:
  SAY #22012 /* ~Тебя предупреждали, но ты продолжаешь беспокоить меня! Теперь расплачивайся за свою назойливость.~ */
  IF ~~ THEN DO ~CreateCreature("CULTT2",[1040.915],NE)
CreateCreature("CULTT2",[1029.880],NE)
CreateCreature("CULTT2",[987.903],NE)
CreateCreature("CULTT2",[1175.538],SE)
CreateCreature("CULTT2",[1210.511],SE)
CreateCreature("CULTT4",[1470.496],S)
CreateCreature("CULTT4",[1511.476],S)
Enemy()
~ EXIT
END
