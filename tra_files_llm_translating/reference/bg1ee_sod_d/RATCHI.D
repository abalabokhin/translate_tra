// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : RATCHI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~RATCHI~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #19770 /* ~Моя Крысеныш! Моя уничтожить всех, кто выступать против мой народ. Почувствуй гнев Крысеныша, почувствуй мой гнев и трепещи!~ */
  IF ~~ THEN REPLY #19771 /* ~Почувствовать твой гнев? Во имя всех богов, ты ведь всего лишь кобольд. Мне кажется, ты слегка перепутал, кто тут должен трепетать. Сейчас я покромсаю тебя, недоросток собакоголовый!~ */ GOTO 1
  IF ~~ THEN REPLY #19772 /* ~Что еще за твой народ?~ */ GOTO 3
  IF ~~ THEN REPLY #19773 /* ~Пожалуйста, не причиняй мне зла, о могущественный Крысеныш.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #19774 /* ~Твоя недооценивать Крысеныша! Твоя заплатить за эту ошибку. *тявкает*~ */
  IF ~~ THEN DO ~CreateCreature("KOBCOMM",[2159.1673],S)
CreateCreature("KOBCOMM",[2211.1848],S)
CreateCreature("KOBCOMM",[2455.1828],S)
CreateCreature("KOBCOMM",[2534.1769],S)
CreateCreature("KOBCOMM",[2594.1739],S)
CreateCreature("KOBCOMM",[2660.1972],S)
CreateCreature("KOBCOMM",[2647.2091],S)
CreateCreature("KOBCOMM",[2047.2233],S)
CreateCreature("KOBCOMM",[1972.2088],S)
CreateCreature("KOBCOMM",[1931.1913],S)
CreateCreature("KOBCOMM",[2727.2113],S)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.2
  SAY #19775 /* ~Твоя издеваться над Крысенышем! Никто не сметь издеваться над Крысенышем и остаться жить! *тявкает*~ */
  IF ~~ THEN DO ~CreateCreature("KOBCOMM",[2159.1673],S)
CreateCreature("KOBCOMM",[2211.1848],S)
CreateCreature("KOBCOMM",[2455.1828],S)
CreateCreature("KOBCOMM",[2534.1769],S)
CreateCreature("KOBCOMM",[2594.1739],S)
CreateCreature("KOBCOMM",[2660.1972],S)
CreateCreature("KOBCOMM",[2647.2091],S)
CreateCreature("KOBCOMM",[2047.2233],S)
CreateCreature("KOBCOMM",[1972.2088],S)
CreateCreature("KOBCOMM",[1931.1913],S)
CreateCreature("KOBCOMM",[2727.2113],S)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.1
  SAY #19776 /* ~Мой народ править глубинами. Мы процветать там, куда твой народ скидывать отбросы. Племя Крысеныша сильнее, чем все остальные. Племя Крысеныша тренироваться, чтобы победить любого... ЛЮБОГО. Никто не устоять перед Крысенышем и его племенем!~ */
  IF ~~ THEN REPLY #19777 /* ~Это чудесно, что ты живешь здесь, куда мы сваливаем все свои отходы. Ты должен этим гордиться.~ */ GOTO 4
  IF ~~ THEN REPLY #19778 /* ~Не сомневаюсь, что одолею тебя, Крысеныш.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0 3.1
  SAY #19779 /* ~Твоя недооценивать Крысеныша. Многие так делать. Арфисты так делать. И все почувствовать на себе гнев Крысеныша!~ */
  IF ~~ THEN DO ~CreateCreature("KOBCOMM",[2159.1673],S)
CreateCreature("KOBCOMM",[2211.1848],S)
CreateCreature("KOBCOMM",[2455.1828],S)
CreateCreature("KOBCOMM",[2534.1769],S)
CreateCreature("KOBCOMM",[2594.1739],S)
CreateCreature("KOBCOMM",[2660.1972],S)
CreateCreature("KOBCOMM",[2647.2091],S)
CreateCreature("KOBCOMM",[2047.2233],S)
CreateCreature("KOBCOMM",[1972.2088],S)
CreateCreature("KOBCOMM",[1931.1913],S)
CreateCreature("KOBCOMM",[2727.2113],S)
Enemy()
~ EXIT
END
