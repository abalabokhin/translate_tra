// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPWATER.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPWATER~

IF ~  Dead("bdwe1str")
~ THEN BEGIN 0 // from:
  SAY #41394 /* ~Что ты сделал<PRO_HIMHER>? Где Риштишаа?~ */
  IF ~~ THEN REPLY #41395 /* ~Если ты имеешь в виду одного из элементалей воды, боюсь, что я убил<PRO_HIMHER> его. Прошу, позволь мне объяснить, что произошло.~ */ GOTO 1
  IF ~  CheckStatGT(LastTalkedToBy,13,WIS)
~ THEN REPLY #41326 /* ~Пусть <DAYNIGHTALL> благоволит тебе, госпожа. Полагаю, что Риштишаа — один из элементалей воды... Хотелось бы, чтобы у меня были хорошие новости насчет его судьбы.~ */ GOTO 1
  IF ~~ THEN REPLY #41396 /* ~Я знаю, что это плохо выглядит. Хорошо, ЭТО — плохо. Но позволь мне объясниться.~ */ GOTO 1
  IF ~~ THEN REPLY #41397 /* ~Твои компаньоны казнены. Будь осторожнее, чтобы не последовать за ними.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #41398 /* ~Эти водяные... из них струится насилие и смерть. Ты это сделал!~ */
  IF ~~ THEN REPLY #41399 /* ~Уверяю, что я уничтожил<PRO_HIMHER> их без каких-либо задних мыслей. Это недоразумение.~ */ GOTO 2
  IF ~~ THEN REPLY #41400 /* ~Это была вина того волшебника. Он пытался поработить твоих друзей.~ */ GOTO 2
  IF ~~ THEN REPLY #41401 /* ~Да, и сделаю это еще раз, если ты не покинешь это место сейчас же.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.3 1.0 1.1 1.2
  SAY #41402 /* ~Я нашлю на тебя смерть, как и ты моему другу Риштишаа!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~  Dead("bdstrunk")
Global("bd_pc_met_strunk","global",0)
~ THEN BEGIN 3 // from:
  SAY #71121 /* ~Благглагл, мой друг, я услышал твой зов! Риштиша? Где ты? Ты здесь...?Нет, нет, вижу, что нет...~ */
  IF ~~ THEN GOTO 4
END

IF ~  Dead("bdstrunk")
Global("bd_pc_met_strunk","global",1)
~ THEN BEGIN 4 // from: 3.0
  SAY #41403 /* ~Как так? Я прихожу освободить своих элементалей-компаньонов, а они уже на свободе.~ */
  IF ~  IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #41404 /* ~Волшебник пытался подчинить их своей воле. Я покончу с его злыми умыслами.~ */ EXTERN ~BDJAHEIJ~ 40
  IF ~  !IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #41404 /* ~Волшебник пытался подчинить их своей воле. Я покончу с его злыми умыслами.~ */ GOTO 6
  IF ~~ THEN REPLY #41405 /* ~Благодаря мне. <CHARNAME>, освободите<PRO_SONDAUGHTER> порабощенных элементалей, к твоим услугам.~ */ GOTO 5
  IF ~~ THEN REPLY #41406 /* ~Волшебник, который подчинил твоих людей, оскорбил меня. Я оборвал<PRO_HIMHER> его жизнь.~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 4.2
  SAY #41407 /* ~Ха! Существо из плоти любит себя.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 4.1 4.3 5.0
  SAY #41412 /* ~Твой поступок заслуживает награды. Он выглядит, как обычный камень, но его сила велика. С его помощью ты можешь удалить любое пятно или загрязнение из воды, независимо от того, насколько ее осквернили.~ */
  IF ~~ THEN REPLY #41413 /* ~Весьма ценное сокровище. Спасибо тебе.~ */ GOTO 7
  IF ~~ THEN REPLY #41414 /* ~Конечно хотелось получить нечто большее, вроде сапфира размером с мою голову, но обойдусь и этим.~ */ GOTO 7
  IF ~~ THEN REPLY #41415 /* ~Я возможно найду ему применение. А теперь мне нужно идти.~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0 6.1 6.2
  SAY #41416 /* ~Прощай. Помни, что у тебя есть друг среди водного народа, всегда.~ */
  IF ~  Global("bd_pc_met_strunk","global",0)
~ THEN DO ~SetGlobal("BD_NEREID_FRIEND","GLOBAL",1)
AddexperienceParty(12000)
AddJournalEntry(71122,QUEST_DONE)
GiveItem("bdmisc05",LastTalkedToBy)
CreateVisualEffectObject("RIPPLE_2",Myself)
DestroySelf()
~ EXIT
  IF ~  Global("bd_pc_met_strunk","global",1)
~ THEN DO ~SetGlobal("BD_NEREID_FRIEND","GLOBAL",1)
AddexperienceParty(12000)
AddJournalEntry(49283,QUEST_DONE)
GiveItem("bdmisc05",LastTalkedToBy)
CreateVisualEffectObject("RIPPLE_2",Myself)
DestroySelf()
~ EXIT
END
