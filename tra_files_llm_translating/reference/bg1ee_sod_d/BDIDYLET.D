// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDIDYLET.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDIDYLET~

IF ~  NumTimesTalkedTo(0)
!CheckSpellState(Myself,SPECTACLES_QUEST)
~ THEN BEGIN 0 // from:
  SAY #45150 /* ~Ааах! Эссенция зла наполняет это место! Что за изверг поверг меня в эту адскую яму?~ */
  IF ~  Class(Player1,PALADIN)
!Kit(Player1,Blackguard)
~ THEN REPLY #45153 /* ~Справедливая дева, я святой воин. Клянусь своей душой, я не хотел причинить тебе вреда, призвав сюда. Твоя агония позорит меня.~ */ GOTO 5
  IF ~  Kit(Player1,Blackguard)
~ THEN REPLY #45151 /* ~Я не хотел. Видишь ли, у меня есть магические очки...~ */ GOTO 7
  IF ~  !Kit(Player1,Blackguard)
~ THEN REPLY #45151 /* ~Я не хотел. Видишь ли, у меня есть магические очки...~ */ GOTO 1
  IF ~  Kit(Player1,Blackguard)
~ THEN REPLY #45152 /* ~Я не знал, что ты ангел. Если ты хочешь уйти, ты свободна. Я, точно, не буду тебя останавливать.~ */ GOTO 7
  IF ~  !Kit(Player1,Blackguard)
~ THEN REPLY #45152 /* ~Я не знал, что ты ангел. Если ты хочешь уйти, ты свободна. Я, точно, не буду тебя останавливать.~ */ GOTO 1
  IF ~  Kit(Player1,Blackguard)
~ THEN REPLY #45154 /* ~Тот, кто удивлён, что ты так жалко трепещешь по этому поводу.~ */ GOTO 7
  IF ~  !Class(Player1,PALADIN)
!Kit(Player1,Blackguard)
~ THEN REPLY #45154 /* ~Тот, кто удивлён, что ты так жалко трепещешь по этому поводу.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.2 0.4
  SAY #45155 /* ~Глупец! Уже слишком поздно!~ */
  IF ~~ THEN DO ~SetInterrupt(FALSE)
SetGlobal("bd_devils_spawn","BD4400",1)
SetGlobal("bd_deva_angry","locals",1)
ChangeEnemyAlly(Myself,GOODBUTBLUE)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.6
  SAY #70424 /* ~Затем смех и лицо Келемвора с улыбкой на губах!~ */
  IF ~~ THEN DO ~SetGlobal("SDD118_idyletia_muerta","bd4400",1)
Enemy()
~ EXIT
END

IF ~  !CheckSpellState(Myself,SPECTACLES_QUEST)
Dead("bddevil1")
Dead("bddevil2")
Global("bd_deva_angry","locals",1)
~ THEN BEGIN 3 // from:
  SAY #45156 /* ~Ах! Теперь я запачкана этими извергами. Ты! Я должна бы убить тебя за такое преступление! Твоё невежество оскорбляет божественные силы, которым я служу.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #70425 /* ~Всё же оскорбление - не увечье, и я полагаю, что ты совершил этот поступок по незнанию. Я пощажу тебя, но предупреждаю: не применяй силу, когда не знаешь, что делаешь, смертный. Следующий, кто откликнется на твой призыв, может не оказаться столь снисходительным, как я.~ */
  IF ~~ THEN DO ~SetGlobal("bd_deva_leave","locals",1)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.0
  SAY #45157 /* ~Я верю тебе. Теперь помоги мне в борьбе с обитателями этого несчастного места!~ */
  IF ~~ THEN DO ~SetGlobal("bd_devils_spawn","BD4400",1)
AddJournalEntry(61615,QUEST)
ChangeEnemyAlly(Myself,GOODBUTBLUE)
~ EXIT
END

IF ~  !CheckSpellState(Myself,SPECTACLES_QUEST)
Dead("bddevil1")
Dead("bddevil2")
Global("bd_deva_angry","locals",0)
~ THEN BEGIN 6 // from:
  SAY #70398 /* ~Ваша почтенная и благородная душа смертна. Но вы столкнулись с силами, не подчиняющимися вам. Сделать это один раз - безграмотность, сделать второй - самонадеянность. Вы можете пасть жертвой своих искушений. Прощайте.~ */
  IF ~~ THEN DO ~SetGlobal("bd_deva_leave","locals",1)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.1 0.3 0.5
  SAY #45158 /* ~Я чувствую тёмную силу в твоей крови. Тень на твоей душе распространяется как чернильное пятно. Твоё место здесь, существо тьмы.~ */
  IF ~~ THEN REPLY #45159 /* ~Я такой, какой есть. Я не собираюсь оправдываться, тем более перед тобой.~ */ GOTO 8
  IF ~~ THEN REPLY #45160 /* ~Это немного жёстко, не находишь?~ */ GOTO 8
  IF ~~ THEN REPLY #45161 /* ~Мы оба должны быть здесь, сияющая. Я, как правитель, ты как мой вассал... или труп!~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0 7.1 7.2
  SAY #45162 /* ~Если мне суждено застрять в аду, то по крайне мере, я покончу с твоим злом!~ */
  IF ~~ THEN DO ~SetGlobal("SDD118_idyletia_muerta","bd4400",1)
Enemy()
~ EXIT
END
