// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : OBETB.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~OBETB~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #10742 /* ~<CHARNAME>, Смотритель Врат попросил подготовить для тебя группу! Полагаю, это будет небольшая тренировка ведения командного боя. Что ж, я сделал ее достаточно простой для тебя. Кандероус, Мордэйн, Арканис, Дедер и Оспрей, все они присоединятся к тебе. Ты будешь полностью их контролировать, так же как и тех, кто может присоединиться к тебе позже, во время твоих странствий.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #10744 /* ~Как только все они присоединятся к тебе, я начну создавать иллюзии обычных монстров, которых ты сможешь встретить за пределами безопасных стен этой крепости. Эти иллюзии будут атаковать твой отряд, и тебе придется отдавать необходимые приказы, чтобы избавиться от них. Помни, эти существа — иллюзии, и поэтому не смогут причинить тебе вреда. Но тебе нужно приложить все усилия, чтобы уничтожить их, ведь в реальном мире боль, страдания и даже смерть будут уже настоящими.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #10746 /* ~У некоторых из твоих спутников есть магические предметы, такие как зелья и жезлы. Их нужно разместить в ячейках для быстрого использования соответствующих персонажей. Кроме того, некоторые спутники знают заклинания. Их можно использовать во время боя. Помни, даже ворам и бойцам, может пригодиться знание боевых заклинаний.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #10747 /* ~Время от времени я буду спрашивать, не хватит ли с тебя. Если да, то я телепортирую тебя обратно на улицу. Но если захочешь продолжать тренировку, я буду создавать для тебя новые иллюзии, с которыми ты сможешь драться. Ну что, начинаем? Отлично, тогда приготовься!~ */
  IF ~~ THEN DO ~ActionOverride("Osprey",JoinParty())
ActionOverride("Canderous",JoinParty())
ActionOverride("Mordaine",JoinParty())
ActionOverride("Arkanis",JoinParty())
ActionOverride("Deeder",JoinParty())
CreateCreature("igibber",[724.660],S)
CreateCreature("igibber",[754.701],S)
CreateCreature("igibber",[698.568],S)
CreateCreature("igibber",[823.574],S)
CreateCreature("igibber",[919.533],S)
CreateCreature("igibber",[798.460],S)
~ EXIT
END

IF ~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 4 // from:
  SAY #10748 /* ~Ну что, достаточно? Если хочешь уйти, я телепортирую тебя обратно на улицу, а если нет, тогда готовься к следующему бою.~ */
  IF ~~ THEN REPLY #10749 /* ~Давай еще монстров, я пока не собираюсь уходить.~ */ GOTO 6
  IF ~~ THEN REPLY #10750 /* ~Думаю, с меня хватит. Выведи меня отсюда.~ */ GOTO 5
  IF ~~ THEN REPLY #11255 /* ~Прямо сейчас я дерусь с монстрами. Спроси меня позже, захочу ли я еще сражаться.~ */ DO ~SetNumTimesTalkedTo(1)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 4.1 7.1 9.1 11.1 14.1
  SAY #10751 /* ~Ну, хорошо. Как только я телепортирую тебя на улицу, попасть сюда обратно ты уже не сможешь. Это для твоей же безопасности, ведь некоторые иллюзии, которые я использую, иногда могут быть весьма опасны.~ */
  IF ~~ THEN DO ~ClearAllActions()
SetInterrupt(FALSE)
ActionOverride("Osprey",LeaveParty())
ActionOverride("Canderous",LeaveParty())
ActionOverride("Mordaine",LeaveParty())
ActionOverride("Arkanis",LeaveParty())
ActionOverride("Deeder",LeaveParty())
TakePartyItemAll("IAROW01")
TakePartyItemAll("IDART01")
TakePartyItemAll("ILEAT04")
TakePartyItemAll("ISW1H07")
TakePartyItem("POTN14")
TakePartyItemAll("IPOTN08")
TakePartyItemAll("IHELM10")
TakePartyItemAll("ICHAN01")
TakePartyItemAll("ISHLD03")
TakePartyItemAll("ISHLD03")
TakePartyItemAll("IAX1H01")
TakePartyItem("WAND03")
TakePartyItemAll("IHELM01")
TakePartyItemAll("IPLAT01")
TakePartyItemAll("ISHLD02")
TakePartyItemAll("IBLUN04")
TakePartyItemAll("IBOW03")
TakePartyItem("WAND11")
TakePartyItem("WAND12")
TakePartyItemAll("IHAMM01")
TakePartyItemAll("ICHAN04")
SetGlobal("OBE","GLOBAL",0)
SetGlobal("2643Door","GLOBAL",0)
ActionOverride("Osprey",DestroySelf())
ActionOverride("Canderous",DestroySelf())
ActionOverride("Mordaine",DestroySelf())
ActionOverride("Arkanis",DestroySelf())
ActionOverride("Deeder",DestroySelf())
ActionOverride(Player1,LeaveAreaLUA("AR2600","",[3127.2983],E))
SetInterrupt(TRUE)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.0
  SAY #31138 /* ~Хорошо! Тогда я создам еще иллюзорных монстров. На этот я создам несколько ксвартов. Как правило, ксварты живут в горах, но часто их можно встретить и на Прибрежном Пути. Кстати, если ты хочешь использовать жезл, который есть у Оспрей, просто нажми, удерживай, а потом отпусти его значок в ее инвентаре. После этого появится окно описания жезла. В нижней части этого окна будет кнопка с надписью «Опознание». Нажми на эту кнопку, чтобы опознать жезл, и тогда ты сможешь поместить его в ячейку для быстрого использования Оспрей, где она сможет использовать его в бою. Если в твоем отряде будет маг, который знает заклинание «Опознание», то тебе нужно будет поместить неизвестный предмет в его инвентарь и следовать указаниям, которые я тебе дал.~ */
  IF ~~ THEN DO ~CreateCreature("ixvart",[724.660],S)
CreateCreature("ixvart",[754.701],S)
CreateCreature("ixvart",[698.568],S)
CreateCreature("ixvart",[823.574],S)
CreateCreature("ixvart",[919.533],S)
CreateCreature("ixvart",[798.460],S)
~ EXIT
END

IF ~  NumberOfTimesTalkedTo(2)
~ THEN BEGIN 7 // from:
  SAY #10753 /* ~Ну что, достаточно? Если хочешь уйти, я телепортирую тебя обратно на улицу, а если нет, тогда готовься к следующему бою.~ */
  IF ~~ THEN REPLY #10756 /* ~Давай еще монстров, я пока не собираюсь уходить.~ */ GOTO 8
  IF ~~ THEN REPLY #10757 /* ~Думаю, с меня хватит. Выведи меня отсюда.~ */ GOTO 5
  IF ~~ THEN REPLY #11256 /* ~Прямо сейчас я дерусь с монстрами. Спроси меня позже, захочу ли я еще сражаться.~ */ DO ~SetNumTimesTalkedTo(2)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #10755 /* ~Хорошо! Тогда я создам еще иллюзорных монстров. На этот раз я создам несколько скелетов. Постарайся удержать их на расстоянии с помощью способности Оспрей «Изгнание нежити», щелкнув по значку с черепом на ее панели.~ */
  IF ~~ THEN DO ~CreateCreature("iskelet",[724.660],S)
CreateCreature("iskelet",[754.701],S)
CreateCreature("iskelet",[698.568],S)
CreateCreature("iskelet",[823.574],S)
CreateCreature("iskelet",[919.533],S)
CreateCreature("iskelet",[798.460],S)
~ EXIT
END

IF ~  NumberOfTimesTalkedTo(3)
~ THEN BEGIN 9 // from:
  SAY #10758 /* ~Ну что, достаточно? Если хочешь уйти, я телепортирую тебя обратно на улицу, а если нет, тогда готовься к следующему бою.~ */
  IF ~~ THEN REPLY #10759 /* ~Давай еще монстров, я пока не собираюсь уходить.~ */ GOTO 10
  IF ~~ THEN REPLY #10760 /* ~Думаю, с меня хватит. Выведи меня отсюда.~ */ GOTO 5
  IF ~~ THEN REPLY #11257 /* ~Прямо сейчас я дерусь с монстрами. Спроси меня позже, захочу ли я еще сражаться.~ */ DO ~SetNumTimesTalkedTo(3)
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #10761 /* ~Хорошо! Тогда я создам еще иллюзорных монстров. На этот раз я создам кобольдов. У них есть луки, так что тебе придется использовать другую тактику для борьбы с ними.~ */
  IF ~~ THEN DO ~CreateCreature("ikobold",[724.660],S)
CreateCreature("ikobold",[754.701],S)
CreateCreature("ikobold",[698.568],S)
CreateCreature("ikobold",[823.574],S)
CreateCreature("ikobold",[919.533],S)
CreateCreature("ikobold",[798.460],S)
~ EXIT
END

IF ~  NumberOfTimesTalkedTo(4)
~ THEN BEGIN 11 // from:
  SAY #10762 /* ~Ну что, достаточно? Если хочешь уйти, я телепортирую тебя обратно на улицу, а если нет, тогда готовься к следующему бою.~ */
  IF ~~ THEN REPLY #10764 /* ~Давай еще монстров, я пока не собираюсь уходить.~ */ GOTO 12
  IF ~~ THEN REPLY #10765 /* ~Думаю, с меня хватит. Выведи меня отсюда.~ */ GOTO 5
  IF ~~ THEN REPLY #11258 /* ~Прямо сейчас я дерусь с монстрами. Спроси меня позже, захочу ли я еще сражаться.~ */ DO ~SetNumTimesTalkedTo(4)
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #10766 /* ~Хорошо! Тогда я создам еще иллюзорных монстров. На этот раз я создам таслоев. Обычно их можно встретить только в лесах. Но с другой стороны, Клоаквуд всего лишь в нескольких днях пути на север от Кендлкипа.~ */
  IF ~~ THEN DO ~CreateCreature("itasloi",[724.660],S)
CreateCreature("itasloi",[754.701],S)
CreateCreature("itasloi",[698.568],S)
CreateCreature("itasloi",[823.574],S)
CreateCreature("itasloi",[919.533],S)
CreateCreature("itasloi",[798.460],S)
~ EXIT
END

IF ~  NumberOfTimesTalkedTo(10)
~ THEN BEGIN 13 // from:
  SAY #10767 /* ~Думаю, на сегодня достаточно сражений. Ты выглядишь весьма устало, да и мои магические способности тоже не безграничны. Сейчас я телепортирую тебя наружу, и думаю, тебе самое время поговорить со своим приемным отцом Горионом. Ты уже не сможешь вернуться в этот подвал после телепортации. Это для твоей же безопасности, ведь некоторые иллюзии, которые я использую, иногда могут быть очень опасны.~ */
  IF ~~ THEN DO ~ClearAllActions()
SetInterrupt(FALSE)
ActionOverride("Osprey",LeaveParty())
ActionOverride("Canderous",LeaveParty())
ActionOverride("Mordaine",LeaveParty())
ActionOverride("Arkanis",LeaveParty())
ActionOverride("Deeder",LeaveParty())
TakePartyItemAll("IAROW01")
TakePartyItemAll("IDART01")
TakePartyItemAll("ILEAT04")
TakePartyItemAll("ISW1H07")
TakePartyItem("POTN14")
TakePartyItemAll("IPOTN08")
TakePartyItemAll("IHELM10")
TakePartyItemAll("ICHAN01")
TakePartyItemAll("ISHLD03")
TakePartyItemAll("ISHLD03")
TakePartyItemAll("IAX1H01")
TakePartyItem("WAND03")
TakePartyItemAll("IHELM01")
TakePartyItemAll("IPLAT01")
TakePartyItemAll("ISHLD02")
TakePartyItemAll("IBLUN04")
TakePartyItemAll("IBOW03")
TakePartyItem("WAND11")
TakePartyItem("WAND12")
TakePartyItemAll("IHAMM01")
TakePartyItemAll("ICHAN04")
SetGlobal("OBE","GLOBAL",0)
SetGlobal("2643Door","GLOBAL",0)
ActionOverride(Player1,LeaveAreaLUA("AR2600","",[3127.2983],E))
SetInterrupt(TRUE)
~ EXIT
END

IF ~  True()
~ THEN BEGIN 14 // from:
  SAY #10768 /* ~Ну что, достаточно? Если хочешь уйти, я телепортирую тебя обратно на улицу, а если нет, тогда готовься к следующему бою.~ */
  IF ~~ THEN REPLY #10769 /* ~Давай еще монстров, я пока не собираюсь уходить.~ */ GOTO 15
  IF ~~ THEN REPLY #10770 /* ~Думаю, с меня хватит. Выведи меня отсюда.~ */ GOTO 5
  IF ~~ THEN REPLY #11259 /* ~Прямо сейчас я дерусь с монстрами. Спроси меня позже, захочу ли я еще сражаться.~ */ EXIT
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #10771 /* ~Хорошо! Тогда я создам еще иллюзорных монстров.~ */
  IF ~~ THEN DO ~CreateCreature("ihobgob",[724.660],S)
CreateCreature("ihobgob",[754.701],S)
CreateCreature("ihobgob",[698.568],S)
CreateCreature("ihobgob",[823.574],S)
CreateCreature("ihobgob",[919.533],S)
CreateCreature("ihobgob",[798.460],S)
~ EXIT
END
