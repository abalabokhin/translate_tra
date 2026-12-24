// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDSENNA.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDSENNA~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #59917 /* ~Приветствую, <PRO_SIRMAAM>. Сенна, ростовщик, к вашим услугам. Чем я могу вам помочь сегодня?~ */
  IF ~  Global("BD_TO_THE_BANK","GLOBAL",1)
Global("BD_TEERA_DEPOSITED","GLOBAL",0)
OR(3)
Dead("bdzelma")
Global("BD_ZELMA_PICKPOCKETED","GLOBAL",0)
GlobalGT("bd_zelma_charmed","BD0020",0)
PartyGoldGT(49)
~ THEN REPLY #59918 /* ~Я принёс тебе деньги от торговки по имени Тира.~ */ GOTO 1
  IF ~  Global("BD_TO_THE_BANK","GLOBAL",1)
GlobalGT("BD_ZELMA_PICKPOCKETED","GLOBAL",0)
Global("bd_zelma_charmed","BD0020",0)
Global("BD_TEERA_DEPOSITED","GLOBAL",0)
~ THEN REPLY #59919 /* ~Я нёс тебе деньги от торговки Тиры, но кто-то украл их по дороге сюда.~ */ GOTO 2
  IF ~~ THEN REPLY #59920 /* ~Ничего не нужно.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #59921 /* ~Да, я знаю Тиру. Если ты просто дашь мне деньги, я внесу их на её счет.~ */
  IF ~~ THEN REPLY #59922 /* ~Вот, возьми.~ */ DO ~TakePartyGold(50)
SetGlobal("BD_TEERA_DEPOSITED","GLOBAL",1)
~ GOTO 3
  IF ~~ THEN REPLY #59923 /* ~Прежде мне надо закончить другие дела. Я скоро вернусь.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #59924 /* ~Это часто происходит в последнее время. Пламенный Кулак делает всё возможное, но они отвлечены делами с этими беженцами от Каэлар. Я была вынуждена нанять частную охрану, чтобы обеспечить свою безопасность.~ */
  IF ~  PartyGoldGT(49)
~ THEN REPLY #59925 /* ~Выручка Тиры была на моей ответственности. Вот 50 золотых из моего кармана, чтобы покрыть её депозит.~ */ DO ~TakePartyGold(50)
SetGlobal("BD_TEERA_DEPOSITED","GLOBAL",1)
~ GOTO 3
  IF ~  PartyGoldLT(50)
~ THEN REPLY #59926 /* ~Я должен был доставить тебе это золото, и я доставлю. Когда у меня будет достаточно денег, чтобы покрыть её депозит, я вернусь.~ */ GOTO 4
  IF ~~ THEN REPLY #59927 /* ~Если бы я мог позволить себе такую роскошь. Думаю, мне лучше вернуться к Тире и сообщить ей плохие вести.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 1.0 2.0
  SAY #59928 /* ~Спасибо. Ты можешь сказать ей, что я получила деньги, и её счет соответственно обновлён. Хорошего тебе дня.~ */
  IF ~~ THEN DO ~AddJournalEntry(61673,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.2 1.1 2.1 2.2
  SAY #59929 /* ~Ладно. Хорошего дня, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END
