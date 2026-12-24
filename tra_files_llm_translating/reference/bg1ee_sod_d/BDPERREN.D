// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPERREN.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPERREN~

IF ~  Global("BD_Refugees","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #58263 /* ~Я думал, что ничего в жизни не может быть хуже, когда потерял свой дом. Позвольте сказать вам, никогда нельзя такое думать. Боги воспринимают подобные мысли, как вызов.~ [BD58263] */
  IF ~~ THEN EXTERN ~BDGARACH~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #58271 /* ~Щедрость! Открытость! Ха! Если мы не потеряли всё до этого, то уж точно потеряли после того, как насладились твоим «гостеприимством».~ [BD58271] */
  IF ~~ THEN EXTERN ~BDGARACH~ 3
END

IF ~~ THEN BEGIN 2 // from:
  SAY #58276 /* ~Прибыль, как же. Он забирает всё, что у нас осталось. Одежду, украшения, безделушки, которые мы несли за сотни миль... не важно что. Выжимает нас до капли. А тех, у кого ничего нет, он не пускает.~ */
  IF ~~ THEN EXTERN ~BDGARACH~ 5
END

IF ~~ THEN BEGIN 3 // from:
  SAY #58294 /* ~Ты называешь эти помои едой? Три человека взяли и ушли прошлой ночью. Полагаю, решив что в Железном Троне еда будет вкуснее. И это после того, как они заплатили тебе кровное золото.~ [BD58294] */
  IF ~~ THEN EXTERN ~BDGARACH~ 9
END

IF ~  Global("BD_Refugees","GLOBAL",1)
~ THEN BEGIN 4 // from:
  SAY #58333 /* ~Мне надо найти способ начать жизнь заново, подальше от этой кишащей клещами ночлежки.~ [BD58333] */
  IF ~~ THEN EXTERN ~BDGARACH~ 11
END

IF ~~ THEN BEGIN 5 // from:
  SAY #58339 /* ~Теперь я понимаю, почему тебя называют спасите<PRO_SONDAUGHTER> Врат Балдура. Благословляю тебя, <CHARNAME>, благословляю тебя. Многие здесь не скоро это забудут. Вот, возьми этот драгоценный камень. Я спрятал его, чтобы Гарачен не добрался до него своими жирными лапами. Не спрашивай где.~ [BD58339] */
  IF ~  RandomNum(4,1)
~ THEN DO ~AddJournalEntry(61668,QUEST_DONE)
GiveItemCreate("misc36",LastTalkedToBy,0,0,0)
SetGlobal("BD_Refugees","GLOBAL",2)
~ EXIT
  IF ~  RandomNum(4,2)
~ THEN DO ~AddJournalEntry(61668,QUEST_DONE)
GiveItemCreate("misc37",LastTalkedToBy,0,0,0)
SetGlobal("BD_Refugees","GLOBAL",2)
~ EXIT
  IF ~  RandomNum(4,3)
~ THEN DO ~AddJournalEntry(61668,QUEST_DONE)
GiveItemCreate("misc38",LastTalkedToBy,0,0,0)
SetGlobal("BD_Refugees","GLOBAL",2)
~ EXIT
  IF ~  RandomNum(4,4)
~ THEN DO ~AddJournalEntry(61668,QUEST_DONE)
GiveItemCreate("misc39",LastTalkedToBy,0,0,0)
SetGlobal("BD_Refugees","GLOBAL",2)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #58343 /* ~Ха! Наслаждайся тюрьмой, Гарачен. Не волнуйся, мы присмотрим за твоим домом, пока тебя нет. Все, кто поместятся, будут спать здесь сегодня!~ */
  IF ~~ THEN EXTERN ~BDGARACH~ 15
END

IF ~  GlobalGT("BD_Refugees","GLOBAL",1)
~ THEN BEGIN 7 // from:
  SAY #58346 /* ~Большое спасибо за помощь, герой.~ */
  IF ~~ THEN EXIT
END
