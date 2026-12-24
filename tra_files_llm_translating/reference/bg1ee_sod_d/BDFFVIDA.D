// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFFVIDA.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFFVIDA~

IF ~  Global("BD_Rousers","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #58739 /* ~Просто сидите спокойно, пока не прибудут мои помощники.~ */
  IF ~~ THEN REPLY #58740 /* ~Вам нужна помощь? Что здесь происходит, офицер?~ */ GOTO 1
  IF ~~ THEN REPLY #58741 /* ~Поймали негодяев, да?~ */ GOTO 1
  IF ~~ THEN REPLY #58742 /* ~Похоже, у вас ситуация в под контролем. Я лучше пойду.~ */ GOTO 6
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #58743 /* ~Эти беженцы пришли в наш город за помощью, а отплатили за нашу щедрость, устроив уличную драку.~ */
  IF ~~ THEN DO ~AddJournalEntry(61677,QUEST)
~ EXTERN ~BDTANORM~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #58748 /* ~Спасибо, герой. Да, я узнаю тебя. Не мог бы ты сделать нам одолжение?~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 3 // from:
  SAY #58749 /* ~Думаешь, мне это нравится? Подумай ещё раз. Эти люди создавали проблемы, в городе есть законы против таких вещей, я обязана их обеспечивать. И я хотела бы рассчитывать на небольшую помощь.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 2.0 3.0
  SAY #58750 /* ~У меня недостаточно людей, чтобы сопроводить всех этих хулиганов в штаб-квартиру. Не мог бы ты сходить в Пламенный Кулак и сказать Дженксу, что офицеру Виде нужно подкрепление?~ */
  IF ~~ THEN REPLY #58751 /* ~Конечно. Я всегда рад помочь защитникам города.~ */ DO ~SetGlobal("BD_Rousers","GLOBAL",1)
~ EXTERN ~BDTANORM~ 2
  IF ~~ THEN REPLY #58752 /* ~Могу, но не буду.~ */ EXTERN ~BDTANORM~ 2
  IF ~~ THEN REPLY #58753 /* ~Скажи, ты серьёзно ждёшь, что герой Врат Балдура будет у тебя на побегушках?~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from:
  SAY #58755 /* ~Может, вы будете больше ценить свободу, если проведёте несколько дней за решеткой. А теперь заткните свои рты, пока я их вам не заткнула!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.2 4.2
  SAY #58756 /* ~Ладно, я справлюсь с этим. Удачного дня.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("BD_Rousers","GLOBAL",1)
~ THEN BEGIN 7 // from:
  SAY #58774 /* ~Какие новости, <PRO_SIRMAAM>?~ */
  IF ~  Global("BD_Rousers_Reinforcements","GLOBAL",1)
~ THEN REPLY #58775 /* ~Офицер Дженкс отправит подкрепление, как только сможет.~ */ GOTO 9
  IF ~~ THEN REPLY #58776 /* ~Пока никаких.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.1
  SAY #58777 /* ~Сообщи мне, если это изменится.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.0
  SAY #58778 /* ~Слава Хелму. Я буду ждать здесь, пока они не прибудут.~ */
  IF ~  Global("BD_Rousers_Leniency","GLOBAL",1)
~ THEN REPLY #58779 /* ~Я подумал о том, что сказал Танорм. Он в чём-то прав. Мы должны проявить сострадание к беженцам. Я поговорил с Дженксом. Он продержит их одну ночь, чтобы они поостыли, не больше.~ */ EXTERN ~BDTANORM~ 4
  IF ~  Global("BD_Rousers_Punishment","GLOBAL",1)
~ THEN REPLY #58780 /* ~Я подумал о том, что вы говорили ранее, Вида. И я согласен - надо пресекать такое поведение, прежде чем оно распространится. Дженкс посадит их надолго, чтобы на их примере другим беженцам было не повадно устраивать беспорядки.~ */ GOTO 11
  IF ~~ THEN REPLY #58781 /* ~Удачи, офицер.~ */ GOTO 12
END

IF ~~ THEN BEGIN 10 // from:
  SAY #58783 /* ~Я надеюсь, ты знаешь, что делаешь. До свидания.~ */
  IF ~~ THEN DO ~AddJournalEntry(61679,QUEST_DONE)
AddexperienceParty(500)
SetGlobal("BD_Rousers","GLOBAL",2)
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 9.1
  SAY #58784 /* ~Я рада, что ты это понимаешь. Твоя поддержка действий Кулака, как и само твоё присутствие, нам очень помогает. Пожалуйста, прими этот маленький знак признательности.~ */
  IF ~~ THEN DO ~GiveItemCreate("POTN21",LastTalkedToBy,1,0,0)
~ EXTERN ~BDTANORM~ 5
END

IF ~~ THEN BEGIN 12 // from: 9.2
  SAY #58786 /* ~Спасибо ещё раз.~ */
  IF ~~ THEN DO ~AddJournalEntry(65504,QUEST_DONE)
AddexperienceParty(500)
SetGlobal("BD_Rousers","GLOBAL",2)
~ EXIT
END

IF ~  Global("BD_Rousers","GLOBAL",2)
~ THEN BEGIN 13 // from:
  SAY #58787 /* ~Добрый день, герой.~ */
  IF ~~ THEN EXIT
END
