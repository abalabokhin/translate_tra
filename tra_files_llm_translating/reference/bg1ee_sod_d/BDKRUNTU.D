// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDKRUNTU.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDKRUNTU~

IF ~~ THEN BEGIN 0 // from:
  SAY #52429 /* ~Не прикасайся ко мне, паразит!~ [BD52429] */
  IF ~~ THEN REPLY #52430 /* ~Разговаривающий доспех? Что-то новенькое.~ */ EXTERN ~BDMKHIIJ~ 56
  IF ~~ THEN REPLY #52431 /* ~Паразит? Это немного грубо, не находишь?~ */ GOTO 1
  IF ~~ THEN REPLY #52432 /* ~Доспехи разговаривают, и голосом, который меня не волнует. Уничтожьте его.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1 0.2
  SAY #52439 /* ~Молчать!~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #52440 /* ~Я Крунтур, главный лорд клана дак'Декантер.~ [BD52440] */
  IF ~~ THEN REPLY #52441 /* ~И пусть <DAYNIGHTALL> принесёт вам удачу, Крунтур, лорд дак'Декантер.~ */ GOTO 3
  IF ~~ THEN REPLY #52442 /* ~Ты уверен? Ты не похож на лорда клана дак'Декантер. Ты похож на доспех.~ */ GOTO 3
  IF ~  CheckStatGT(Player1,12,WIS)
!Alignment(Player1,NEUTRAL_EVIL)
!Alignment(Player1,CHAOTIC_EVIL)
!Alignment(Player1,LAWFUL_EVIL)
~ THEN REPLY #52443 /* ~Ты декантерский гоблин? Осторожно, M'Кхиин. Декантер — хитрый и порочный тип твоих сородичей.~ */ EXTERN ~BDMKHIIJ~ 63
  IF ~  CheckStatGT(Player1,12,WIS)
IsValidForPartyDialogue("Baeloth")
OR(3)
Alignment(Player1,NEUTRAL_EVIL)
Alignment(Player1,CHAOTIC_EVIL)
Alignment(Player1,LAWFUL_EVIL)
~ THEN REPLY #52444 /* ~Декантерский гоблин. Хитрее... и порочнее... чем обычная разновидность. Тебе бы не помешало послушать его, М'Кхиин. Может чему-нибудь научишься.~ */ EXTERN ~BDBAELOJ~ 22
  IF ~  CheckStatGT(Player1,12,WIS)
!IsValidForPartyDialogue("Baeloth")
OR(3)
Alignment(Player1,NEUTRAL_EVIL)
Alignment(Player1,CHAOTIC_EVIL)
Alignment(Player1,LAWFUL_EVIL)
~ THEN REPLY #52444 /* ~Декантерский гоблин. Хитрее... и порочнее... чем обычная разновидность. Тебе бы не помешало послушать его, М'Кхиин. Может чему-нибудь научишься.~ */ EXTERN ~BDMKHIIJ~ 61
  IF ~~ THEN REPLY #52445 /* ~У меня нет времени на эту ерунду. М'Кхиин, возьми то, что ты можешь использовать, но сделай это быстро.~ */ EXTERN ~BDMKHIIJ~ 58
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.1
  SAY #52453 /* ~Ты издеваешься надо мной, <PRO_RACE>?~ [BD52453] */
  IF ~~ THEN EXTERN ~BDMKHIIJ~ 62
END

IF ~~ THEN BEGIN 4 // from:
  SAY #52455 /* ~Я умер. Но я не оставлю своих доспехи, о нет. Они мои... МОИ! И ничьи больше!~ [BD52455] */
  IF ~~ THEN REPLY #52457 /* ~Теперь они М'Кхиин.~ */ GOTO 6
  IF ~~ THEN REPLY #52458 /* ~Видишь, теперь мне точно НУЖНО отдать твои доспехи моей подруге.~ */ GOTO 6
  IF ~~ THEN REPLY #52459 /* ~Посмотрим. Решение за тобой, М'Кхиин. Эти доспехи превосходят то, что у тебя есть во всех отношениях, кроме очевидного.~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from:
  SAY #52461 /* ~Нечего бояться? Я Крунтур дак'Декантер! Главный лорд! Военачальник своего клана!~ [BD52461] */
  IF ~~ THEN EXTERN ~BDMKHIIJ~ 64
END

IF ~~ THEN BEGIN 6 // from: 4.0 4.1 4.2
  SAY #52463 /* ~ЧТО?! Ты хочешь осквернить мои доспехи этой... женщиной? НИКОГДА! Я этого не позволю!~ [BD52463] */
  IF ~~ THEN REPLY #52464 /* ~Она сама решит, носить его или нет.~ */ EXTERN ~BDMKHIIJ~ 58
  IF ~~ THEN REPLY #52465 /* ~Ты можешь этому помешать?~ */ GOTO 7
  IF ~~ THEN REPLY #52466 /* ~Я поступлю так, как захочу, и ты меня не остановишь. Ты должна использовать этот доспех, М'Кхиин. Его преимущества более чем перевешивают недовольство Крунтура.~ */ EXTERN ~BDMKHIIJ~ 60
END

IF ~~ THEN BEGIN 7 // from: 6.1
  SAY #52467 /* ~Я сотру твои кости в порошок! Выпью твою кровь, как вино! Я высосу её душу из тела и свалю останки в кучу костей!~ [BD52467] */
  IF ~~ THEN EXTERN ~BDMKHIIJ~ 65
END

IF ~  Global("bd_SDD221e","global",2)
~ THEN BEGIN 8 // from:
  SAY #52473 /* ~Сними их! Сними доспехи сейчас же!~ [BD52473] */
  IF ~~ THEN EXTERN ~BDMKHIIJ~ 67
END

IF ~~ THEN BEGIN 9 // from:
  SAY #52475 /* ~Ты не посмеешь.~ [BD52475] */
  IF ~~ THEN EXTERN ~BDMKHIIJ~ 68
  IF ~  IsValidForPartyDialogue("Safana")
~ THEN EXTERN ~BDSAFANJ~ 52
END

IF ~~ THEN BEGIN 10 // from:
  SAY #52479 /* ~Эх. Так или иначе, мне больше нечего тебе сказать.~ */
  IF ~~ THEN DO ~SetGlobal("bd_SDD221e","global",3)
~ EXIT
END

IF ~  Global("bd_SDD221e","global",1)
~ THEN BEGIN 11 // from:
  SAY #52481 /* ~Ха! Женщина боится меня, как и положено!~ [BD52481] */
  IF ~~ THEN EXTERN ~BDMKHIIJ~ 67
END
