// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDIMOEN.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDIMOEN~

IF ~  Global("bd_plot","global",2)
AreaCheck("bd0120")
~ THEN BEGIN 0 // from:
  SAY #63941 /* ~Ну вот, мы снова в жуткой гробнице. По мнению Пламенного Кулака, последние последователи Саревока находятся здесь. Всё, что тебе нужно - это найти их главаря и привлечь к ответственности.~ [BD63941] */
  IF ~  IsValidForPartyDialogue("Dynaheir")
~ THEN REPLY #63943 /* ~Что мы знаем о цели нашей охоты?~ */ DO ~SetGlobal("bd_dynaheir_response","LOCALS",1)
~ EXTERN ~BDDYNAHJ~ 3
  IF ~  !IsValidForPartyDialogue("Dynaheir")
~ THEN REPLY #63943 /* ~Что мы знаем о цели нашей охоты?~ */ GOTO 2
  IF ~~ THEN REPLY #63942 /* ~Мне было бы проще, если бы ты пошла со мной, Имоен.~ */ DO ~SetGlobal("BD_RESPONSE_SWITCH","LOCALS",1)
~ GOTO 1
  IF ~~ THEN REPLY #63944 /* ~Звучит довольно просто. Вперёд.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.2 2.0
  SAY #63945 /* ~Я бы очень хотела! Но помощи от меня мало. С тех пор, как я попросила герцогиню Джаннат научить меня пользоваться заклинаниями, она заставляет меня запираться в библиотеке и изучать скучные книги. Она и сюда-то позволила мне спуститься только после того, как я пообещала принести ей какие-нибудь тайные свитки или тома, которые смогу здесь найти.~ [BD63945] */
  IF ~  Global("bd_dynaheir_response","LOCALS",0)
IsValidForPartyDialogue("Dynaheir")
~ THEN REPLY #63946 /* ~Жаль, но, видимо, лучше сделать так, как сказала герцогиня Джаннат. Напомни мне, что мы знаем о тех, на кого охотимся.~ */ EXTERN ~BDDYNAHJ~ 3
  IF ~  OR(2)
Global("bd_dynaheir_response","LOCALS",1)
!IsValidForPartyDialogue("Dynaheir")
~ THEN REPLY #63946 /* ~Жаль, но, видимо, лучше сделать так, как сказала герцогиня Джаннат. Напомни мне, что мы знаем о тех, на кого охотимся.~ */ GOTO 2
  IF ~~ THEN REPLY #63947 /* ~Я готов начать.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.1
  SAY #63948 /* ~Они, в основном, наемники, возглавляемые волшебницей по имени Корлаз - это гробница её семьи. Она помогала Саревоку, и великие герцоги хотят схватить её живой или мёртвой. Нам лучше быть осторожнее.~ [BD63948] */
  IF ~  Global("BD_RESPONSE_SWITCH","LOCALS",0)
~ THEN REPLY #63949 /* ~Нам? Ты присоединишься ко мне?~ */ DO ~SetGlobal("BD_RESPONSE_SWITCH","LOCALS",1)
~ GOTO 1
  IF ~  Global("BD_RESPONSE_SWITCH","LOCALS",1)
~ THEN REPLY #63949 /* ~Нам? Ты присоединишься ко мне?~ */ GOTO 3
  IF ~~ THEN REPLY #63950 /* ~Тогда вперёд.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #64855 /* ~Хотела бы, да не могу. Сейчас моя голова так забита заклинаниями, что я еле сапоги таскаю. Я бы тебе только мешала.~ [BD64855] */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 0.3 1.2 2.2 3.0
  SAY #63951 /* ~Я последую за тобой с Пламенным Кулаком. Если тебе потребуется какая-то помощь, просто скажи, и я сделаю всё, что смогу.~ [BD63951] */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #63952 /* ~Также здесь есть целительница. Поговори с ней, если тебе потребуется перевязка. И ещё она специалистка по борьбе с нежитью.~ [BD63952] */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #70127 /* ~Да прольет Тимора на тебя свой свет, <CHARNAME>!~ [BD70127] */
  IF ~~ THEN DO ~ActionOverride("cutspy",DestroySelf())
SetGlobal("bd_plot","global",10)
SetGlobal("BDSH_Imoen_Floor","GLOBAL",1)
AddJournalEntry(56379,QUEST)
~ EXIT
END

IF ~  AreaCheck("bd0130")
Global("BD_Talk1","LOCALS",1)
~ THEN BEGIN 7 // from:
  SAY #64833 /* ~Мы достигли катакомб. Следи за каждым своим шагом - здесь наверняка будут ловушки. И я не удивлюсь, если будет больше нежити. Такие гробницы, как правило, полны ходячих костей.~ [BD64833] */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #64834 /* ~Если тебе нужны советы по борьбе с нежитью, тебе поможет целительница Пламенного Кулака. Она жрица Латандера и многое знает о неупокоенных душах.~ [BD64834] */
  IF ~~ THEN DO ~SetGlobal("BD_Talk1","LOCALS",2)
SetGlobal("BD_IMOEN_TRAPS","GLOBAL",1)
~ EXIT
END

IF ~  Global("bd_plot","global",10)
OR(2)
AreaCheck("bd0120")
AreaCheck("bd0130")
~ THEN BEGIN 9 // from:
  SAY #63958 /* ~Ну, как идут дела?~ [BD63958] */
  IF ~  Global("BD_SAREVOK_SWORD","GLOBAL",1)
~ THEN REPLY #65048 /* ~Часовой, который говорил со мной, упоминал «меч», который «уже исчез».~ */ DO ~SetGlobal("BD_SAREVOK_SWORD","GLOBAL",2)
~ GOTO 10
  IF ~  AreaCheck("BD0120")
Global("BDSH_Imoen_Room","BD0120",0)
~ THEN REPLY #63959 /* ~Что ты можешь рассказать об этом месте?~ */ GOTO 14
  IF ~  AreaCheck("BD0120")
Global("BDSH_Imoen_Room","BD0120",1)
~ THEN REPLY #63959 /* ~Что ты можешь рассказать об этом месте?~ */ GOTO 15
  IF ~  AreaCheck("BD0120")
Global("BDSH_Imoen_Room","BD0120",2)
~ THEN REPLY #63959 /* ~Что ты можешь рассказать об этом месте?~ */ GOTO 16
  IF ~  AreaCheck("BD0130")
Global("BDSH_Imoen_Room","BD0130",1)
~ THEN REPLY #63959 /* ~Что ты можешь рассказать об этом месте?~ */ GOTO 17
  IF ~  AreaCheck("BD0130")
Global("BDSH_Imoen_Room","BD0130",2)
~ THEN REPLY #63959 /* ~Что ты можешь рассказать об этом месте?~ */ GOTO 18
  IF ~  AreaCheck("BD0130")
Global("BDSH_Imoen_Room","BD0130",3)
~ THEN REPLY #63959 /* ~Что ты можешь рассказать об этом месте?~ */ GOTO 20
  IF ~  AreaCheck("BD0130")
Global("BDSH_Imoen_Room","BD0130",4)
~ THEN REPLY #63959 /* ~Что ты можешь рассказать об этом месте?~ */ GOTO 19
  IF ~  AreaCheck("BD0130")
Global("BDSH_Imoen_Room","BD0130",5)
~ THEN REPLY #63959 /* ~Что ты можешь рассказать об этом месте?~ */ GOTO 21
  IF ~~ THEN REPLY #63960 /* ~Я больше о тебе беспокоюсь. Чем ты занималась последние недели?~ */ GOTO 22
  IF ~~ THEN REPLY #63961 /* ~Мне нужно лечение.~ */ GOTO 13
  IF ~~ THEN REPLY #63962 /* ~Нормально. Продолжаем.~ */ GOTO 28
END

IF ~~ THEN BEGIN 10 // from: 9.0 12.0
  SAY #65063 /* ~Я видела записку на столе герцогини Джаннаты - она упала на пол, и я просто подняла её, честно! Там было сказано, что кто-то ворвался во дворец и украл меч Саревока. Может это он?~ [BD65063] */
  IF ~  IsValidForPartyDialogue("Dynaheir")
~ THEN REPLY #65064 /* ~Возможно. Но зачем бы ей этим интересоваться?~ */ EXTERN ~BDDYNAHJ~ 4
  IF ~  !IsValidForPartyDialogue("Dynaheir")
~ THEN REPLY #65064 /* ~Возможно. Но зачем бы ей этим интересоваться?~ */ GOTO 11
  IF ~  IsValidForPartyDialogue("Dynaheir")
~ THEN REPLY #65065 /* ~Это объясняет, почему часовой думал, что я приду за мечом. Он был в руках моего сводного брата, когда я в последний раз его видел.~ */ EXTERN ~BDDYNAHJ~ 4
  IF ~  !IsValidForPartyDialogue("Dynaheir")
~ THEN REPLY #65065 /* ~Это объясняет, почему часовой думал, что я приду за мечом. Он был в руках моего сводного брата, когда я в последний раз его видел.~ */ GOTO 11
  IF ~  IsValidForPartyDialogue("Dynaheir")
~ THEN REPLY #65066 /* ~Хотя он сказал, что он «исчез».~ */ EXTERN ~BDDYNAHJ~ 4
  IF ~  !IsValidForPartyDialogue("Dynaheir")
~ THEN REPLY #65066 /* ~Хотя он сказал, что он «исчез».~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.1 10.3 10.5
  SAY #65068 /* ~Я не знаю, зачем Корлаз взяла меч, но если он «исчез», она, наверное, отдала его кому-то другому. Может быть мы сможем найти журнал или какую-то записку об этом в её камерах.~ [BD65068] */
  IF ~~ THEN REPLY #65069 /* ~Стоит посмотреть внутри.~ */ GOTO 28
  IF ~~ THEN REPLY #65070 /* ~Мы не найдем ответов, уставившись на этот пыльный пол. Давай двигаться дальше.~ */ GOTO 28
  IF ~~ THEN REPLY #65071 /* ~Всё, что меня волнует - это завершить миссию и выбраться отсюда.~ */ GOTO 28
END

IF ~~ THEN BEGIN 12 // from: 13.0 14.0 15.0 16.0 17.0 18.0 19.0 20.0 21.0
  SAY #65072 /* ~Конечно, что у тебя на уме?~ [BD65072] */
  IF ~  Global("BD_SAREVOK_SWORD","GLOBAL",1)
~ THEN REPLY #65049 /* ~Я думаю, о чём говорил тот часовой. О «мече», который «пропал».~ */ DO ~SetGlobal("BD_SAREVOK_SWORD","GLOBAL",2)
~ GOTO 10
  IF ~  AreaCheck("BD0120")
Global("BDSH_Imoen_Room","BD0120",0)
~ THEN REPLY #65050 /* ~Что ты можешь рассказать мне об этом месте?~ */ GOTO 14
  IF ~  AreaCheck("BD0120")
Global("BDSH_Imoen_Room","BD0120",1)
~ THEN REPLY #65050 /* ~Что ты можешь рассказать мне об этом месте?~ */ GOTO 15
  IF ~  AreaCheck("BD0120")
Global("BDSH_Imoen_Room","BD0120",2)
~ THEN REPLY #65050 /* ~Что ты можешь рассказать мне об этом месте?~ */ GOTO 16
  IF ~  AreaCheck("BD0130")
Global("BDSH_Imoen_Room","BD0130",1)
~ THEN REPLY #65050 /* ~Что ты можешь рассказать мне об этом месте?~ */ GOTO 17
  IF ~  AreaCheck("BD0130")
Global("BDSH_Imoen_Room","BD0130",2)
~ THEN REPLY #65050 /* ~Что ты можешь рассказать мне об этом месте?~ */ GOTO 18
  IF ~  AreaCheck("BD0130")
Global("BDSH_Imoen_Room","BD0130",3)
~ THEN REPLY #65050 /* ~Что ты можешь рассказать мне об этом месте?~ */ GOTO 20
  IF ~  AreaCheck("BD0130")
Global("BDSH_Imoen_Room","BD0130",4)
~ THEN REPLY #65050 /* ~Что ты можешь рассказать мне об этом месте?~ */ GOTO 19
  IF ~  AreaCheck("BD0130")
Global("BDSH_Imoen_Room","BD0130",5)
~ THEN REPLY #65050 /* ~Что ты можешь рассказать мне об этом месте?~ */ GOTO 21
  IF ~~ THEN REPLY #65051 /* ~Как ты поживала в эти последние несколько недель?~ */ GOTO 22
  IF ~~ THEN REPLY #65052 /* ~Мне нужно лечение.~ */ GOTO 13
  IF ~~ THEN REPLY #65053 /* ~Сейчас ничего. Продолжим.~ */ GOTO 28
END

IF ~~ THEN BEGIN 13 // from: 9.10 12.10
  SAY #63963 /* ~Я не удивлена. Поговори с целительницей Пламенного Кулака, она поможет.~ [BD63963] */
  IF ~~ THEN REPLY #65054 /* ~У меня к тебе другой вопрос.~ */ GOTO 12
  IF ~~ THEN REPLY #65055 /* ~Продолжим.~ */ GOTO 28
END

IF ~~ THEN BEGIN 14 // from: 9.1 12.1
  SAY #63964 /* ~Герцоги сказали, что это место - семейный склеп Корлаз. Здесь похоронены все её предки - волшебники, поэтому опасайся ловушек и другими гадких штук.~ [BD63964] */
  IF ~~ THEN REPLY #65054 /* ~У меня к тебе другой вопрос.~ */ GOTO 12
  IF ~~ THEN REPLY #65055 /* ~Продолжим.~ */ GOTO 28
END

IF ~~ THEN BEGIN 15 // from: 9.2 12.2
  SAY #63965 /* ~Похоже, здесь играли в карты, но они в спешке сбежали. Видимо, из-за нашего появления. Радует, что у нас есть репутация!~ [BD63965] */
  IF ~~ THEN REPLY #65054 /* ~У меня к тебе другой вопрос.~ */ GOTO 12
  IF ~~ THEN REPLY #65055 /* ~Продолжим.~ */ GOTO 28
END

IF ~~ THEN BEGIN 16 // from: 9.3 12.3
  SAY #63966 /* ~Это, должно быть, гробница одного из предков Корслаз. Жуть. Нам надо найти проход на нижний уровень. Корлаз, наверное, там.~ [BD63966] */
  IF ~~ THEN REPLY #65054 /* ~У меня к тебе другой вопрос.~ */ GOTO 12
  IF ~~ THEN REPLY #65055 /* ~Продолжим.~ */ GOTO 28
END

IF ~~ THEN BEGIN 17 // from: 9.4 12.4
  SAY #63967 /* ~Эти гробницы старее Винтропа! Опасайся их беспокоить. Призраки древних волшебников печально известны тем, что везде расставляют ловушки.~ [BD63967] */
  IF ~~ THEN REPLY #65054 /* ~У меня к тебе другой вопрос.~ */ GOTO 12
  IF ~~ THEN REPLY #65055 /* ~Продолжим.~ */ GOTO 28
END

IF ~~ THEN BEGIN 18 // from: 9.5 12.5
  SAY #63968 /* ~На полу... это символ Баала! Похоже, что кое-кто из предков Корлаз ему поклонялся. Век бы не видеть ЭТОГО символа.~ [BD63968] */
  IF ~~ THEN REPLY #65054 /* ~У меня к тебе другой вопрос.~ */ GOTO 12
  IF ~~ THEN REPLY #65055 /* ~Продолжим.~ */ GOTO 28
END

IF ~~ THEN BEGIN 19 // from: 9.7 12.7
  SAY #63969 /* ~Этот символ на земле, я его узнаю. Это знак Бэйна, бога тиранов. Он был убит во время Смуты, как и твой... как и Баал.~ [BD63969] */
  IF ~~ THEN REPLY #65054 /* ~У меня к тебе другой вопрос.~ */ GOTO 12
  IF ~~ THEN REPLY #65055 /* ~Продолжим.~ */ GOTO 28
END

IF ~~ THEN BEGIN 20 // from: 9.6 12.6
  SAY #63970 /* ~Странные жаровни. Явно волшебные. Интересно, почему они разного цвета? Хм... Не плохо бы выяснить, для чего они, раз уж мы здесь.~ [BD63970] */
  IF ~~ THEN REPLY #65054 /* ~У меня к тебе другой вопрос.~ */ GOTO 12
  IF ~~ THEN REPLY #65055 /* ~Продолжим.~ */ GOTO 28
END

IF ~~ THEN BEGIN 21 // from: 9.8 12.8
  SAY #63971 /* ~Я узнаю это. На земле символ мёртвого бога Миркула. Он был богом мертвых - вот зачем предки Корлаз поместили здесь его знак. Похоже, что они поклонялись Мёртвой Троице, а не отдельным божествам.~ [BD63971] */
  IF ~~ THEN REPLY #65054 /* ~У меня к тебе другой вопрос.~ */ GOTO 12
  IF ~~ THEN REPLY #65055 /* ~Продолжим.~ */ GOTO 28
END

IF ~~ THEN BEGIN 22 // from: 9.9 12.9
  SAY #63972 /* ~Не привычно чувствовать в себе эти новые тайные силы. Раньше в Кендлкипе я и не мечтала, что однажды стану магом, как Горайон. Жизнь преподносит сюрпризы. Тебе, наверное, ещё больше, чем мне.~ [BD63972] */
  IF ~~ THEN REPLY #64789 /* ~Почему ты решила изучать магию?~ */ GOTO 23
  IF ~~ THEN REPLY #64790 /* ~Надеюсь, ты станешь лучшим магом, чем была вором.~ */ GOTO 25
  IF ~~ THEN REPLY #64791 /* ~Давай продолжим.~ */ GOTO 28
END

IF ~~ THEN BEGIN 23 // from: 22.0 25.0
  SAY #64792 /* ~По-моему это практично. В таких странных местах, где мы побывали, я думаю, было бы полезно знать пару заклинаний и уметь опознавать, для чего те магические вещи, что мы находим.~ [BD64792] */
  IF ~~ THEN GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #64793 /* ~К тому же... ну, может у меня привычка. Магия. Мне нравится изучать заклинания и вспоминать, как Горайон делал то же самое в наши прежние дни в Кендлкипе. Я всё ещё чувствую связь с ним, понимаешь?
~ [BD64793] */
  IF ~  Class(Player1,MAGE_ALL)
~ THEN REPLY #64794 /* ~Отлично, на моей стороне будет ещё один маг. Теперь нас ничто не остановит.~ */ GOTO 26
  IF ~~ THEN REPLY #64795 /* ~Я знаю. Мне тоже его не хватает. Приятно знать, что он всё ещё оказывает на нас влияние.~ */ GOTO 26
  IF ~~ THEN REPLY #64796 /* ~Тебя всегда слишком заботило, что подумает Горайон. Оставь прошлое в прошлом.~ */ GOTO 27
  IF ~~ THEN REPLY #64797 /* ~Ладно, продолжим наш путь.~ */ GOTO 28
END

IF ~~ THEN BEGIN 25 // from: 22.1
  SAY #64798 /* ~Эй! Пыльные старые гробницы сделали тебя грубым. Лучше продолжим дело.~ [BD64798] */
  IF ~~ THEN REPLY #64799 /* ~Подожди. Я правда хочу знать, что привело тебя к изучению магии.~ */ GOTO 23
  IF ~~ THEN REPLY #64800 /* ~Согласен.~ */ GOTO 28
END

IF ~~ THEN BEGIN 26 // from: 24.0 24.1
  SAY #64801 /* ~У нас есть цель. Мы поговорим об этом позже. А сейчас пора действовать.~ [BD64801] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 27 // from: 24.2
  SAY #64802 /* ~Иногда ты настоящая вредина. Поговорим об этом позже. Пора продолжить движение.~ [BD64802] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 28 // from: 9.11 11.0 11.1 11.2 12.11 13.1 14.1 15.1 16.1 17.1 18.1 19.1 20.1 21.1 22.2 24.3 25.1
  SAY #63973 /* ~Мы будем следовать за тобой. Мы тебя прикроем.~ [BD63973] */
  IF ~~ THEN EXIT
END

IF ~  OR(2)
Dead("bdkorlas")
Global("BD_KORLASZ_SURRENDER","GLOBAL",1)
AreaCheck("bd0130")
~ THEN BEGIN 29 // from:
  SAY #64517 /* ~Ты сделал это! Я знала. Я хотела бы помочь тебе, но моя магия всё ещё требует некоторой доработки. Большой доработки.~ [BD64517] */
  IF ~  PartyHasItem("BDSHBHR")
~ THEN REPLY #64519 /* ~Ты говорила, что герцогиня Джаннат хотела, чтобы ты поискала тут какие-то бумаги или книги, верно? Я кое-что нашёл в комнате Корлаз.~ */ GOTO 31
  IF ~~ THEN REPLY #64518 /* ~Главное, мы победили... И мы с тобой в безопасности.~ */ GOTO 30
  IF ~~ THEN REPLY #64520 /* ~Твоя помощь была не нужна.~ */ GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 29.1 29.2
  SAY #64521 /* ~Думаю, что так. Ты готов уйти сейчас? Это место бросает меня в дрожь.~ [BD64521] */
  IF ~~ THEN REPLY #64522 /* ~Да.~ */ GOTO 32
  IF ~  PartyHasItem("BDSHBHR")
~ THEN REPLY #64523 /* ~Герцогиня Джаннат хотела, чтобы ты поискала тут какие-то бумаги или книги, верно? Я кое-что нашёл в комнате Корлаз.~ */ GOTO 31
  IF ~~ THEN REPLY #64524 /* ~Ещё нет. Я хочу осмотреть тут.~ */ GOTO 32
END

IF ~~ THEN BEGIN 31 // from: 29.0 30.1
  SAY #64525 /* ~Это то, что нужно. Спасибо. Я скажу герцогине Джаннат, что нашёл их ты, когда мы вернёмся во дворец.~ [BD64525] */
  IF ~~ THEN DO ~TakePartyItem("BDSHBHR")
~ GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 30.0 30.2 31.0
  SAY #64526 /* ~Я с Пламенным Кулаком поднимусь наверх, используя найденную верёвку. К югу отсюда - выход. Встретимся там, когда ты выйдешь.~ [BD64526] */
  IF ~~ THEN DO ~AddXPObject(Player1,5000)
AddXPObject(Player2,5000)
AddXPObject(Player3,5000)
AddXPObject(Player4,5000)
AddXPObject(Player5,5000)
AddXPObject(Player6,5000)
SetGlobal("BDSH_Imoen_Floor","GLOBAL",3)
SetGlobal("BDSH_Rope","GLOBAL",1)
ActionOverride("BDFF1000",EscapeAreaObject("Tranbd0120rope"))
ActionOverride("BDFF1001",EscapeAreaObject("Tranbd0120rope"))
ActionOverride("BDFF1002",EscapeAreaObject("Tranbd0120rope"))
EscapeAreaObject("Tranbd0120rope")
~ EXIT
END

IF ~  Global("bd_Imoen_farewell","bd0120",0)
OR(2)
Dead("bdkorlas")
Global("BD_KORLASZ_SURRENDER","GLOBAL",1)
AreaCheck("bd0120")
~ THEN BEGIN 33 // from:
  SAY #64144 /* ~Думаю, это всё. Мы сделали то, зачем пришли. Пора вернуться во дворец и отдохнуть, не так ли?~ [BD64144] */
  IF ~~ THEN REPLY #64145 /* ~Не совсем. Осталось ещё кое-что сделать в этом склепе.~ */ GOTO 34
  IF ~  PartyHasItem("BDSHBHR")
~ THEN REPLY #70436 /* ~Герцогиня Джаннат послала тебя сюда отыскать волшебные свитки или книги, не так ли? Я кое-что нашёл в комнате Корлаз.~ */ GOTO 36
  IF ~~ THEN REPLY #64146 /* ~Да. Давай вернёмся в Дворец Герцогов.~ */ GOTO 35
END

IF ~~ THEN BEGIN 34 // from: 33.0 37.0
  SAY #64147 /* ~Скажи мне, когда будешь готов вернуться.~ [BD64147] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 35 // from: 33.2 37.1
  SAY #64148 /* ~Хвала богам, дело сделано!~ [BD64148] */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",40)
SetGlobal("bd_Imoen_farewell","bd0120",1)
~ GOTO 46
END

IF ~~ THEN BEGIN 36 // from: 33.1
  SAY #64525 /* ~Это то, что нужно. Спасибо. Я скажу герцогине Джаннат, что нашёл их ты, когда мы вернёмся во дворец.~ [BD64525] */
  IF ~~ THEN DO ~TakePartyItem("BDSHBHR")
~ GOTO 37
END

IF ~~ THEN BEGIN 37 // from: 36.0
  SAY #70437 /* ~Итак, теперь мы можем идти?~ */
  IF ~~ THEN REPLY #64145 /* ~Не совсем. Осталось ещё кое-что сделать в этом склепе.~ */ GOTO 34
  IF ~~ THEN REPLY #64146 /* ~Да. Давай вернёмся в Дворец Герцогов.~ */ GOTO 35
END

IF ~  False()
Global("bd_door05_hint","bd0120",2)
GlobalLT("bd_plot","global",20)
AreaCheck("bd0120")
~ THEN BEGIN 38 // from:
  SAY #59687 /* ~Другие обеспокоены. Нам надо быстрее разобраться с Корлаз. Эта дверь заперта?~ */
  IF ~~ THEN DO ~SetGlobal("bd_door05_hint","bd0120",3)
~ GOTO 39
END

IF ~~ THEN BEGIN 39 // from: 38.0
  SAY #59688 /* ~Могу поспорить, у одного из друзей Корлаз был ключ от неё. Посмотри вокруг.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
Global("bd_plot","global",5)
~ THEN BEGIN 40 // from:
  SAY #45923 /* ~<CHARNAME>? Ты в порядке? ~ */
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN REPLY #45927 /* ~Я нормально, Имоен. Ты не должна так сильно беспокоиться обо мне.~ */ DO ~SetGlobal("bd_plot","global",10)
~ EXTERN ~BDMINSCJ~ 5
  IF ~  !IsValidForPartyDialogue("MINSC")
~ THEN REPLY #45927 /* ~Я нормально, Имоен. Ты не должна так сильно беспокоиться обо мне.~ */ DO ~SetGlobal("bd_plot","global",10)
~ EXTERN ~BDFF1000~ 14
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN REPLY #60682 /* ~Я буду чувствовать себя намного лучше, когда мы покончим с делом, которое провернём этой ночью.~ */ DO ~SetGlobal("bd_plot","global",10)
~ EXTERN ~BDMINSCJ~ 5
  IF ~  !IsValidForPartyDialogue("MINSC")
~ THEN REPLY #60682 /* ~Я буду чувствовать себя намного лучше, когда мы покончим с делом, которое провернём этой ночью.~ */ DO ~SetGlobal("bd_plot","global",10)
~ EXTERN ~BDFF1000~ 14
  IF ~  IsValidForPartyDialogue("FALDORN")
~ THEN REPLY #45925 /* ~Я лучше, чем в порядке. Я, будь прокляты боги, Герой Врат Балдура. ~ */ DO ~SetGlobal("bd_plot","global",10)
~ EXTERN ~BDFALDOJ~ 0
  IF ~  !IsValidForPartyDialogue("FALDORN")
~ THEN REPLY #45925 /* ~Я лучше, чем в порядке. Я, будь прокляты боги, Герой Врат Балдура. ~ */ DO ~SetGlobal("bd_plot","global",10)
~ GOTO 41
  IF ~  IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #45929 /* ~Я в порядке. Не спрашивай меня об этом снова.~ */ DO ~SetGlobal("bd_plot","global",10)
~ EXTERN ~BDVICONJ~ 0
  IF ~  !IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #45929 /* ~Я в порядке. Не спрашивай меня об этом снова.~ */ DO ~SetGlobal("bd_plot","global",10)
~ GOTO 42
END

IF ~~ THEN BEGIN 41 // from: 40.5
  SAY #57706 /* ~Тебе никогда не надоедало, что люди тебя так зовут?~ */
  IF ~~ THEN EXTERN ~BDFF1000~ 15
END

IF ~~ THEN BEGIN 42 // from: 40.7
  SAY #52921 /* ~Хорошо, хорошо, намёк поняла!~ */
  IF ~~ THEN EXTERN ~BDFF1000~ 14
END

IF ~~ THEN BEGIN 43 // from:
  SAY #57709 /* ~Я останусь здесь с Пламенным Кулаком и позабочусь, чтобы никто не сбежал, пока ты разбираешься с волшебницей.~ */
  IF ~~ THEN EXIT
  IF ~  IsValidForPartyDialogue("Montaron")
~ THEN EXTERN ~BDMONTAJ~ 0
  IF ~  InMyArea("bdtutor")
Global("SOD_fromimport","global",0)
~ THEN EXTERN ~BDTUTOR~ 0
END

IF ~  GlobalGT("bd_plot","global",9)
GlobalLT("bd_plot","global",29)
!Dead("bdkorlas")
AreaCheck("bd0120")
~ THEN BEGIN 44 // from:
  SAY #45978 /* ~Иди и позаботься об этой Корлаз. Я буду здесь с Пламенным Кулаком, когда ты вернешься., Будь осторожна, <CHARNAME>.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
Dead("bdkorlas")
GlobalLT("bd_plot","global",35)
Global("bd_fists_saw_dopple","bd0120",1)
AreaCheck("bd0120")
~ THEN BEGIN 45 // from:
  SAY #59605 /* ~Это был ещё один доппельгангер?~ */
  IF ~~ THEN REPLY #59606 /* ~Да, мерзкое существо использовало твой внешний вид, чтобы заставить меня ослабить защиту. Хороший трюк, хотя... не очень хороший.~ */ DO ~SetGlobal("bd_plot","global",35)
~ EXTERN ~BDFF1000~ 19
  IF ~~ THEN REPLY #59607 /* ~Теперь он - ещё один мертвый доппельгангер.~ */ DO ~SetGlobal("bd_plot","global",35)
~ EXTERN ~BDFF1000~ 19
  IF ~~ THEN REPLY #59608 /* ~Кто это был - не важно. Он больше не представляет угрозы.~ */ DO ~SetGlobal("bd_plot","global",35)
~ EXTERN ~BDFF1000~ 19
END

IF ~  Global("bd_Imoen_farewell","bd0120",1)
AreaCheck("bd0120")
~ THEN BEGIN 46 // from: 35.0
  SAY #46240 /* ~Это всё, <CHARNAME>. Наконец-то все закончилось. Все союзники Саревока мертвы, или их ждёт петля. Чем ты теперь займёшься?~ [BD46240] */
  IF ~~ THEN REPLY #46241 /* ~Всем, что потребуется городу и Побережью Меча.~ */ GOTO 48
  IF ~  OR(2)
Class(Player1,PALADIN_ALL)
Class(Player1,CLERIC_ALL)
~ THEN REPLY #60710 /* ~Это решать богам.~ */ GOTO 51
  IF ~~ THEN REPLY #46242 /* ~Сначала я посплю неделю. Потом ещё неделю. Потом месяц. После этого я, вероятно, вздремну.~ */ GOTO 48
  IF ~  Race(Player1,GNOME)
~ THEN REPLY #46243 /* ~Я пойду в Вотердип!~ */ GOTO 47
  IF ~~ THEN REPLY #46244 /* ~Тем же, чем и всегда: искать новые способы увеличить свою силу.~ */ GOTO 51
END

IF ~~ THEN BEGIN 47 // from: 46.3
  SAY #46245 /* ~Серьёзно?~ [BD46245] */
  IF ~~ THEN REPLY #46246 /* ~Ну, не совсем. Я не знаю, что я буду делать. А ты?~ */ GOTO 49
  IF ~~ THEN REPLY #46247 /* ~Почему нет?~ */ GOTO 50
END

IF ~~ THEN BEGIN 48 // from: 46.0 46.2 49.0 51.0
  SAY #46248 /* ~Я рада, что с тобой всё в порядке, <CHARNAME>. Я беспокоилась за тебя.~ [BD46248] */
  IF ~~ THEN REPLY #46249 /* ~Я тоже беспокоился за тебя. Если бы я потерял тебя... Я не знаю, чтобы я делал.~ */ GOTO 54
  IF ~~ THEN REPLY #46250 /* ~Я тоже рад, что со мной всё в порядке.~ */ GOTO 52
  IF ~~ THEN REPLY #46251 /* ~Ты теряешь время и силы ненужной заботой.~ */ GOTO 53
END

IF ~~ THEN BEGIN 49 // from: 47.0 50.0
  SAY #46252 /* ~Я продолжу игучать магию с герцогиней Джаннат. Я начала... ну, не очень хорошо. Но лучше, чем у меня было раньше.~ [BD46252] */
  IF ~~ THEN GOTO 48
END

IF ~~ THEN BEGIN 50 // from: 47.1
  SAY #46253 /* ~Почему бы и нет? Хотя это значит, что мы должны расстаться.~ [BD46253] */
  IF ~~ THEN GOTO 49
END

IF ~~ THEN BEGIN 51 // from: 46.1 46.4
  SAY #46254 /* ~Ты уверена, что это лучик солнца, не так ли?~ [BD46254] */
  IF ~~ THEN GOTO 48
END

IF ~~ THEN BEGIN 52 // from: 48.1
  SAY #46255 /* ~Ты не можешь принять всё всерьез?~ [BD46255] */
  IF ~~ THEN REPLY #46256 /* ~Возможно, хотя надеюсь, что никогда не придется.~ */ GOTO 53
  IF ~~ THEN REPLY #46257 /* ~Почему я должен хотеть этого для Торила?~ */ GOTO 53
  IF ~~ THEN REPLY #46258 /* ~Это мир абсурда. В нём нет ничего, что можно было принимать всерьёз, а если бы и было, это не то, с чем я хотел бы столкнуться.~ */ GOTO 53
END

IF ~~ THEN BEGIN 53 // from: 48.2 52.0 52.1 52.2
  SAY #46259 /* ~Я не знаю, зачем я иногда говорю с тобой. Я действительно не знаю.~ [BD46259] */
  IF ~~ THEN DO ~SetGlobal("bd_Imoen_farewell","bd0120",2)
AddJournalEntry(69028,QUEST_DONE)
SetCutSceneLite(TRUE)
StartCutSceneEx("bdcut00z",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 54 // from: 48.0
  SAY #46260 /* ~Давай никогда не узнаем, хорошо?~ [BD46260] */
  IF ~~ THEN DO ~SetGlobal("bd_Imoen_farewell","bd0120",2)
AddJournalEntry(69028,QUEST_DONE)
SetCutSceneLite(TRUE)
StartCutSceneEx("bdcut00z",FALSE)
~ EXIT
END

IF ~  Global("bd_001_plot","bd0103",0)
~ THEN BEGIN 55 // from:
  SAY #34086 /* ~Привет! <CHARNAME>, ты уже не спишь? Это я — Имоен.~ [BD34086] */
  IF ~~ THEN REPLY #34087 /* ~Что такое? Всё в порядке?~ */ DO ~SetGlobal("bd_001_plot","bd0103",1)
~ GOTO 57
  IF ~~ THEN REPLY #34089 /* ~Уже не сплю...~ */ DO ~SetGlobal("bd_001_plot","bd0103",1)
~ GOTO 58
  IF ~~ THEN REPLY #34090 /* ~Я знаю кто ты. Нет, я всё еще сплю.~ */ DO ~SetGlobal("bd_001_plot","bd0103",1)
~ GOTO 56
END

IF ~~ THEN BEGIN 56 // from: 55.2
  SAY #34091 /* ~В таком случае, я буду разговаривать с тобой сквозь сон.~ [BD34091] */
  IF ~~ THEN GOTO 59
END

IF ~~ THEN BEGIN 57 // from: 55.0
  SAY #34092 /* ~Я не знаю. В этом и проблема.~ [BD34092] */
  IF ~~ THEN GOTO 59
END

IF ~~ THEN BEGIN 58 // from: 55.1
  SAY #60711 /* ~Хорошо. Я должна рассказать о том, что происходит.~ [BD60711] */
  IF ~~ THEN GOTO 59
END

IF ~~ THEN BEGIN 59 // from: 56.0 57.0 58.0
  SAY #34094 /* ~Может быть, я просто нервничаю из-за того, что происходит в городе. Там ТАК много народу бежит от этого «освободительного похода» с севера. Мне кажется, что я слышала звуки за пределами моей комнаты. Я боюсь, что-то происходит...~ [BD34094] */
  IF ~~ THEN REPLY #60712 /* ~В последнее время было много сложностей, но мы их преодолели. Мы не можем поддаться страху сейчас.~ */ GOTO 62
  IF ~~ THEN REPLY #34096 /* ~Мы находимся во Дворце Герцогов. Если что-то плохое случится, то для нас это самое безопасное место.~ */ GOTO 61
  IF ~~ THEN REPLY #34098 /* ~Звуки? Какие звуки?~ */ GOTO 60
END

IF ~~ THEN BEGIN 60 // from: 59.2
  SAY #34099 /* ~Похожие на шаги. Бормотание. Возможно, это был всего лишь слуга. Дьявол. Теперь я чувствую себя глупо.~ [BD34099] */
  IF ~~ THEN GOTO 63
END

IF ~~ THEN BEGIN 61 // from: 59.1
  SAY #34104 /* ~Да уж, зачем я вообще с тобой заговорила?~ [BD34104] */
  IF ~~ THEN GOTO 63
END

IF ~~ THEN BEGIN 62 // from: 59.0
  SAY #60713 /* ~Ты прав. Я знаю, что ты прав. Я просто...не знаю. Чёрт. Я просто чувствую себя глупо.~ [BD60713] */
  IF ~~ THEN GOTO 63
END

IF ~~ THEN BEGIN 63 // from: 60.0 61.0 62.0
  SAY #64509 /* ~Подожди, там это снова. Ты слышишь?..~ [BD64509] */
  IF ~~ THEN GOTO 64
END

IF ~~ THEN BEGIN 64 // from: 63.0
  SAY #64510 /* ~Я пойду проверю.~ [BD64510] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutSceneEx("bdcut01",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 65 // from:
  SAY #60715 /* ~А не поздно ли убираться в спальне? Или, наоборот, ещё очень-очень рано?~ */
  IF ~~ THEN EXTERN ~BDFKSER1~ 3
END

IF ~  Global("bd_001_plot","bd0103",1)
~ THEN BEGIN 66 // from:
  SAY #64915 /* ~Ну держись! Я тебя предупреждаю, подойдёшь ближе, и я... я...~ [BD64915] */
  IF ~~ THEN DO ~SetGlobal("bd_001_plot","bd0103",2)
~ EXTERN ~BDFKSER1~ 0
END

IF ~  Global("BD_MDD007","BD0103",1)
~ THEN BEGIN 67 // from:
  SAY #35301 /* ~Я... Оу, ты снова здесь. Прости, что не пляшу от радости. Яд, знаешь ли, делает свою работу...~ [BD35301] */
  IF ~~ THEN REPLY #35302 /* ~Имоен. Приятно видеть, что ты поправилась. Как твои дела?~ */ DO ~SetGlobal("BD_MDD007","BD0103",2)
~ GOTO 74
  IF ~~ THEN REPLY #55721 /* ~Что этот человек в капюшоне здесь делал?~ */ DO ~SetGlobal("BD_MDD007","BD0103",2)
~ GOTO 68
  IF ~~ THEN REPLY #35304 /* ~Ты хорошо выглядишь, Имоен. Готова вернуть должок Каэлар? ~ */ DO ~SetGlobal("BD_MDD007","BD0103",2)
~ GOTO 76
END

IF ~~ THEN BEGIN 68 // from: 67.1
  SAY #55722 /* ~Ты его не знаешь? Он сказал, что он твой друг. Мы встречали много довольно странных личностей, поэтому я не думала, что это странно, что кто-то ищет тебя.~ [BD55722] */
  IF ~~ THEN REPLY #55723 /* ~Я не знаю, кто он, и он, разумеется, мне не друг.~ */ GOTO 69
  IF ~~ THEN REPLY #55725 /* ~Эх. Оставим эту загадку на потом. Как ты себя чувствуешь?~ */ GOTO 74
  IF ~~ THEN REPLY #55726 /* ~У меня нет друзей, только союзники и те, кто мне нужен.~ */ GOTO 71
END

IF ~~ THEN BEGIN 69 // from: 68.0
  SAY #64857 /* ~Забудь о нём.~ [BD64857] */
  IF ~~ THEN GOTO 70
END

IF ~~ THEN BEGIN 70 // from: 69.0
  SAY #55731 /* ~Нам нужно поговорить о том, что ты собираешься сражаться против Освободительного похода. Я знаю, ты думаешь, что обязан сделать это, но я говорю тебе, что нет. Мало того, что не обязан, но и не должен.~ [BD55731] */
  IF ~~ THEN GOTO 78
END

IF ~~ THEN BEGIN 71 // from: 68.2
  SAY #66750 /* ~Ну и ну, спасибо. Вообще-то... я даже рада, что ты это сказал<PRO_HIMHER>.... мне будет немного легче говорить.~ [BD66750] */
  IF ~~ THEN GOTO 72
END

IF ~~ THEN BEGIN 72 // from: 71.0
  SAY #55732 /* ~Я хотела поговорить с тобой о битве с Освободительным походом. Я не могу участвовать в этом, <CHARNAME>. Я не могу пойти с тобой.~ [BD55732] */
  IF ~~ THEN REPLY #55743 /* ~Я этого и не хочу. Тебе будет безопаснее здесь.~ */ GOTO 80
  IF ~  Global("bd_liia_trains_immy","global",1)
~ THEN REPLY #55744 /* ~Лийе Джаннат сказала мне, что ты сейчас ни вор и ни маг. Тебе лучше остаться здесь.~ */ GOTO 73
  IF ~~ THEN REPLY #55745 /* ~Вот и хорошо. Я бы в любом случае не взял тебя. Ты мне будешь только мешать.~ */ GOTO 87
  IF ~~ THEN REPLY #55746 /* ~Не можешь пойти со мной? Что за вздор?~ */ GOTO 86
END

IF ~~ THEN BEGIN 73 // from: 72.1
  SAY #55747 /* ~Это правда - я бы не сильно помогла там. Но дело не только в этом. Я также не хочу, чтобы ты уходил.~ [BD55747] */
  IF ~~ THEN GOTO 78
END

IF ~~ THEN BEGIN 74 // from: 67.0 68.1
  SAY #35305 /* ~Ох, я была не в лучшей форме. Ты же знаешь, в какие передряги я всегда попадаю! Но сейчас это не важно.~ [BD35305] */
  IF ~~ THEN GOTO 75
END

IF ~~ THEN BEGIN 75 // from: 74.0
  SAY #66751 /* ~Нам нужно поговорить о твоём походе в Замок Драконье Копьё. Не делай этого. Не уходи.~ [BD66751] */
  IF ~~ THEN GOTO 78
END

IF ~~ THEN BEGIN 76 // from: 67.2
  SAY #35313 /* ~Неа, я против. Мы не должны отправляться на север и связываться с этим крестовым походом, <CHARNAME>. Это — это плохая идея.~ [BD35313] */
  IF ~~ THEN REPLY #35314 /* ~Мне нужно это сделать, Имоен. Каэлар точно не даст нам жить в мире.~ */ GOTO 77
  IF ~~ THEN REPLY #35315 /* ~Ты предлагаешь нам подождать, пока крестовый поход не нападет снова?~ */ GOTO 83
  IF ~~ THEN REPLY #35316 /* ~Что это за чушь?~ */ GOTO 78
END

IF ~~ THEN BEGIN 77 // from: 76.0
  SAY #35317 /* ~Раз уж она выбрала этот путь, то ни за что не позволит тебе жить!~ [BD35317] */
  IF ~~ THEN GOTO 78
END

IF ~~ THEN BEGIN 78 // from: 70.0 73.0 75.0 76.2 77.0 83.0
  SAY #35318 /* ~Я иду на поправку, но тебе тоже нужно оправиться. Не только от последствий борьбы с Саревоком — это всего лишь царапины и порезы — тебе нужно примириться с... ты понимаешь, о чём я. С тем, что ты есть. Пусть кто-нибудь другой позаботится о «Сияющей Леди». Прошу тебя.~ [BD35318] */
  IF ~~ THEN REPLY #35320 /* ~Если бы это было возможно. Каэлар вынудила меня.~ */ GOTO 79
  IF ~~ THEN REPLY #35321 /* ~Город нуждается во мне. Что, по твоему, мне следует делать?~ */ GOTO 82
  IF ~~ THEN REPLY #35322 /* ~Каэлар и ее походу нельзя позволить напасть на нас снова.~ */ GOTO 79
END

IF ~~ THEN BEGIN 79 // from: 78.0 78.2
  SAY #35323 /* ~Я знала, что ты так скажешь. Я... прости меня. Я не могу отправиться с тобой.~ [BD35323] */
  IF ~~ THEN REPLY #35324 /* ~И не нужно. Здесь ты будешь в большей безопасности.~ */ GOTO 80
  IF ~  Global("bd_liia_trains_immy","global",1)
~ THEN REPLY #55748 /* ~Лийе Джаннат сказала мне, что ты сейчас ни вор и ни маг. Тебе лучше остаться здесь.~ */ GOTO 81
  IF ~~ THEN REPLY #35325 /* ~Хорошо. В любом случае, мне не хотелось брать тебя с собой. Ты только замедлишь меня.~ */ GOTO 87
  IF ~~ THEN REPLY #35326 /* ~Не можешь отправиться со мной? Что это за чушь?~ */ GOTO 86
END

IF ~~ THEN BEGIN 80 // from: 72.0 79.0 86.0
  SAY #35327 /* ~Как и тебе, глупышка! Но это не имеет значения, не так ли? Я узнаю этот взгляд, а значит просто напрасно трачу слова.~ [BD35327] */
  IF ~~ THEN GOTO 84
END

IF ~~ THEN BEGIN 81 // from: 79.1
  SAY #55749 /* ~Останься тут, со мной. Оставь Каэлар Пламенному Кулаку. Разбираться с такими людьми, как она - это их работа, пусть они её и делают. Но ты так не поступишь, не так ли? Я вижу это по твоим глазам. Я напрасно трачу слова.~ [BD55749] */
  IF ~~ THEN GOTO 84
END

IF ~~ THEN BEGIN 82 // from: 78.1
  SAY #35330 /* ~На твоем месте я бы послала город куда подальше. Но ты же так не сделаешь? Я знаю, что означает твой взгляд. Я просто напрасно трачу слова.~ [BD35330] */
  IF ~~ THEN GOTO 84
END

IF ~~ THEN BEGIN 83 // from: 76.1
  SAY #35332 /* ~Я бы предпочла держаться подальше от невменяемой персоны, пытающейся тебя убить. Это лучше, чем бросаться на ее же копье.~ [BD35332] */
  IF ~~ THEN GOTO 78
END

IF ~~ THEN BEGIN 84 // from: 80.0 81.0 82.0 87.0 88.0
  SAY #35333 /* ~Обещай мне быть осторожнее. Хорошо? Я не знаю, что я буду делать, если... Мы итак потеряли слишком многих, ты ведь помнишь?~ [BD35333] */
  IF ~~ THEN GOTO 85
END

IF ~~ THEN BEGIN 85 // from: 84.0
  SAY #35339 /* ~Теперь я пойду. Береги себя, <CHARNAME>. ~ [BD35339] */
  IF ~~ THEN DO ~AddJournalEntry(56391,INFO)
EscapeAreaObject("TranBD0100b")
~ EXIT
  IF ~  Alignment(Player1,MASK_EVIL)
~ THEN DO ~AddJournalEntry(56392,INFO)
EscapeAreaObject("TranBD0100b")
~ EXIT
END

IF ~~ THEN BEGIN 86 // from: 72.3 79.3
  SAY #35341 /* ~Ты для меня как член семьи, <CHARNAME>. Я люблю тебя, и ты это знаешь. Просто, после заварушки с Саревоком... мне нужно немного... тишины и спокойствия. Совсем немного.~ [BD35341] */
  IF ~~ THEN REPLY #35344 /* ~Я понимаю. И хорошо, что ты не идешь со мной. Здесь ты будешь в большей безопасности.~ */ GOTO 80
  IF ~~ THEN REPLY #35345 /* ~Но... мы же искатели приключений...~ */ GOTO 88
  IF ~~ THEN REPLY #35350 /* ~Мне казалось, ты покрепче, Имоен. Если ты правда так себя чувствуешь, то нам будет лучше без тебя. Не хочу, чтобы ты тянула нас вниз.~ */ GOTO 87
END

IF ~~ THEN BEGIN 87 // from: 72.2 79.2 86.2
  SAY #35347 /* ~О, боги! Иногда ты чересчур много язвишь, ты это знаешь?~ [BD35347] */
  IF ~~ THEN GOTO 84
END

IF ~~ THEN BEGIN 88 // from: 86.1
  SAY #35348 /* ~Я скоро встану на ноги, несомненно. Я же однажды сбежала из Кэндлкипа, чтобы помочь тебе, помнишь? Мне просто нужно немного больше времени, чтобы отдохнуть и поработать со Сплетением.~ [BD35348] */
  IF ~~ THEN GOTO 84
END

IF ~  AreaCheck("bd6200")
GlobalLT("bd_plot","global",665)
~ THEN BEGIN 89 // from:
  SAY #39698 /* ~У тебя получилось! Отлично, а то я уже стала... волноваться, что этого не произойдет.~ [BD39698] */
  IF ~  Global("bd_player_exiled","global",0)
~ THEN REPLY #39699 /* ~Приятно снова тебя видеть, Имоен.~ */ DO ~SetGlobal("bd_plot","global",665)
~ GOTO 90
  IF ~  Global("bd_player_exiled","global",1)
~ THEN REPLY #69868 /* ~Имоен! Как ты узнала, где искать меня?~ */ DO ~SetGlobal("bd_plot","global",665)
~ GOTO 91
  IF ~~ THEN REPLY #39700 /* ~Нам обоим.~ */ DO ~SetGlobal("bd_plot","global",665)
~ GOTO 92
  IF ~~ THEN REPLY #39701 /* ~Не сомневайся, я найду путь к свободе. Я не сомневаюсь.~ */ DO ~SetGlobal("bd_plot","global",665)
~ GOTO 92
  IF ~  Global("bd_player_exiled","global",1)
~ THEN REPLY #69869 /* ~Я думал, что я тайно покинул город.~ */ DO ~SetGlobal("bd_plot","global",665)
~ GOTO 91
END

IF ~~ THEN BEGIN 90 // from: 89.0
  SAY #39702 /* ~Я хотела навестить тебя в тюрьме, но они даже не подпустили меня к двери. Я думала, что с тобой покончено.~ [BD39702] */
  IF ~~ THEN GOTO 92
END

IF ~~ THEN BEGIN 91 // from: 89.1 89.4
  SAY #69870 /* ~Герцогиня Джаннат рассказала мне, что происходит. Она предложила отправить посланника, если я хочу продолжать учиться у неё, но я... нет. Я не могла так поступить.~ */
  IF ~~ THEN GOTO 92
END

IF ~~ THEN BEGIN 92 // from: 89.2 89.3 90.0 91.0
  SAY #39703 /* ~Мне очень жаль, <CHARNAME>. Мне не стоило отпускать тебя в Драконье Копье.~ [BD39703] */
  IF ~  !Global("bd_meet_canon_party","bd6200",0)
Global("bd_player_exiled","global",0)
~ THEN REPLY #39704 /* ~Мне тоже тебя не хватало. Больше, чем ты можешь себе представить.~ */ GOTO 94
  IF ~  Global("bd_meet_canon_party","bd6200",0)
Global("bd_player_exiled","global",0)
~ THEN REPLY #39704 /* ~Мне тоже тебя не хватало. Больше, чем ты можешь себе представить.~ */ GOTO 95
  IF ~  Global("bd_player_exiled","global",1)
~ THEN REPLY #39704 /* ~Мне тоже тебя не хватало. Больше, чем ты можешь себе представить.~ */ GOTO 96
  IF ~~ THEN REPLY #39705 /* ~Хорошо, что тебя там не было, Имоен. То, что там произошло, будет преследовать меня до конца моих дней.~ */ GOTO 93
  IF ~  !Global("bd_meet_canon_party","bd6200",0)
Global("bd_player_exiled","global",0)
~ THEN REPLY #39706 /* ~Как будто ты могла бы меня остановить.~ */ GOTO 97
  IF ~  Global("bd_meet_canon_party","bd6200",0)
Global("bd_player_exiled","global",0)
~ THEN REPLY #39706 /* ~Как будто ты могла бы меня остановить.~ */ GOTO 98
  IF ~  Global("bd_player_exiled","global",1)
~ THEN REPLY #39706 /* ~Как будто ты могла бы меня остановить.~ */ GOTO 96
END

IF ~~ THEN BEGIN 93 // from: 92.3
  SAY #39707 /* ~Но если я была бы там, возможно, я не знаю... возможно, всё было бы иначе.~ [BD39707] */
  IF ~~ THEN GOTO 94
  IF ~  Global("bd_player_exiled","global",1)
~ THEN GOTO 96
END

IF ~~ THEN BEGIN 94 // from: 92.0 93.0
  SAY #39708 /* ~Что ж, мы снова вместе, и теперь уже не расстанемся. Я не спущу с тебя глаз. Ну же, давай выдвигаться. Это всего лишь вопрос времени, когда Пламенный Кулак поймет где ты.~ [BD39708] */
  IF ~~ THEN DO ~AddJournalEntry(59864,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 95 // from: 92.1
  SAY #39708 /* ~Что ж, мы снова вместе, и теперь уже не расстанемся. Я не спущу с тебя глаз. Ну же, давай выдвигаться. Это всего лишь вопрос времени, когда Пламенный Кулак поймет где ты.~ [BD39708] */
  IF ~  NumInParty(6)
~ THEN REPLY #62569 /* ~Прежде чем мы пойдём дальше, я хочу поблагодарить тебя, Имоен. Если бы ты не организовала мой побег, я бы так и томился в этой камере.~ */ DO ~SetGlobal("bd_plot","global",670)
AddJournalEntry(59864,INFO)
~ GOTO 105
  IF ~  NumInPartyLT(6)
~ THEN REPLY #62569 /* ~Прежде чем мы пойдём дальше, я хочу поблагодарить тебя, Имоен. Если бы ты не организовала мой побег, я бы так и томился в этой камере.~ */ DO ~SetGlobal("bd_plot","global",670)
AddJournalEntry(59864,INFO)
JoinParty()
~ GOTO 105
  IF ~  NumInParty(6)
~ THEN REPLY #39721 /* ~Соглашусь. Не будем больше задерживаться в этом месте.~ */ DO ~SetGlobal("bd_plot","global",670)
AddJournalEntry(59864,INFO)
~ GOTO 106
  IF ~  NumInPartyLT(6)
~ THEN REPLY #39721 /* ~Соглашусь. Не будем больше задерживаться в этом месте.~ */ DO ~SetGlobal("bd_plot","global",670)
AddJournalEntry(59864,INFO)
JoinParty()
~ GOTO 106
END

IF ~~ THEN BEGIN 96 // from: 92.2 92.6 93.1
  SAY #69871 /* ~Ну, теперь мы снова вместе, и так оно и будет. Я больше не дам тебе скрыться из виду. Пойдем. Чем скорее мы уйдём отсюда, тем лучше.~ */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",670)
AddJournalEntry(69872,INFO)
~ EXIT
  IF ~  Global("bd_meet_canon_party","bd6200",0)
NumInPartyLT(6)
~ THEN DO ~SetGlobal("bd_plot","global",670)
AddJournalEntry(69872,INFO)
JoinParty()
~ EXIT
  IF ~  Global("bd_meet_canon_party","bd6200",1)
~ THEN DO ~AddJournalEntry(69872,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 97 // from: 92.4
  SAY #39710 /* ~<CHARNAME>! Тебе обязательно нужно придираться к каждой мелочи? Ну же, давай выдвигаться. Это всего лишь вопрос времени, когда Пламенный Кулак поймет где ты.~ [BD39710] */
  IF ~~ THEN DO ~AddJournalEntry(59864,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 98 // from: 92.5
  SAY #39710 /* ~<CHARNAME>! Тебе обязательно нужно придираться к каждой мелочи? Ну же, давай выдвигаться. Это всего лишь вопрос времени, когда Пламенный Кулак поймет где ты.~ [BD39710] */
  IF ~  NumInParty(6)
~ THEN REPLY #62569 /* ~Прежде чем мы пойдём дальше, я хочу поблагодарить тебя, Имоен. Если бы ты не организовала мой побег, я бы так и томился в этой камере.~ */ DO ~SetGlobal("bd_plot","global",670)
AddJournalEntry(59864,INFO)
~ GOTO 105
  IF ~  NumInPartyLT(6)
~ THEN REPLY #62569 /* ~Прежде чем мы пойдём дальше, я хочу поблагодарить тебя, Имоен. Если бы ты не организовала мой побег, я бы так и томился в этой камере.~ */ DO ~SetGlobal("bd_plot","global",670)
AddJournalEntry(59864,INFO)
JoinParty()
~ GOTO 105
  IF ~  NumInParty(6)
~ THEN REPLY #39721 /* ~Соглашусь. Не будем больше задерживаться в этом месте.~ */ DO ~SetGlobal("bd_plot","global",670)
AddJournalEntry(59864,INFO)
~ GOTO 106
  IF ~  NumInPartyLT(6)
~ THEN REPLY #39721 /* ~Соглашусь. Не будем больше задерживаться в этом месте.~ */ DO ~SetGlobal("bd_plot","global",670)
AddJournalEntry(59864,INFO)
JoinParty()
~ GOTO 106
END

IF ~  AreaCheck("bd6200")
GlobalLT("bd_plot","global",670)
~ THEN BEGIN 99 // from:
  SAY #39741 /* ~Эй, все! Я поймал их!~ [BD39741] */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",670)
~ GOTO 100
  IF ~  Global("bd_player_exiled","global",1)
~ THEN DO ~SetGlobal("bd_plot","global",670)
~ GOTO 101
  IF ~  Global("bd_player_exiled","global",0)
!Dead("KHALID")
InMyArea("KHALID")
!InParty("KHALID")
~ THEN DO ~SetGlobal("bd_plot","global",670)
~ EXTERN ~BDKHALID~ 104
  IF ~  Global("bd_player_exiled","global",1)
!Dead("KHALID")
InMyArea("KHALID")
!InParty("KHALID")
~ THEN DO ~SetGlobal("bd_plot","global",670)
~ EXTERN ~BDKHALID~ 105
  IF ~  Global("bd_player_exiled","global",0)
!Dead("JAHEIRA")
InMyArea("JAHEIRA")
!InParty("JAHEIRA")
~ THEN DO ~SetGlobal("bd_plot","global",670)
~ EXTERN ~BDJAHEIR~ 50
  IF ~  Global("bd_player_exiled","global",1)
!Dead("JAHEIRA")
InMyArea("JAHEIRA")
!InParty("JAHEIRA")
~ THEN DO ~SetGlobal("bd_plot","global",670)
~ EXTERN ~BDJAHEIR~ 51
  IF ~  Global("bd_player_exiled","global",0)
!Dead("DYNAHEIR")
InMyArea("DYNAHEIR")
!InParty("DYNAHEIR")
~ THEN DO ~SetGlobal("bd_plot","global",670)
~ EXTERN ~BDDYNAHE~ 44
  IF ~  Global("bd_player_exiled","global",1)
!Dead("DYNAHEIR")
InMyArea("DYNAHEIR")
!InParty("DYNAHEIR")
~ THEN DO ~SetGlobal("bd_plot","global",670)
~ EXTERN ~BDDYNAHE~ 46
  IF ~  !Dead("MINSC")
InMyArea("MINSC")
!InParty("MINSC")
~ THEN DO ~SetGlobal("bd_plot","global",670)
~ EXTERN ~BDMINSC~ 48
END

IF ~~ THEN BEGIN 100 // from: 99.0
  SAY #39717 /* ~Может быть мы поговорим об этом в другом месте, ну... подальше отсюда?~ [BD39717] */
  IF ~  !Dead("DYNAHEIR")
InMyArea("DYNAHEIR")
!InParty("DYNAHEIR")
GlobalGT("bd_canon_party_size","bd6200",2)
~ THEN REPLY #39718 /* ~Прежде чем мы сделаем это, я хочу поблагодарить тебя, всех вас, за то, что если даже не верили в меня, по крайне мере, вы поддерживали меня в трудное для меня время. Особенно тебя, Имоен. Если ты бы не устроила мой побег, гнить бы мне в той камере.~ */ EXTERN ~BDDYNAHE~ 47
  IF ~  OR(3)
Dead("DYNAHEIR")
!InMyArea("DYNAHEIR")
InParty("DYNAHEIR")
GlobalGT("bd_canon_party_size","bd6200",2)
~ THEN REPLY #39718 /* ~Прежде чем мы сделаем это, я хочу поблагодарить тебя, всех вас, за то, что если даже не верили в меня, по крайне мере, вы поддерживали меня в трудное для меня время. Особенно тебя, Имоен. Если ты бы не устроила мой побег, гнить бы мне в той камере.~ */ GOTO 105
  IF ~  Global("bd_canon_party_size","bd6200",2)
~ THEN REPLY #39719 /* ~Прежде чем мы сделаем это, я хочу поблагодарить вас обоих. Особенно тебя, Имоен. Если ты бы не устроила мой побег, гнить бы мне в той камере.~ */ GOTO 105
  IF ~  !Dead("JAHEIRA")
InMyArea("JAHEIRA")
!InParty("JAHEIRA")
~ THEN REPLY #39720 /* ~Ты прикладываешь все усилия, чтобы освободить меня из штаба Кулака, но не учитываешь транспортировку? Плохо, Имоен. Очень плохо.~ */ EXTERN ~BDJAHEIR~ 52
  IF ~  OR(3)
Dead("JAHEIRA")
!InMyArea("JAHEIRA")
InParty("JAHEIRA")
~ THEN REPLY #39720 /* ~Ты прикладываешь все усилия, чтобы освободить меня из штаба Кулака, но не учитываешь транспортировку? Плохо, Имоен. Очень плохо.~ */ GOTO 105
  IF ~  GlobalGT("bd_canon_party_size","bd6200",1)
~ THEN REPLY #68987 /* ~Это те, кого ты собрала, чтобы помочь мне сбежать от Кулака?~ */ GOTO 109
  IF ~~ THEN REPLY #39721 /* ~Соглашусь. Не будем больше задерживаться в этом месте.~ */ GOTO 106
END

IF ~~ THEN BEGIN 101 // from: 99.1
  SAY #69876 /* ~Может, мы поговорим в том месте, ну ты знаешь, которое подальше отсюда?~ [BD39717] */
  IF ~  GlobalGT("bd_canon_party_size","bd6200",2)
~ THEN REPLY #69877 /* ~Прежде всего я хотел бы поблагодарить тебя и всех вас за то, что остались со мной в трудный час.~ */ GOTO 102
  IF ~  Global("bd_canon_party_size","bd6200",2)
~ THEN REPLY #69878 /* ~Прежде всего я хотел бы поблагодарить вас обоих за то, что остались со мной в трудный час.~ */ GOTO 102
  IF ~  GlobalGT("bd_canon_party_size","bd6200",2)
GlobalGT("bd_epilogue_new_face","bd6200",1)
~ THEN REPLY #69879 /* ~Прости меня, Имоен. Некоторые из них - не те, кого мне хотелось бы видеть после моего освобождения.~ */ GOTO 104
  IF ~  GlobalGT("bd_canon_party_size","bd6200",2)
Global("bd_epilogue_new_face","bd6200",1)
~ THEN REPLY #69880 /* ~Прежде чем мы отправимся, я хотел отметить, что хорошо знаком с большинством наших друзей, но здесь есть как минимум одно лицо, которое я не ожидал увидеть.~ */ GOTO 104
  IF ~~ THEN REPLY #69881 /* ~Настолько далеко, насколько возможно.~ */ GOTO 106
  IF ~~ THEN REPLY #69882 /* ~Поковорим после.~ */ GOTO 103
END

IF ~~ THEN BEGIN 102 // from: 101.0 101.1 104.0
  SAY #69883 /* ~Совет Четверых не будет стоять за тебя, но я всегда буду на твоей стороне. Держись подальше от герцога Сильвершилда, хорошо?~ */
  IF ~~ THEN GOTO 106
END

IF ~~ THEN BEGIN 103 // from: 101.5
  SAY #69884 /* ~Если бы ты не просто вышел из камеры, у тебя были бы аргументы. Отлично. Ты ведёшь, я следую.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 104 // from: 101.2 101.3
  SAY #69885 /* ~С твоей стороны это может выглядеть как-то иначе, но у тебя больше друзей, чем ты думаешь.~ */
  IF ~~ THEN REPLY #69886 /* ~И я ценю каждого.~ */ GOTO 102
  IF ~  Global("bd_safana_party_epilogue","global",1)
~ THEN REPLY #68998 /* ~Я надеялся, что Сафана придёт.~ */ GOTO 110
  IF ~  Global("bd_viconia_party_epilogue","global",1)
~ THEN REPLY #68999 /* ~Хотел бы сказать, что удивлен уходом Виконии от меня.~ */ GOTO 111
  IF ~  Global("bd_voghiln_party_epilogue","global",1)
~ THEN REPLY #69887 /* ~По крайней мере, на одного меньше. Где Вогильн? Ушёл в таверну, наверное.~ */ GOTO 112
  IF ~  Global("bd_baeloth_party_epilogue","global",1)
~ THEN REPLY #69001 /* ~Баэлот много говорит, но я не удивлён, что его здесь сейчас нет.~ */ GOTO 111
  IF ~  Global("bd_mkhiin_party_epilogue","global",1)
~ THEN REPLY #69888 /* ~Хорошо что с нами нет М'Кхиин. Гоблин, наверняка, привлёк бы внимание.~ */ GOTO 113
  IF ~  Global("bd_glint_party_epilogue","global",1)
~ THEN REPLY #69003 /* ~Глинта легко сбить с толку, но я не могу поверить, что он бросил меня на произвол судьбы.~ */ GOTO 114
  IF ~  Global("bd_rasaad_party_epilogue","global",1)
~ THEN REPLY #69004 /* ~Я знаю, что у Расаада есть другие проблемы, но его было трудно убедить помочь?~ */ GOTO 115
  IF ~  Global("bd_dorn_party_epilogue","global",1)
~ THEN REPLY #69005 /* ~Дорн, несомненно, занят выполнением поручений своего покровителя.~ */ GOTO 116
  IF ~  Global("bd_neera_party_epilogue","global",1)
~ THEN REPLY #69006 /* ~Как насчёт Ниры? Ты не смогла её найти?~ */ GOTO 117
  IF ~  Global("bd_edwin_party_epilogue","global",1)
~ THEN REPLY #69007 /* ~Было бы слишком чересчур надеяться, что Эдвин Одессейрон по зову сердца придёт на помощь мне в таких мрачных обстоятельствах.~ */ GOTO 118
END

IF ~~ THEN BEGIN 105 // from: 95.0 95.1 98.0 98.1 100.1 100.2 100.4 107.0
  SAY #39726 /* ~Ты думаешь, что это я тебя вытащила? Нет, нет и еще раз нет. Пришло сообщение во Дворец Герцогов, в котором сообщалось, где и когда встретиться с тобой. Я подумала, что это твоя затея.~ [BD39726] */
  IF ~  !Dead("DYNAHEIR")
InMyArea("DYNAHEIR")
!InParty("DYNAHEIR")
~ THEN REPLY #39727 /* ~Очень странно и немного тревожно.~ */ EXTERN ~BDDYNAHE~ 48
  IF ~  OR(3)
Dead("DYNAHEIR")
!InMyArea("DYNAHEIR")
InParty("DYNAHEIR")
~ THEN REPLY #39727 /* ~Очень странно и немного тревожно.~ */ GOTO 108
  IF ~  !Dead("JAHEIRA")
InMyArea("JAHEIRA")
!InParty("JAHEIRA")
~ THEN REPLY #39728 /* ~Жаль, что у меня нет такой дальновидности.~ */ EXTERN ~BDJAHEIR~ 53
  IF ~  OR(3)
Dead("JAHEIRA")
!InMyArea("JAHEIRA")
InParty("JAHEIRA")
~ THEN REPLY #39728 /* ~Жаль, что у меня нет такой дальновидности.~ */ GOTO 108
  IF ~  !Dead("MINSC")
InMyArea("MINSC")
!InParty("MINSC")
~ THEN REPLY #39729 /* ~Кто-то манипулирует мной и пожалеет об этом, когда я узнаю кто именно.~ */ EXTERN ~BDMINSC~ 50
  IF ~  OR(3)
Dead("MINSC")
!InMyArea("MINSC")
InParty("MINSC")
~ THEN REPLY #39729 /* ~Кто-то манипулирует мной и пожалеет об этом, когда я узнаю кто именно.~ */ GOTO 108
END

IF ~~ THEN BEGIN 106 // from: 95.2 95.3 98.2 98.3 100.6 101.4 102.0 119.0 119.3
  SAY #39730 /* ~Вперед!~ [BD39730] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 107 // from:
  SAY #39732 /* ~Постой. Постой, постой, постой.~ [BD39732] */
  IF ~~ THEN GOTO 105
END

IF ~~ THEN BEGIN 108 // from: 105.1 105.3 105.5
  SAY #39737 /* ~Мы разберемся с этим позже, а сейчас нужно выдвигаться. Вперед!~ [BD39737] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 109 // from: 100.5 121.4
  SAY #68996 /* ~Из тех, кого я смогла найти и тех, кто могли бы помочь, это те, кто на самом деле ПОМОГУТ. Без обид, но некоторые из твоих друзей, ну... менее надёжны.~ */
  IF ~  !Dead("JAHEIRA")
InMyArea("JAHEIRA")
!InParty("JAHEIRA")
~ THEN REPLY #68997 /* ~Я приму любую помощь, которую могу получить на данный момент.~ */ EXTERN ~BDJAHEIR~ 54
  IF ~  OR(3)
Dead("JAHEIRA")
!InMyArea("JAHEIRA")
InParty("JAHEIRA")
!Dead("KHALID")
InMyArea("KHALID")
!InParty("KHALID")
~ THEN REPLY #68997 /* ~Я приму любую помощь, которую могу получить на данный момент.~ */ EXTERN ~BDKHALID~ 108
  IF ~  OR(3)
Dead("JAHEIRA")
!InMyArea("JAHEIRA")
InParty("JAHEIRA")
OR(3)
Dead("KHALID")
!InMyArea("KHALID")
InParty("KHALID")
!Dead("DYNAHEIR")
InMyArea("DYNAHEIR")
!InParty("DYNAHEIR")
~ THEN REPLY #68997 /* ~Я приму любую помощь, которую могу получить на данный момент.~ */ EXTERN ~BDDYNAHE~ 49
  IF ~  OR(3)
Dead("JAHEIRA")
!InMyArea("JAHEIRA")
InParty("JAHEIRA")
OR(3)
Dead("KHALID")
!InMyArea("KHALID")
InParty("KHALID")
OR(3)
Dead("DYNAHEIR")
!InMyArea("DYNAHEIR")
InParty("DYNAHEIR")
!Dead("MINSC")
InMyArea("MINSC")
!InParty("MINSC")
~ THEN REPLY #68997 /* ~Я приму любую помощь, которую могу получить на данный момент.~ */ EXTERN ~BDMINSC~ 52
  IF ~  OR(3)
Dead("JAHEIRA")
!InMyArea("JAHEIRA")
InParty("JAHEIRA")
OR(3)
Dead("KHALID")
!InMyArea("KHALID")
InParty("KHALID")
OR(3)
Dead("DYNAHEIR")
!InMyArea("DYNAHEIR")
InParty("DYNAHEIR")
OR(3)
Dead("MINSC")
!InMyArea("MINSC")
InParty("MINSC")
~ THEN REPLY #68997 /* ~Я приму любую помощь, которую могу получить на данный момент.~ */ GOTO 119
  IF ~  Global("bd_safana_party_epilogue","global",1)
~ THEN REPLY #68998 /* ~Я надеялся, что Сафана придёт.~ */ GOTO 110
  IF ~  Global("bd_viconia_party_epilogue","global",1)
~ THEN REPLY #68999 /* ~Хотел бы сказать, что удивлен уходом Виконии от меня.~ */ GOTO 111
  IF ~  Global("bd_voghiln_party_epilogue","global",1)
~ THEN REPLY #69000 /* ~Я не могу поверить, что Вогильн упустит шанс принять участие в эпическом побеге такого рода.~ */ GOTO 112
  IF ~  Global("bd_baeloth_party_epilogue","global",1)
~ THEN REPLY #69001 /* ~Баэлот много говорит, но я не удивлён, что его здесь сейчас нет.~ */ GOTO 111
  IF ~  Global("bd_mkhiin_party_epilogue","global",1)
~ THEN REPLY #69002 /* ~Это так же хорошо, что М'Кхиин не участвует. Гоблин среди нас наверняка привлечёт внимание.~ */ GOTO 113
  IF ~  Global("bd_glint_party_epilogue","global",1)
~ THEN REPLY #69003 /* ~Глинта легко сбить с толку, но я не могу поверить, что он бросил меня на произвол судьбы.~ */ GOTO 114
  IF ~  Global("bd_rasaad_party_epilogue","global",1)
~ THEN REPLY #69004 /* ~Я знаю, что у Расаада есть другие проблемы, но его было трудно убедить помочь?~ */ GOTO 115
  IF ~  Global("bd_dorn_party_epilogue","global",1)
~ THEN REPLY #69005 /* ~Дорн, несомненно, занят выполнением поручений своего покровителя.~ */ GOTO 116
  IF ~  Global("bd_neera_party_epilogue","global",1)
~ THEN REPLY #69006 /* ~Как насчёт Ниры? Ты не смогла её найти?~ */ GOTO 117
  IF ~  Global("bd_edwin_party_epilogue","global",1)
~ THEN REPLY #69007 /* ~Было бы слишком чересчур надеяться, что Эдвин Одессейрон по зову сердца придёт на помощь мне в таких мрачных обстоятельствах.~ */ GOTO 118
END

IF ~~ THEN BEGIN 110 // from: 104.1 109.5
  SAY #69008 /* ~Ах. Тогда не буду тебе рассказывать, насколько она была одета, когда я нашла её с тем эльфом в маске.~ */
  IF ~~ THEN GOTO 119
END

IF ~~ THEN BEGIN 111 // from: 104.2 104.4 109.6 109.8
  SAY #69009 /* ~Дроу. Они непостоянны. Что ещё тут можно сказать?~ */
  IF ~~ THEN GOTO 119
END

IF ~~ THEN BEGIN 112 // from: 104.3 109.7
  SAY #69010 /* ~Вог... кого-кого? Ой, постой, ты имеешь в виду шавку Лускана. Да, он на самом деле приставал ко мне. Это, ух, не очень хорошо закончилось. Сожалею об этом.~ */
  IF ~~ THEN GOTO 119
END

IF ~~ THEN BEGIN 113 // from: 104.5 109.9
  SAY #69011 /* ~Я хотела спросить тебя об этом. Бродить с гоблином - могу лишь сказать тебе, что это не помогло твоей репутации, когда народ узнал, что случилось со Ски Сильвершилд.~ */
  IF ~~ THEN GOTO 119
END

IF ~~ THEN BEGIN 114 // from: 104.6 109.10
  SAY #69012 /* ~Э-э... о ком это ты сейчас говоришь? Глинт? Никогда не слышала о нём.~ */
  IF ~~ THEN GOTO 119
END

IF ~~ THEN BEGIN 115 // from: 104.7 109.11
  SAY #69013 /* ~Расаад... нечто странное там происходит. Я разговаривала с некоторыми Селунитами, и они сказали, что он покинул орден? Как-то не верится, но это то, что они сказали. Я не смогла найти его.~ */
  IF ~~ THEN GOTO 119
END

IF ~~ THEN BEGIN 116 // from: 104.8 109.12
  SAY #69014 /* ~Вероятнее всего. Он может делать всё, что захочет, пока он делает это как можно дальше от меня. От этого полуорка у меня мурашки по коже.~ */
  IF ~~ THEN GOTO 119
END

IF ~~ THEN BEGIN 117 // from: 104.9 109.13
  SAY #69015 /* ~Нет, не смогла, и, честно говоря, я не уверена, что хотела бы её здесь видеть так или иначе. Она достаточно мила, но сейчас всё настолько дико, чтобы ещё бросать её магию в общую кучу.~ */
  IF ~~ THEN GOTO 119
END

IF ~~ THEN BEGIN 118 // from: 104.10 109.14
  SAY #69016 /* ~Так я и подумала.~ */
  IF ~~ THEN GOTO 119
END

IF ~~ THEN BEGIN 119 // from: 109.4 110.0 111.0 112.0 113.0 114.0 115.0 116.0 117.0 118.0
  SAY #69017 /* ~Важно то, что ты не одинок. Я собираюсь вытащить тебя из этого. С самого начала, мне не следовало тебе позволить вляпаться в это. Давай выдвигаться.~ */
  IF ~  Global("bd_player_exiled","global",1)
~ THEN GOTO 106
  IF ~  Global("bd_player_exiled","global",0)
!Dead("DYNAHEIR")
InMyArea("DYNAHEIR")
!InParty("DYNAHEIR")
~ THEN REPLY #39751 /* ~У нас нет времени. Имоен, когда ты планировала мой побег, ты подумала об транспортировке?~ */ EXTERN ~BDDYNAHE~ 52
  IF ~  Global("bd_player_exiled","global",0)
OR(3)
Dead("DYNAHEIR")
!InMyArea("DYNAHEIR")
InParty("DYNAHEIR")
~ THEN REPLY #39751 /* ~У нас нет времени. Имоен, когда ты планировала мой побег, ты подумала об транспортировке?~ */ GOTO 124
  IF ~  Global("bd_player_exiled","global",0)
~ THEN REPLY #39721 /* ~Соглашусь. Не будем больше задерживаться в этом месте.~ */ GOTO 106
END

IF ~  False()
AreaCheck("bd6200")
GlobalLT("bd_plot","global",670)
Alignment(Player1,MASK_EVIL)
~ THEN BEGIN 120 // from:
  SAY #39741 /* ~Эй, все! Я поймал их!~ [BD39741] */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",670)
~ GOTO 121
  IF ~  NumInPartyLT(6)
~ THEN DO ~SetGlobal("bd_plot","global",670)
JoinParty()
~ GOTO 121
  IF ~  NumInParty(1)
!Dead("KHALID")
InMyArea("KHALID")
~ THEN DO ~SetGlobal("bd_plot","global",670)
JoinParty()
~ EXTERN ~BDKHALID~ 110
  IF ~  NumInParty(1)
!Dead("JAHEIRA")
InMyArea("JAHEIRA")
~ THEN DO ~SetGlobal("bd_plot","global",670)
JoinParty()
~ EXTERN ~BDJAHEIR~ 55
  IF ~  NumInParty(1)
!Dead("DYNAHEIR")
InMyArea("DYNAHEIR")
~ THEN DO ~SetGlobal("bd_plot","global",670)
JoinParty()
~ EXTERN ~BDDYNAHE~ 50
  IF ~  NumInParty(1)
!Dead("MINSC")
InMyArea("MINSC")
~ THEN DO ~SetGlobal("bd_plot","global",670)
JoinParty()
~ EXTERN ~BDMINSC~ 54
END

IF ~~ THEN BEGIN 121 // from: 120.0 120.1
  SAY #39748 /* ~Может быть мы поговорим об этом в другом месте, ну... подальше отсюда?~ [BD39748] */
  IF ~  NumInPartyAliveGT(2)
~ THEN REPLY #39749 /* ~Прежде чем мы сделаем это, я хочу поблагодарить тебя, всех вас, за то, что если даже не верили в меня, по крайне мере, вы поддерживали меня в трудное для меня время. Особенно тебя, Имоен. Если ты бы не устроила мой побег, гнить бы мне в той камере.~ */ GOTO 122
  IF ~  NumInPartyAlive(2)
~ THEN REPLY #39750 /* ~Прежде чем мы сделаем это, я хочу поблагодарить вас обоих. Особенно тебя, Имоен. Если ты бы не устроила мой побег, гнить бы мне в той камере.~ */ GOTO 122
  IF ~  IsValidForPartyDialogue("DYNAHEIR")
~ THEN REPLY #39751 /* ~У нас нет времени. Имоен, когда ты планировала мой побег, ты подумала об транспортировке?~ */ EXTERN ~BDDYNAHJ~ 119
  IF ~  !IsValidForPartyDialogue("DYNAHEIR")
~ THEN REPLY #39751 /* ~У нас нет времени. Имоен, когда ты планировала мой побег, ты подумала об транспортировке?~ */ GOTO 124
  IF ~  NumInPartyAliveGT(2)
~ THEN REPLY #68987 /* ~Это те, кого ты собрала, чтобы помочь мне сбежать от Кулака?~ */ GOTO 109
  IF ~  IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #39752 /* ~Верь во что хочешь. Ты помогла мне сбежать, Кулаку это не понравится.~ */ EXTERN ~BDJAHEIJ~ 69
  IF ~  !IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #39752 /* ~Верь во что хочешь. Ты помогла мне сбежать, Кулаку это не понравится.~ */ GOTO 125
END

IF ~~ THEN BEGIN 122 // from: 121.0 121.1
  SAY #39753 /* ~Меня? Почему меня?~ [BD39753] */
  IF ~  IsValidForPartyDialogue("DYNAHEIR")
~ THEN REPLY #39754 /* ~В организации моего побега, конечно.~ */ EXTERN ~BDDYNAHJ~ 119
  IF ~  !IsValidForPartyDialogue("DYNAHEIR")
~ THEN REPLY #39754 /* ~В организации моего побега, конечно.~ */ GOTO 124
  IF ~~ THEN REPLY #39755 /* ~Ты едва не умерла из-за меня. Тем не менее, ты по-прежнему решительно поддерживаешь меня, организовывая мой побег от Кулака. Я не заслуживаю того, чтобы ты была в моей жизни, но благодарю за то, что ты есть.~ */ GOTO 124
  IF ~  IsValidForPartyDialogue("KHALID")
~ THEN REPLY #39756 /* ~Ты послала моего спасителя, нет так ли?~ */ EXTERN ~BDKHALIJ~ 50
  IF ~  !IsValidForPartyDialogue("KHALID")
~ THEN REPLY #39756 /* ~Ты послала моего спасителя, нет так ли?~ */ GOTO 123
END

IF ~~ THEN BEGIN 123 // from: 122.4 124.0
  SAY #39758 /* ~Нет. Пришло сообщение во Дворец Герцогов, в котором сообщалось, где и когда встретиться с тобой. Я подумала, что это твоя затея.~ [BD39758] */
  IF ~~ THEN REPLY #39759 /* ~Очень странно и немного тревожно.~ */ GOTO 127
  IF ~  !Dead("DYNAHEIR")
InMyArea("DYNAHEIR")
!InParty("DYNAHEIR")
~ THEN REPLY #39760 /* ~Жаль, что у меня нет такой дальновидности.~ */ EXTERN ~BDDYNAHE~ 53
  IF ~  OR(3)
Dead("DYNAHEIR")
!InMyArea("DYNAHEIR")
InParty("DYNAHEIR")
~ THEN REPLY #39760 /* ~Жаль, что у меня нет такой дальновидности.~ */ GOTO 127
  IF ~~ THEN REPLY #39761 /* ~Кто послал тебе это сообщение?~ */ GOTO 128
  IF ~~ THEN REPLY #39762 /* ~Кто-то манипулирует мной и пожалеет об этом, когда я узнаю кто именно.~ */ GOTO 127
END

IF ~~ THEN BEGIN 124 // from: 119.2 121.3 122.1 122.2 125.2
  SAY #39763 /* ~Постой, ты думаешь, что это я организовала твой побег?~ [BD39763] */
  IF ~~ THEN GOTO 123
END

IF ~~ THEN BEGIN 125 // from: 121.6
  SAY #39765 /* ~Я не хочу, чтобы они помогали только потому, что не было выбора. Я хочу, чтобы это желание исходило от них самих.~ [BD39765] */
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN REPLY #39766 /* ~Нельзя требовать слишком многого от тех, кто видел то, что они полагают. Со временем я докажу свою невиновность. А сейчас мы должны уйти подальше отсюда.~ */ EXTERN ~BDMINSCJ~ 108
  IF ~  !IsValidForPartyDialogue("MINSC")
~ THEN REPLY #39766 /* ~Нельзя требовать слишком многого от тех, кто видел то, что они полагают. Со временем я докажу свою невиновность. А сейчас мы должны уйти подальше отсюда.~ */ GOTO 126
  IF ~~ THEN REPLY #39767 /* ~Я воспользуюсь их помощью, как только получу ее. Ты организовала транспортировку, когда планировала мой побег?~ */ GOTO 124
  IF ~  IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #39768 /* ~У меня нет ни времени, ни желания, чтобы оправдывать себя тут. Они в конце концов поймут свою ошибку.~ */ EXTERN ~BDJAHEIJ~ 70
  IF ~  !IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #39768 /* ~У меня нет ни времени, ни желания, чтобы оправдывать себя тут. Они в конце концов поймут свою ошибку.~ */ GOTO 126
END

IF ~~ THEN BEGIN 126 // from: 125.1 125.4
  SAY #39771 /* ~Хорошо. Пошли.~ [BD39771] */
  IF ~~ THEN DO ~StartCutSceneMode()
SetCutSceneLite(TRUE)
EndCutSceneMode()
~ EXIT
END

IF ~~ THEN BEGIN 127 // from: 123.0 123.2 123.4 128.0
  SAY #39774 /* ~Мы разберемся с этим позже. Кулак скоро начнет нас искать, так что пора убираться отсюда.~ [BD39774] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 128 // from: 123.3
  SAY #39778 /* ~Мне казалось, что это ты. Кто еще мог бы знать, что ты планируешь? Ведь это БЫЛ твой план, не так ли?~ [BD39778] */
  IF ~~ THEN GOTO 127
  IF ~  !Dead("JAHEIRA")
InMyArea("JAHEIRA")
!InParty("JAHEIRA")
~ THEN EXTERN ~BDJAHEIR~ 56
END

IF ~  AreaCheck("bd6100")
GlobalLT("bd_plot","global",675)
~ THEN BEGIN 129 // from:
  SAY #39779 /* ~Я уверена, что Пламенный Кулак не преследует нас. Может сделаем перерыв, хотя бы на минутку?~ [BD39779] */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",675)
DestroyItem("imoenhp1")
~ EXIT
  IF ~  IsValidForPartyDialogue("KHALID")
~ THEN DO ~SetGlobal("bd_plot","global",675)
DestroyItem("imoenhp1")
~ EXTERN ~BDKHALIJ~ 52
END

IF ~~ THEN BEGIN 130 // from:
  SAY #39785 /* ~Я рада, что мы снова вместе, <CHARNAME>. Я думала, что потеряла тебя.~ [BD39785] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 131 // from:
  SAY #39803 /* ~Ну же. Покажи нам на что способен.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 132 // from:
  SAY #39804 /* ~Что происходит? Покалывает в пальцах.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 133 // from:
  SAY #39805 /* ~Ой. Это должно быть больно. Почему же не больно?~ */
  IF ~~ THEN GOTO 134
END

IF ~~ THEN BEGIN 134 // from: 133.0
  SAY #39806 /* ~Ох, проклятье. Это не хорошо.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 135 // from:
  SAY #63921 /* ~Это должно быть легко. Многие говорят, что здесь не о чем думать.~ [BD63921] */
  IF ~~ THEN EXTERN ~BDLIIA~ 35
END

IF ~~ THEN BEGIN 136 // from:
  SAY #63923 /* ~Простите меня, герцогиня Джаннат. Просто это... трудно. Мой лучший друг в пасти дракона, а я сижу здесь, думая о магии и прочем.~ [BD63923] */
  IF ~~ THEN EXTERN ~BDLIIA~ 36
END

IF ~~ THEN BEGIN 137 // from:
  SAY #63925 /* ~Я сделала ошибку. Я не должна была позволить им идти к Каэлар без меня.~ [BD63925] */
  IF ~~ THEN EXTERN ~BDLIIA~ 37
END

IF ~~ THEN BEGIN 138 // from:
  SAY #63927 /* ~Вы правы. Я знаю, что вы правы.~ [BD63927] */
  IF ~~ THEN GOTO 139
END

IF ~~ THEN BEGIN 139 // from: 138.0
  SAY #63928 /* ~Ладно, ещё раз, что я должна сделать?~ [BD63928] */
  IF ~~ THEN EXTERN ~BDLIIA~ 38
END

IF ~~ THEN BEGIN 140 // from:
  SAY #63930 /* ~Очистить мой разум. Правильно. Я могу это сделать. Очищаю мой разум. Очищаю мой разум. Разум будет очищен. Очищен. Разум. Очищенный разум. Чи-и-сты-ы-й ра-а-зу-ум.~ [BD63930] */
  IF ~~ THEN DO ~AddJournalEntry(64436,INFO)
StartCutSceneMode()
StartCutSceneEx("bdscry02",FALSE)
~ EXIT
END

IF ~  GlobalGT("bd_joined","locals",0)
!InParty(Myself)
~ THEN BEGIN 141 // from:
  SAY #69021 /* ~Ну, теперь мы снова вместе, и так дальше и будет. Я не позволю тебе снова исчезнуть из виду. Я больше никогда не спущу с тебя глаз.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
JoinParty()
~ EXIT
END
