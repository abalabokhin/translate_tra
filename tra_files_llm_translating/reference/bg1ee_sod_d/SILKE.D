// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SILKE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SILKE~

IF ~  Global("SilkeFightOver","GLOBAL",0)
ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
Global("TalkedToGarrick","GLOBAL",1)
Global("SilkeJob","GLOBAL",0)
!Dead("Garrick")
~ THEN BEGIN 0 // from:
  SAY #569 /* ~Приветствую! Вижу, мой Гаррик не слонялся без дела. Судя по твоему внешнему виду, тебе стоит приплатить еще. Сколько мой маленький помощник предложил тебе?~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToGarrick","GLOBAL",2)
~ EXTERN ~GARRIC~ 8
END

IF ~  Global("SilkeFightOver","GLOBAL",0)
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
Global("TalkedToGarrick","GLOBAL",1)
Global("SilkeJob","GLOBAL",0)
!Dead("Garrick")
~ THEN BEGIN 1 // from:
  SAY #570 /* ~Итак, Гаррик, из тех, кого можно было бы нанять, тебе не удалось больше никого найти? Думаю, это подходящая кандидатура. Ты рассчитываешь на 300 золотых, ведь именно эту сумму мой маленький Гаррик предложил тебе, не так ли?~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToGarrick","GLOBAL",2)
~ EXTERN ~GARRIC~ 9
END

IF ~  Global("SilkeFightOver","GLOBAL",0)
ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
Global("TalkedToGarrick","GLOBAL",1)
Global("SilkeJob","GLOBAL",0)
~ THEN BEGIN 2 // from:
  SAY #571 /* ~Итак, Гаррик, из тех, кого можно было бы нанять, не удалось больше никого найти? Думаю, это подходящая кандидатура. Мне жаль, но мой бестолковый помощник, Гаррик, похоже, забыл о стандартах и предложил тебе 300 золотых, не так ли? Так вот, я вынуждена снизить эту сумму до 200 золотых.~ */
  IF ~~ THEN REPLY #583 /* ~Я не люблю, когда меня обманывают, барышня. Прощайте.~ */ DO ~SetGlobal("TalkedToGarrick","GLOBAL",2)
~ EXIT
  IF ~~ THEN REPLY #584 /* ~Конечно, я всё еще в деле.~ */ DO ~SetGlobal("TalkedToGarrick","GLOBAL",2)
SetGlobal("SilkePayment","GLOBAL",200)
~ GOTO 4
END

IF ~~ THEN BEGIN 3 // from:
  SAY #572 /* ~Я подниму твою оплату до 400 золотых.~ */
  IF ~~ THEN DO ~SetGlobal("SilkePayment","GLOBAL",400)
~ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 2.1 3.0
  SAY #573 /* ~Что ж, полагаю, Гаррик уже объяснил, каковы будут твои обязанности. Тебе нужно просто избавиться от головорезов, когда они придут угрожать мне. С ними не должно быть больших проблем, но я бы посоветовала тебе действовать быстро. Ни в коем случае не разговаривай с ними. Один из них маг, чьи загадочные слова могут повлиять даже на самых мудрых.~ */
  IF ~~ THEN DO ~SetGlobal("SilkeJob","GLOBAL",1)
CreateCreature("MERSIL",[3834.1755],S)
CreateCreature("MERSIL2",[3793.1723],S)
CreateCreature("MERSIL3",[3876.1774],S)
ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("Silkecut",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #576 /* ~Не пытайтесь угрожать мне! Я не стану для вас легкой добычей. Я не одна!~ */
  IF ~~ THEN EXTERN ~MERSIL~ 1
END

IF ~~ THEN BEGIN 6 // from:
  SAY #577 /* ~Молчать! На этот раз вам не удастся отвертеться! ВПЕРЕД! Убить их всех!~ */
  IF ~~ THEN REPLY #585 /* ~Они уже покойники!~ */ GOTO 7
  IF ~~ THEN REPLY #586 /* ~Прекрати это безумие. Я не буду убивать тех, кто явно ни в чём не виноват.~ */ GOTO 8
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #578 /* ~Напасть на них, немедленно!~ */
  IF ~~ THEN EXTERN ~GARRIC~ 5
END

IF ~~ THEN BEGIN 8 // from: 6.1
  SAY #579 /* ~Наша сделка расторгнута! В любом случае, тебе явно мешает трусость, чтобы хорошо сражаться. Я сама с ними разберусь, после того, как разделаюсь с тобой!~ */
  IF ~~ THEN EXTERN ~GARRIC~ 5
END

IF ~~ THEN BEGIN 9 // from:
  SAY #580 /* ~Меня всегда тошнило от твоего сопливого альтруизма, Гаррик. Заткнись и не мешайся у меня под ногами.~ */
  IF ~~ THEN EXTERN ~GARRIC~ 11
END

IF ~  Global("AttackedMerchant","GLOBAL",1)
Global("TalkedToGarrick","GLOBAL",2)
Global("SilkeFightOver","GLOBAL",1)
Global("SilkePay","GLOBAL",0)
~ THEN BEGIN 10 // from:
  SAY #582 /* ~Хорошая работа. Вот деньги, которые я должна за твои труды. Возможно, мы еще встретимся.~ */
  IF ~~ THEN DO ~ReputationInc(-2)
SetPlayerSound(Myself,4697,SELECT_COMMON1)
GivePartyGoldGlobal("SilkePayment","GLOBAL")
SetGlobal("SilkePay","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #784 /* ~Приветствую тебя, наемн<MANWOMAN>. Я Силке, выдающаяся драматическая артистка.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("Chapter","GLOBAL",7)
Global("SilkeFightOver","GLOBAL",1)
Global("AttackedSilke","GLOBAL",1)
~ THEN BEGIN 12 // from:
  SAY #6394 /* ~Кто бы мог подумать, что мы снова встретимся. Ну, так что, рассказывай, как твои дела.~ */
  IF ~~ THEN REPLY #7560 /* ~Не пытайся вновь завоевать мое доверие, вероломная сука.~ */ GOTO 13
  IF ~~ THEN REPLY #7561 /* ~У меня всё хорошо, но не благодаря тебе.~ */ GOTO 14
  IF ~~ THEN REPLY #7562 /* ~Зачем ты утруждаешь себя подобными расспросами?~ */ GOTO 15
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #7551 /* ~Давай забудем наши прежние дела и будем наслаждаться этим замечательным приемом. Уверена, черни, вроде тебя, не часто выпадает шанс насладиться подобным великолепием.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 14 // from: 12.1
  SAY #7552 /* ~Рада это слышать.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 15 // from: 12.2
  SAY #7553 /* ~Исключительно из вежливости.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 16 // from:
  SAY #7554 /* ~Будь умницей, уйди. Не хочу показаться грубой, но беседы с тебе подобными не прельщают меня.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("Chapter","GLOBAL",7)
Global("SilkeFightOver","GLOBAL",1)
Global("AttackedSilke","GLOBAL",0)
~ THEN BEGIN 17 // from:
  SAY #7555 /* ~И снова здравствуй. Ну что, как идут твои наемнические дела?~ */
  IF ~~ THEN REPLY #7563 /* ~Просто прекрасно, Силке.~ */ GOTO 18
  IF ~~ THEN REPLY #7564 /* ~Не слишком хорошо.~ */ GOTO 19
  IF ~~ THEN REPLY #7565 /* ~Я здесь, чтобы спасти Великих Герцогов от покушения, а не для того, чтобы наниматься.~ */ GOTO 20
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #7556 /* ~Приятно это слышать, а теперь, до свидания.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 19 // from: 17.1
  SAY #7557 /* ~О, сочувствую тебе, а теперь, до свидания.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 20 // from: 17.2
  SAY #7558 /* ~В самом деле! Как интересно. Только не могу понять, от чего ты их спасаешь. Я бы предложила свою помощь, но я очень занята. Надеюсь, твои геройские дела идут успешно. Раз ты всё еще занимаешься ими, могу сказать, что на севере в башне есть принцесса, которую тоже нужно спасти.~ */
  IF ~~ THEN REPLY #7567 /* ~Принцесса?! Расскажи-ка поподробнее.~ */ GOTO 23
  IF ~~ THEN REPLY #7568 /* ~Заткнись, Силке.~ */ EXIT
END

IF ~  Global("Chapter","GLOBAL",7)
Global("SilkeFightOver","GLOBAL",0)
~ THEN BEGIN 21 // from:
  SAY #7559 /* ~Я бы попросила не беспокоить меня. Сложно сосредоточиться на музыке, когда вокруг ошиваются такие, как ты.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 22 // from:
  SAY #7566 /* ~Прошу меня извинить, но сейчас я ужасно занята.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 23 // from: 20.0
  SAY #7569 /* ~Это был сарказм, тупица.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("AttackedMerchant","GLOBAL",0)
Global("TalkedToGarrick","GLOBAL",2)
Global("SilkeFightOver","GLOBAL",1)
~ THEN BEGIN 24 // from:
  SAY #563 /* ~Ты бесполезная куча дерьма, и не стоишь тех денег, которые я уже заплатила тебе, так что не рассчитывай получить что-то еще.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("TalkedToGarrick","GLOBAL",0)
Global("SilkeFightOver","GLOBAL",0)
~ THEN BEGIN 25 // from:
  SAY #13898 /* ~Прошу прощения, но я вынуждена попросить оставить меня в покое. Я здесь кое-кого жду и не хочу, чтобы меня беспокоили.~ */
  IF ~~ THEN EXIT
END
