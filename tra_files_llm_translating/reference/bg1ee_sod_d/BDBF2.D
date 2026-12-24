// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDBF2.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDBF2~

IF ~~ THEN BEGIN 0 // from:
  SAY #43417 /* ~Мы не в силах ей помочь, сын.~ */
  IF ~~ THEN GOTO 1
  IF ~  IsValidForPartyDialogue("KHALID")
~ THEN EXTERN ~BDKHALID~ 72
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #43419 /* ~Что тут происходит, Хесс? Ты должен был защитить нас от таких нападений!~ */
  IF ~~ THEN EXTERN ~BDWYNAN~ 4
END

IF ~~ THEN BEGIN 2 // from:
  SAY #43443 /* ~Все это прекрасно и замечательно, но что мы будем с этим делать?~ */
  IF ~~ THEN REPLY #43444 /* ~Скорей всего ответ найдется в лагере освободителей. Ведь это они ответственны за это нападение.~ */ EXTERN ~BDWYNAN~ 8
  IF ~~ THEN REPLY #43445 /* ~Что ты думаешь, Винан?~ */ EXTERN ~BDWYNAN~ 8
  IF ~  IsValidForPartyDialogue("EDWIN")
~ THEN REPLY #43446 /* ~Эдвин? Есть идеи?~ */ EXTERN ~BDEDWINJ~ 31
  IF ~  IsValidForPartyDialogue("BAELOTH")
~ THEN REPLY #43447 /* ~Баэлот, думаю, это по твоей части.~ */ EXTERN ~BDBAELOJ~ 16
  IF ~  IsValidForPartyDialogue("DYNAHEIR")
~ THEN REPLY #43448 /* ~Динахейр, ты можешь что-нибудь сделать?~ */ EXTERN ~BDDYNAHJ~ 91
  IF ~  IsValidForPartyDialogue("KHALID")
OR(2)
Class(Player1,MAGE_ALL)
Class(Player1,BARD)
~ THEN REPLY #43449 /* ~Камень зачарован темной поглощающей силой. Если его оставить без внимания, то по всему форту начнут распространяться болезни и смерть. Чтобы остановить его воздействие, мне понадобится свиток зачарования камня.~ */ EXTERN ~BDKHALID~ 74
  IF ~  !IsValidForPartyDialogue("KHALID")
OR(2)
Class(Player1,MAGE_ALL)
Class(Player1,BARD)
~ THEN REPLY #43449 /* ~Камень зачарован темной поглощающей силой. Если его оставить без внимания, то по всему форту начнут распространяться болезни и смерть. Чтобы остановить его воздействие, мне понадобится свиток зачарования камня.~ */ GOTO 3
  IF ~  IsValidForPartyDialogue("EDWIN")
~ THEN REPLY #43450 /* ~С каждой секундой сила утекает из моего тела. Мне нужно уйти подальше от этого проклятого камня!~ */ EXTERN ~BDEDWINJ~ 31
  IF ~  !IsValidForPartyDialogue("EDWIN")
~ THEN REPLY #43450 /* ~С каждой секундой сила утекает из моего тела. Мне нужно уйти подальше от этого проклятого камня!~ */ EXTERN ~BDWYNAN~ 8
END

IF ~~ THEN BEGIN 3 // from: 2.6
  SAY #43456 /* ~Тебе нужно попасть в лагерь освободителей и найти этот свиток. Без него Бриджфорт несомненно падет.~ */
  IF ~  PartyHasItem("BDSCRL02")
~ THEN REPLY #43462 /* ~Мне повстречался Красный Волшебник в лагере освободителей. У него был этот свиток... может это тот, который мы ищем?~ */ EXTERN ~BDWYNAN~ 10
  IF ~  IsValidForPartyDialogue("GLINT")
~ THEN REPLY #43457 /* ~Я этого не допущу. Я достану этот свиток, можешь рассчитывать на меня.~ */ EXTERN ~BDGLINTJ~ 4
  IF ~  !IsValidForPartyDialogue("GLINT")
~ THEN REPLY #43457 /* ~Я этого не допущу. Я достану этот свиток, можешь рассчитывать на меня.~ */ GOTO 4
  IF ~~ THEN REPLY #43458 /* ~Мне? Почему именно мне достается рисковать своей жизнью, чтобы спасти всех? Хорошо, я займусь этим.~ */ GOTO 4
  IF ~~ THEN REPLY #43459 /* ~Если форт падет, я паду вместе с ним. Похоже, у меня нет выбора.~ */ EXTERN ~BDWYNAN~ 9
END

IF ~~ THEN BEGIN 4 // from: 3.2 3.3
  SAY #43461 /* ~У нас мало времени... я чувствую, как магия камня проходит через мое тело, даже когда мы говорим. Ступай, достань свиток... Спаси нас всех.~ */
  IF ~~ THEN EXTERN ~BDWYNAN~ 9
END
