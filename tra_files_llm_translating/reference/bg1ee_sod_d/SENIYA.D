// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SENIYA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SENIYA~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 5 3 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #952 /* ~Лазутчики и разрушители нашего леса! Я, Сенияд, пришел исполнить наказание, которое вы навлекли на себя. Так, а это еще кто? Я не хочу ссориться с тобой. И теперь я обращаюсь к тебе. Скорее всего, эти охотники одурачили тебя, заставив защищать их жалкие шкуры. И наверняка, они не рассказали тебе о друиде, которого хладнокровно убили. Я позволю тебе пересмотреть принятое ранее решение и предоставить этих охотников участи, которую они заслуживают.~ */
  IF ~~ THEN EXTERN ~ALDETH~ 5
END

IF ~~ THEN BEGIN 1 // from:
  SAY #953 /* ~Твой выбор сделан, тупица. Теперь ты будешь страдать вместе со своими друзьями-охотниками.~ */
  IF ~~ THEN DO ~EndCutSceneMode()
ActionOverride("Aldeth",MoveToPoint([2428.1899]))
ActionOverride("Aldeth",Face(SE))
Enemy()
Shout(1)
~ EXIT
  IF ~  IsValidForPartyDialogue("Jaheira")
~ THEN EXTERN ~JAHEIJ~ 16
END

IF WEIGHT #4 /* Triggers after states #: 6 5 3 even though they appear after this state */
~  Dead("Aldeth")
Dead("Hunter1")
Dead("Hunter2")
Global("SeniyadXP","GLOBAL",0)
~ THEN BEGIN 2 // from:
  SAY #954 /* ~Поздравляю с мудрым решением. Желаю тебе удачи во всём, не зависимо от стремлений. Если твое пребывание в этом лесу связано с теми, кто принадлежит к организации, известной как Железный Трон, тогда я предложил бы тебе отправиться сначала на запад, а потом на север. Будь осторожнее в своем путешествии, в этом лесу обитает множество мерзких созданий. Еще одну опасность представляет секта теневых друидов. Их орден — опасная группа, отделившаяся от истинного ордена друидов.~ */
  IF ~~ THEN DO ~AddexperienceParty(2000)
SetGlobal("SeniyadXP","GLOBAL",1)
EraseJournalEntry(26820)
AddJournalEntry(27430,QUEST_DONE)
Shout(3)
EscapeAreaObject("druid_escape")
~ EXIT
  IF ~  IsValidForPartyDialogue("Jaheira")
~ THEN GOTO 8
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #6387 /* ~Я возглавляю друидов Клоаквуда. Как хозяин этого леса, я многое знаю о том, что происходит в его пределах. Есть кое-что, что могло бы тебя заинтересовать. В северо-восточной части леса находится военный лагерь, а точнее форт, в котором разместилась резиденция организации, известной как Железный Трон. Хотя я не знаю, с какой целью они там обосновались, но этот форт был построен прямо над заброшенными железными шахтами, которые когда-то принадлежали дворфам.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #9089 /* ~Я не стану с тобой разговаривать после такого поступка!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  False()
~ THEN BEGIN 5 // from:
  SAY #698 /* ~Приветствую! Меня зовут Сенияд. Предупреждаю заранее: я охраняю эти земли. Если ты нарушишь их равновесие, возмездие будет суровым. Считай, что тебя предупредили.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~  Dead("Aldeth")
Dead("Hunter1")
Dead("Hunter2")
IsValidForPartyDialog("Faldorn")
Global("SeniyadXP","GLOBAL",0)
~ THEN BEGIN 6 // from:
  SAY #318 /* ~Поздравляю с мудрым решением. Желаю тебе удачи во всём, не зависимо от стремлений. Однако должен предупредить, эта женщина, что рядом с тобой, принадлежит к Теневым Друидам. Доверять ей — не разумно. Теневые Друиды верят в насильственное подавление всех форм цивилизации.~ */
  IF ~~ THEN EXTERN ~FALDOJ~ 6
END

IF ~~ THEN BEGIN 7 // from:
  SAY #32823 /* ~Джахейра! Добро пожаловать. Деревьям не хватало твоей нежной заботы. Поможешь ли ты нам против этих неотесанных нарушителей?~ */
  IF ~~ THEN EXTERN ~JAHEIJ~ 15
END

IF ~~ THEN BEGIN 8 // from: 2.1 11.0
  SAY #32830 /* ~Ты не собираешься остаться, Джахейра?~ */
  IF ~~ THEN EXTERN ~JAHEIJ~ 19
END

IF ~~ THEN BEGIN 9 // from:
  SAY #32832 /* ~Тогда счастливого пути, моя дорогая. Возможно, мы еще встретимся как-нибудь.~ */
  IF ~~ THEN EXTERN ~JAHEIJ~ 17
END

IF ~~ THEN BEGIN 10 // from:
  SAY #32834 /* ~Их следует истребить, прежде чем они причинят еще больший вред лесу... но я не хочу обременять свою единомышленницу...~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #32829 /* ~Быть по сему. Эти нарушители могут уйти, но я предупреждаю, эти земли находятся под моей охраной. Если кто-либо нарушит равновесие, возмездие будет суровым. Считай, что тебя предупредили.~ */
  IF ~~ THEN DO ~SetGlobal("KilledDruids","GLOBAL",4)
SetGlobal("DefusedDruids","GLOBAL",1)
~ GOTO 8
END
