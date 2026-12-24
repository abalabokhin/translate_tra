// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDHALBAZ.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDHALBAZ~

IF ~  Global("BD_CAPER_QUEST","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #54942 /* ~Извини, подожди минутку. Я очень занят.~ */
  IF ~~ THEN REPLY #54943 /* ~Да, я вижу. Почему здесь такая толпа?~ */ GOTO 1
  IF ~  Global("BD_CAPER_QUEST","GLOBAL",0)
~ THEN REPLY #54944 /* ~Я могу чем-то помочь?~ */ GOTO 3
  IF ~~ THEN REPLY #54945 /* ~Это лучше, чем ужасная боль, которую я тебе обещаю, если ты немедленно меня не обслужишь.~ */ GOTO 5
END

IF ~~ THEN BEGIN 1 // from: 0.0 8.1
  SAY #54946 /* ~Беженцы от так называемого «Освободительного похода» в Холмах Тролля заполонили город. Все накапливают запасы до того, пока повышенный спрос не привёл к скачку цен.~ */
  IF ~~ THEN REPLY #54947 /* ~У тех, кто бежал от Сияющей Леди, достаточно золота, чтобы делать здесь покупки?~ */ GOTO 2
  IF ~  Global("BD_CAPER_QUEST","GLOBAL",0)
~ THEN REPLY #54948 /* ~Могу я чем-нибудь помочь?~ */ GOTO 3
  IF ~~ THEN REPLY #54949 /* ~Им придется подождать. У меня срочная миссия для Великого Герцога Сильвершилда.~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #54950 /* ~Некоторым удалось спасти деньги и имущество, помимо своей жизни. У других есть родственники в городе, которые им помогают. Могу сказать, что у меня нет недостатка в клиентах, готовых платить за моё внимание, так что если вы меня извините...~ */
  IF ~~ THEN REPLY #54951 /* ~Совет Четверых призвал меня помочь покончить с Освободительным походом Каэлар. Могу я увидеть твои товары?~ */ GOTO 5
  IF ~  Global("BD_CAPER_QUEST","GLOBAL",0)
~ THEN REPLY #54952 /* ~Могу я чем-нибудь помочь?~ */ GOTO 3
  IF ~~ THEN REPLY #54953 /* ~Я извиню тебя, когда наше дело будет завершено. Показывай свои товары, пока я не показал тебе твоё собственное обезглавленное тело.~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 0.1 1.1 2.1
  SAY #54954 /* ~Единственное, чем вы можете помочь - это подождать... Вы тот мужчина, о котором все говорят? Герой Врат Балдура, да?~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #54955 /* ~Думаю, это делает вас довольно надежным. Не могли бы вы подняться наверх и принести мне коробку с пустыми бутылочками для зелий? Мне они нужны, чтобы исполнять заказы.~ */
  IF ~~ THEN REPLY #54956 /* ~Я принесу. Скоро вернусь.~ */ DO ~SetGlobal("BD_CAPER_QUEST","GLOBAL",1)
~ GOTO 6
  IF ~~ THEN REPLY #54957 /* ~Я похож на мальчика на побегушках? Принеси сам.~ */ GOTO 7
  IF ~~ THEN REPLY #54959 /* ~Боюсь, у меня нет на это времени. Я здесь от имени Великих Герцогов. Покажи мне свои товары.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 0.2 1.2 2.0 2.2 4.2 8.2
  SAY #54960 /* ~Ах. Тогда я, конечно, пропущу вас без очереди.~ */
  IF ~~ THEN DO ~StartStore("bdsorcsc",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.0
  SAY #54961 /* ~Большое спасибо. Вот ключ от шкафа. Вверх по боковой лестнице. Центральные - больше для вида, чем для чего-то ещё. Я не знаю, о чём думал строитель... но довольно болтовни. Бутылочки с зельем! Сходите и принесите их.~ */
  IF ~~ THEN DO ~AddJournalEntry(61694,QUEST)
GiveItemCreate("BDKEY06",Player1,0,0,0)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.1
  SAY #54962 /* ~Если ты не собираешься быть полезным, убирайся с дороги. Я занят.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("BD_CAPER_QUEST","GLOBAL",1)
~ THEN BEGIN 8 // from:
  SAY #54975 /* ~Сожалею, вам придется немного подождать. Я ужасно занят.~ */
  IF ~  PartyHasItem("BDBCASE")
~ THEN REPLY #54976 /* ~Я принёс бутылки для зелий, которые вы хотели.~ */ DO ~TakePartyItem("BDBCASE")
TakePartyItem("BDKEY06")
~ GOTO 9
  IF ~~ THEN REPLY #54977 /* ~Заметно. Почему здесь все эти люди?~ */ GOTO 1
  IF ~~ THEN REPLY #54978 /* ~Ты сожалеешь? А можешь скорбеть - и будешь, если сейчас же не уделишь мне внимание.~ */ GOTO 5
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #54983 /* ~Чудесно, спасибо. Вы мне очень помогли. Вот, это вам за беспокойство. А теперь, могу ли я вам чем-то помочь?~ */
  IF ~~ THEN REPLY #54984 /* ~Давайте посмотрим на ваши товары.~ */ DO ~AddJournalEntry(62618,QUEST_DONE)
SetGlobal("BD_CAPER_QUEST","GLOBAL",2)
AddexperienceParty(750)
GiveGoldForce(50)
~ GOTO 14
  IF ~~ THEN REPLY #54985 /* ~Должен сказать, что я предотвратил попытку ограбления наверху.~ */ DO ~SetGlobal("BD_CAPER_QUEST","GLOBAL",2)
GiveGoldForce(50)
~ GOTO 10
  IF ~~ THEN REPLY #54986 /* ~Сейчас ничего не нужно.~ */ DO ~AddJournalEntry(62618,QUEST_DONE)
SetGlobal("BD_CAPER_QUEST","GLOBAL",2)
AddexperienceParty(750)
GiveGoldForce(50)
~ GOTO 15
END

IF ~~ THEN BEGIN 10 // from: 9.1
  SAY #54987 /* ~Ограбление, вы говорите?~ */
  IF ~~ THEN REPLY #54988 /* ~Да. Темный эльф использовал магию, чтобы проникнуть на верхний этаж.~ */ GOTO 11
  IF ~~ THEN REPLY #54989 /* ~Только попытка. Это была разношёрстная банда во главе с тёмным эльфом по имени Сетил. Теперь они — мёртвая банда.~ */ GOTO 11
  IF ~  CheckStatGT(Player1,14,INT)
~ THEN REPLY #54990 /* ~Дроу, хобгоблин, флинд и питомец-паук, если я не ошибаюсь.~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0 10.1 10.2
  SAY #54991 /* ~А... Я знаю, о ком ты говоришь. Сетил и я когда-то вместе учились, а потом наши пути разошлись. У нас была... ссора, так сказать.~ */
  IF ~~ THEN GOTO 12
  IF ~  Class(Player1,MAGE_ALL)
~ THEN GOTO 13
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #54993 /* ~Спасибо за защиту моих товаров... я ценю это. Вот, возьми это в награду. Таких хороших помощников, как ты, трудно найти в наши дни.~ */
  IF ~~ THEN DO ~AddJournalEntry(61695,QUEST_DONE)
SetGlobal("BD_CAPER_QUEST","GLOBAL",2)
AddexperienceParty(750)
GiveGoldForce(50)
GiveItemCreate("BDAMUL24",LastTalkedToBy,1,0,0)
~ EXIT
  IF ~  Global("BD_CAPER_QUEST","GLOBAL",2)
~ THEN DO ~AddJournalEntry(61695,QUEST_DONE)
AddexperienceParty(750)
GiveItemCreate("BDAMUL24",LastTalkedToBy,1,0,0)
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 11.1
  SAY #54994 /* ~Как волшебник волшебника, я благодарю вас, что защитили мои товары. Вот, пожалуйста, примите это в награду.~ */
  IF ~~ THEN DO ~AddJournalEntry(61695,QUEST_DONE)
SetGlobal("BD_CAPER_QUEST","GLOBAL",2)
AddexperienceParty(750)
GiveGoldForce(50)
GiveItemCreate("BDAMUL24",LastTalkedToBy,1,0,0)
~ EXIT
  IF ~  Global("BD_CAPER_QUEST","GLOBAL",2)
~ THEN DO ~AddJournalEntry(61695,QUEST_DONE)
AddexperienceParty(750)
GiveItemCreate("BDAMUL24",LastTalkedToBy,1,0,0)
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 9.0
  SAY #54995 /* ~Очень хорошо.~ */
  IF ~~ THEN DO ~StartStore("bdsorcsc",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 9.2
  SAY #54996 /* ~Прошу прощения, но я боюсь, что терпение моих клиентов иссякнет. Прощайте.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("BD_CAPER_QUEST","GLOBAL",2)
~ THEN BEGIN 16 // from:
  SAY #54997 /* ~Вы вернулись, мой дорогой покупатель.~ */
  IF ~~ THEN REPLY #54998 /* ~Могу я взглянуть, что у вас есть на продажу?~ */ GOTO 17
  IF ~~ THEN REPLY #54999 /* ~Сейчас я просто осматриваюсь.~ */ GOTO 18
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #55000 /* ~Отличные товары по отличным ценам.~ */
  IF ~~ THEN DO ~StartStore("bdsorcsc",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 18 // from: 16.1
  SAY #55001 /* ~Дайте мне знать, если вам потребуется помощь.~ */
  IF ~~ THEN EXIT
END
