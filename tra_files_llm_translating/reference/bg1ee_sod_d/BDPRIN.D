// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPRIN.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPRIN~

IF ~  Global("bd_prin_fail","LOCALS",0)
~ THEN BEGIN 0 // from:
  SAY #43104 /* ~Оу, привет! Извиняюсь, что не поприветствовала тебя раньше. Я была немного... отвлечена? Не заметила тебя.~ */
  IF ~  Global("bd_124_status","global",0)
~ THEN REPLY #43105 /* ~Извинения не нужны. Я не хотел<PRO_HIMHER> отвлекать тебя от песни.~ */ GOTO 2
  IF ~  Global("bd_124_status","global",0)
~ THEN REPLY #43106 /* ~Ты поешь этому камню?~ */ GOTO 2
  IF ~  Global("bd_124_status","global",0)
~ THEN REPLY #43107 /* ~Не удивительно, учитывая то, что ты делаешь.~ */ GOTO 2
  IF ~  Global("bd_124_status","global",1)
!Global("bd_menhir_plot","GLOBAL",6)
~ THEN REPLY #47291 /* ~Я всё ещё исследую менгиры. Вернусь, когда узнаю больше.~ */ GOTO 8
  IF ~  Global("bd_menhir_plot","GLOBAL",6)
~ THEN REPLY #43108 /* ~Я разгадал<PRO_HIMHER> тайну поющих менгир.~ */ GOTO 13
  IF ~~ THEN REPLY #47292 /* ~Я продолжу свой путь.~ */ GOTO 8
END

IF ~  Global("bd_prin_fail","LOCALS",1)
~ THEN BEGIN 1 // from:
  SAY #43109 /* ~Не подходи ко мне!~ */
  IF ~~ THEN DO ~SetGlobal("bd_prin_fail","LOCALS",2)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 0.1 0.2
  SAY #43110 /* ~Наверное, я выгляжу странновато, не так ли? Это очень необычный камень. Он меня зачаровывает.~ */
  IF ~~ THEN REPLY #43111 /* ~Выглядит старым. Что за надпись на нём вырезана?~ */ GOTO 3
  IF ~~ THEN REPLY #43112 /* ~Ты всегда поешь природным объектам, которые тебя зачаровывают?~ */ GOTO 4
  IF ~~ THEN REPLY #43113 /* ~Ты выглядишь куда больше, чем «странновато». Это всего лишь камень.~ */ GOTO 4
  IF ~~ THEN REPLY #43114 /* ~Хотелось бы и мне находить камни столь притягательными. Оставлю тебя созерцать его тайны.~ */ GOTO 8
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #57264 /* ~К сожалению, я не могу тебе ответить.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 2.1 2.2 3.0
  SAY #43115 /* ~Он не природный. Я бродила по Прибрежному Пути, сочиняла новую песню и услышала гул камня!~ */
  IF ~~ THEN REPLY #43116 /* ~Интригующе. Был ли его гул определенной мелодией? Возможно, он пытался общаться с тобой?~ */ GOTO 5
  IF ~~ THEN REPLY #43117 /* ~Думаю, он пытался общаться с тобой, но что мог сказать камень?~ */ GOTO 5
  IF ~~ THEN REPLY #43118 /* ~Бред какой-то. Многое себе нафантазировала.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0 4.1 4.2
  SAY #43119 /* ~Сначала я подумала, что схожу с ума, но по всей этой стороне встречаются подобные менгиры. Они все отвечают на мое пение.~ */
  IF ~~ THEN DO ~SetGlobal("bd_124_status","global",1)
AddJournalEntry(61719,QUEST)
TriggerActivation("menhir1",TRUE)
TriggerActivation("menhir2",TRUE)
TriggerActivation("menhir3",TRUE)
TriggerActivation("menhir4",TRUE)
TriggerActivation("menhir5",TRUE)
TriggerActivation("menhir6",TRUE)
~ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #43120 /* ~Когда я пою сразу нескольким, их отклик длится дольше. Тем не менее, со временем они затихают. Я бы попыталась найти их всех, но в лесу очень опасно.~ */
  IF ~~ THEN REPLY #43121 /* ~Спасибо, что поделилась своей историей. Я поищу эти менгиры.~ */ GOTO 7
  IF ~~ THEN REPLY #43122 /* ~Можно мне попробовать спеть твоему менгиру?~ */ GOTO 12
  IF ~~ THEN REPLY #43123 /* ~Возможно, слишком опасно для тебя. Но я найду их.~ */ GOTO 7
  IF ~~ THEN REPLY #43124 /* ~Какая досада. Увы, мне пора идти.~ */ GOTO 8
  IF ~  Global("bd_menhir_shown","MYAREA",0)
Race(Player1,ELF)
~ THEN REPLY #43125 /* ~Не могла бы ты поведать мне, где именно видела эти менгиры?~ */ DO ~SetGlobal("bd_menhir_shown","MYAREA",1)
~ GOTO 9
  IF ~  Global("bd_menhir_shown","MYAREA",0)
Class(Player1,BARD)
~ THEN REPLY #43126 /* ~Не могла бы ты поведать мне, где именно видела эти менгиры?~ */ DO ~SetGlobal("bd_menhir_shown","MYAREA",1)
~ GOTO 10
END

IF ~~ THEN BEGIN 7 // from: 6.0 6.2 11.0 11.2
  SAY #43127 /* ~Если найдешь все и узнаешь, почему они поют, то вернешься и сообщишь мне?~ */
  IF ~~ THEN REPLY #43128 /* ~Конечно.~ */ GOTO 8
  IF ~~ THEN REPLY #43129 /* ~Возможно.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 0.3 0.5 2.3 6.3 7.0 7.1
  SAY #43130 /* ~Я буду здесь петь камню.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 6.4 11.3
  SAY #43131 /* ~С радостью отмечу их местоположение на твоей карте. Сделаю всё ради другого эльфа!~ */
  IF ~~ THEN DO ~AddMapNoteColor([1171.642],45608,SLATE)
AddMapNoteColor([1761.822],45608,SLATE)
AddMapNoteColor([553.2053],45608,SLATE)
AddMapNoteColor([1511.3368],45608,SLATE)
AddMapNoteColor([4265.1982],45608,SLATE)
AddMapNoteColor([4907.3030],45608,SLATE)
~ GOTO 11
END

IF ~~ THEN BEGIN 10 // from: 6.5 11.4
  SAY #43132 /* ~С радостью отмечу их местоположение на карте коллеги-барда.~ */
  IF ~~ THEN DO ~AddMapNoteColor([1171.642],45608,SLATE)
AddMapNoteColor([1761.822],45608,SLATE)
AddMapNoteColor([553.2053],45608,SLATE)
AddMapNoteColor([1511.3368],45608,SLATE)
AddMapNoteColor([4265.1982],45608,SLATE)
AddMapNoteColor([4907.3030],45608,SLATE)
~ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 9.0 10.0 12.0
  SAY #43133 /* ~Могу я еще чем-нибудь помочь?~ */
  IF ~~ THEN REPLY #43134 /* ~Думаю, что нет. Я отправляюсь на поиски менгиров.~ */ GOTO 7
  IF ~~ THEN REPLY #43135 /* ~Могу я спеть твоему менгиру?~ */ GOTO 12
  IF ~~ THEN REPLY #43136 /* ~Нет. Мне пора идти.~ */ GOTO 7
  IF ~  Global("bd_menhir_shown","MYAREA",0)
Race(Player1,ELF)
~ THEN REPLY #43137 /* ~Где именно ты видела эти остальные менгиры?~ */ DO ~SetGlobal("bd_menhir_shown","MYAREA",1)
~ GOTO 9
  IF ~  Global("bd_menhir_shown","MYAREA",0)
Class(Player1,BARD)
~ THEN REPLY #43138 /* ~Где я могу найти эти остальные менгиры, о которых ты говорила?~ */ DO ~SetGlobal("bd_menhir_shown","MYAREA",1)
~ GOTO 10
END

IF ~~ THEN BEGIN 12 // from: 6.1 11.1
  SAY #43139 /* ~Почему бы и нет. Просто подойди к нему и пой.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 13 // from: 0.4
  SAY #43140 /* ~Да? Это чудесно! Расскажи мне всё!~ */
  IF ~~ THEN REPLY #43141 /* ~История начинается, когда бард, Кроммус, влюбляется в красивую Карлин...~ */ GOTO 14
  IF ~~ THEN REPLY #43142 /* ~Нет, думаю, что не буду.~ */ GOTO 16
END

IF ~~ THEN BEGIN 14 // from: 13.0 16.2
  SAY #43143 /* ~Это потрясающе. История Кроммуса станет эпической балладой. Моей благодарности нет предела! ~ */
  IF ~~ THEN REPLY #43144 /* ~Удачи в твоем сочинении.~ */ GOTO 15
  IF ~~ THEN REPLY #43145 /* ~Само собой мне причитается часть прибыли от этой песни.~ */ GOTO 15
  IF ~~ THEN REPLY #43146 /* ~Мне она кажется слишком сентиментальной, жалкой историей. Но о вкусах не спорят.~ */ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0 14.1 14.2
  SAY #43148 /* ~Пожалуйста, возьми эту дудочку. На первый взгляд она ничем не примечательна, но на деле усиливает способности любого заклинателя, который носит ее с собой. Теперь мне нужно начать сочинять. Эта песня станет моим главным достижением!~ */
  IF ~~ THEN DO ~SetGlobal("bd_menhir_plot","GLOBAL",7)
GiveItem("BDMISC10",LastTalkedToBy)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 13.1
  SAY #43151 /* ~Ч-что? Почему ты так поступаешь?~ */
  IF ~~ THEN REPLY #43152 /* ~Это отличная история. Приберегу ее для себя.~ */ GOTO 17
  IF ~~ THEN REPLY #43153 /* ~Потому что я могу.~ */ GOTO 17
  IF ~~ THEN REPLY #43154 /* ~Расслабься, Прин. Я шучу или пытаюсь, по крайне мере. Я расскажу тебе историю. История начинается, когда бард, Кроммус, влюбляется в красивую Карлин...~ */ GOTO 14
END

IF ~~ THEN BEGIN 17 // from: 16.0 16.1
  SAY #43155 /* ~Ты жестокая, ужасная личность... оставь меня в покое! Убирайся прочь, я не собираюсь терпеть тебя ни секунды больше. Уходи!~ */
  IF ~~ THEN DO ~SetGlobal("bd_prin_fail","LOCALS",1)
~ EXIT
END
