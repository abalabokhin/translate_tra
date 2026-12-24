// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : CORDYR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~CORDYR~

IF ~  ReputationGT(Player1,14)
Global("HelpCordyr","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #15187 /* ~Рад познакомиться. Меня зовут Кордир.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("HelpCordyr","GLOBAL",0)
~ THEN BEGIN 1 // from:
  SAY #15188 /* ~Привет. Меня зовут Кордир. Я с юга, оттуда, где Облачные Вершины спускаются к морю. Несколько сирен пытались пробраться туда. Они потопили мою рыбацкую лодку и оставили меня без работы. *вздыхает* Не будь они так красивы, мне было бы проще убедить жителей в том, что от них сплошные неприятности...~ */
  IF ~~ THEN DO ~SetGlobal("HelpCordyr","GLOBAL",1)
~ UNSOLVED_JOURNAL #26919 /* ~Кордир и сирены
Во Вратах Балдура дружелюбный рыбак по имени Кордир сообщил мне, что несколько сирен появились в местах его рыбацкого промысла, там, где Облачные Вершины спускаются к морю.~ */ EXIT
END

IF ~  !Dead("Sil")
Global("HelpCordyr","GLOBAL",1)
~ THEN BEGIN 2 // from:
  SAY #15199 /* ~Тебе не хватило смелости, да?.. Ничего, я знаю, что ты оттуда. Я тоже не смог этого сделать.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("HelpCordyr","GLOBAL",1)
ReputationLT(Player1,8)
~ THEN BEGIN 3 // from:
  SAY #15200 /* ~У тебя получилось, да? Должен признать, ты отважнее, чем я предполагал. Вот, возьми этот свиток с заклинанием «Пламенная стрела». Наверное, надо было дать тебе его раньше, но я не думал, что ты выживешь. Ах, ладно. Ведь лучше уж поздно, чем никогда?~ */
  IF ~~ THEN DO ~EraseJournalEntry(26919)
GiveItem("SCRL1F",LastTalkedToBy)
AddexperienceParty(1000)
SetGlobal("HelpCordyr","GLOBAL",2)
~ SOLVED_JOURNAL #26920 /* ~Кордир и сирены
Обрадовавшись тому, что мне удалось разобраться с сиренами, которые посягали на его рыбацкие угодья, Кордир вручил мне в награду магический свиток.~ */ EXIT
END

IF ~  Global("HelpCordyr","GLOBAL",1)
~ THEN BEGIN 4 // from:
  SAY #15201 /* ~Спасибо тебе за помощь. Это грязное дело, но такова плата за цивилизацию, не так ли? Вот, возьми этот свиток с заклинанием «Ускорение» в качестве платы. Наверное, надо было дать тебе его раньше, но я не думал, что ты выживешь. Ведь лучше уж поздно, чем никогда?~ */
  IF ~~ THEN DO ~EraseJournalEntry(26919)
GiveItem("SCRL1H",LastTalkedToBy)
AddexperienceParty(1000)
SetGlobal("HelpCordyr","GLOBAL",2)
~ SOLVED_JOURNAL #26920 /* ~Кордир и сирены
Обрадовавшись тому, что мне удалось разобраться с сиренами, которые посягали на его рыбацкие угодья, Кордир вручил мне в награду магический свиток.~ */ EXIT
END

IF ~  False()
~ THEN BEGIN 5 // from:
  SAY #15202 /* ~Я не боец, <GIRLBOY>.~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 6 // from:
  SAY #15203 /* ~Если увидишь где-нибудь в продаже недорогую рыбацкую лодку, дай мне знать.~ */
  IF ~~ THEN EXIT
END
