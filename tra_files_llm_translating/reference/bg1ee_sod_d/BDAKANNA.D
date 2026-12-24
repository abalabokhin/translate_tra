// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDAKANNA.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDAKANNA~

IF ~  Global("bd_akanna_plot","bd7230",0)
!Dead("bddarskh")
~ THEN BEGIN 0 // from:
  SAY #64085 /* ~Я не могу остановить... голос... охххх!~ [BD64085] */
  IF ~~ THEN REPLY #64086 /* ~Ты слышишь голос в твоей голове?~ */ DO ~SetGlobal("bd_akanna_plot","bd7230",1)
~ GOTO 1
  IF ~~ THEN REPLY #64087 /* ~В этом месте все сумасшедшие?~ */ DO ~SetGlobal("bd_akanna_plot","bd7230",1)
~ GOTO 1
  IF ~~ THEN REPLY #64088 /* ~Тогда позволь мне избавить тебя от твоих страданий.~ */ DO ~SetGlobal("bd_akanna_plot","bd7230",1)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #64089 /* ~Он проник в мои мысли... а-а-а...! Он использовал меня, чтобы привести сюда своих монстров. Он убил моих людей. Я чувствую его... близко. В реликварии... я не могу... А-а-аххх!~ [BD64089] */
  IF ~~ THEN DO ~AddJournalEntry(64988,QUEST)
Enemy()
~ EXIT
END

IF ~  Global("bd_akanna_plot","bd7230",0)
Dead("bddarskh")
~ THEN BEGIN 2 // from:
  SAY #64566 /* ~Голос в моей голове... он исчез. Это сделал ты, незнакомец?~ [BD64566] */
  IF ~~ THEN REPLY #64567 /* ~Да. Я убил пожирателя разума, который захватил этот храм.~ */ DO ~SetGlobal("bd_akanna_plot","bd7230",1)
~ GOTO 3
  IF ~~ THEN REPLY #64568 /* ~Я герой. Это то, чем я занимаюсь. А герои заслуживают награды.~ */ DO ~SetGlobal("bd_akanna_plot","bd7230",1)
~ GOTO 3
  IF ~~ THEN REPLY #64569 /* ~Ты верховная жрица Цирика. Ты почитаешь убийцу моего отца. За это ты умрешь.~ */ DO ~SetGlobal("bd_akanna_plot","bd7230",1)
~ GOTO 4
  IF ~~ THEN REPLY #64570 /* ~Я убил существо, контролирующее тебя. Ты следующая.~ */ DO ~SetGlobal("bd_akanna_plot","bd7230",1)
~ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.1
  SAY #64571 /* ~Тогда я благодарю тебя. Я отдам тебе всё богатство, какое у меня есть, и этот предмет. Надеюсь, этого хватит, чтобы выразить мою благодарность.~ [BD64571] */
  IF ~~ THEN REPLY #64572 /* ~Я видел здесь слишком много ужасов, чтобы оставить тебя в живых.~ */ DO ~GiveGoldForce(200)
GiveItem("ring22",LastTalkedToBy(Myself))
~ GOTO 4
  IF ~  HasItem("bdmisc51",Myself)
Global("bd_bf_wardstone_plot","global",1)
~ THEN REPLY #64573 /* ~На самом деле я ищу Охранный Камень. Он у тебя?~ */ DO ~GiveGoldForce(200)
GiveItem("ring22",LastTalkedToBy(Myself))
~ GOTO 7
  IF ~~ THEN REPLY #64574 /* ~Если это всё, что у тебя есть, я думаю, этого хватит.~ */ DO ~GiveGoldForce(200)
GiveItem("ring22",LastTalkedToBy(Myself))
~ GOTO 5
  IF ~~ THEN REPLY #64575 /* ~Я принимаю награду. Теперь умри!~ */ DO ~GiveGoldForce(200)
GiveItem("ring22",LastTalkedToBy(Myself))
~ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 2.2 2.3 3.0 3.3 6.2
  SAY #64576 /* ~Я убью тебя во имя Безумного Бога!~ [BD64576] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.2 6.1
  SAY #64577 /* ~Прощай.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_akanna_plot","bd7230",1)
~ THEN BEGIN 6 // from:
  SAY #64578 /* ~Ты вернулся.~ [BD64578] */
  IF ~  HasItem("bdmisc51",Myself)
Global("bd_bf_wardstone_plot","global",1)
~ THEN REPLY #64579 /* ~Я ищу Охранный Камень. Он у тебя?~ */ GOTO 7
  IF ~~ THEN REPLY #64580 /* ~Я просто прохожу мимо.~ */ GOTO 5
  IF ~~ THEN REPLY #64581 /* ~Я решил, что не могу оставить тебя в живых.~ */ GOTO 4
END

IF ~~ THEN BEGIN 7 // from: 3.1 6.0
  SAY #64582 /* ~Да. Ты спас мой храм, я с радостью отдам его тебе. Но сейчас я прошу тебя покинуть это священное место. Мы должны начать восстановление.~ [BD64582] */
  IF ~~ THEN DO ~GiveItem("bdmisc51",LastTalkedToBy(Myself))
~ EXIT
END
