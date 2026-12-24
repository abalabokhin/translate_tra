// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDDOSIA.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDDOSIA~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 31 even though they appear after this state */
~  AreaCheck("bd4300")
~ THEN BEGIN 0 // from:
  SAY #65666 /* ~Могу я уделить время, чтобы рассказать о бесчисленных муках, которым подвергаются страдающие во имя Илматера...? Нет? Тогда в другой раз.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #65023 /* ~Чем я могу помочь тебе, герой?~ */
  IF ~~ THEN REPLY #65024 /* ~Мне нужны твои услуги лечения.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #65032 /* ~Конечно. Я помогу, чем смогу.~ */
  IF ~~ THEN DO ~StartStore("bddosia",LastTalkedToBy(Myself))
~ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 31 even though they appear after this state */
~  AreaCheck("bd3000")
GlobalLT("bd_plot","global",395)
~ THEN BEGIN 3 // from:
  SAY #48131 /* ~Прости, я не могу сейчас говорить. Мне ещё о многих нужно позаботиться.~ */
  IF ~  Global("bd_sdd302_uncommon_cold","global",0)
~ THEN REPLY #48132 /* ~Меня зовут <CHARNAME>. Я могу чем-нибудь тебе помочь?~ */ GOTO 4
  IF ~  GlobalGT("bd_sdd302_uncommon_cold","global",2)
GlobalLT("bd_sdd302_death_count","global",5)
Global("BD_WOUNDED_ZEALOT_DOSIA","BD3000",1)
Global("BD_WOUNDED_ZEALOT","BD3000",0)
~ THEN REPLY #49234 /* ~Я хочу поговорить с тобой о Хирете. Он явно болен, но не позволяет мне исцелить его из-за его веры.~ */ GOTO 33
  IF ~  GlobalGT("bd_sdd302_uncommon_cold","global",2)
GlobalGT("bd_sdd302_death_count","global",4)
GlobalLT("bd_sdd302_death_count","global",10)
Global("BD_WOUNDED_ZEALOT_DOSIA","BD3000",1)
Global("BD_WOUNDED_ZEALOT","BD3000",0)
~ THEN REPLY #49234 /* ~Я хочу поговорить с тобой о Хирете. Он явно болен, но не позволяет мне исцелить его из-за его веры.~ */ GOTO 35
  IF ~  GlobalGT("bd_sdd302_uncommon_cold","global",2)
Global("bd_sdd302_death_count","global",10)
Global("BD_WOUNDED_ZEALOT_DOSIA","BD3000",1)
Global("BD_WOUNDED_ZEALOT","BD3000",0)
~ THEN REPLY #49234 /* ~Я хочу поговорить с тобой о Хирете. Он явно болен, но не позволяет мне исцелить его из-за его веры.~ */ GOTO 37
  IF ~  GlobalLT("bd_sdd302_uncommon_cold","global",3)
Global("BD_WOUNDED_ZEALOT_DOSIA","BD3000",1)
Global("BD_WOUNDED_ZEALOT","BD3000",0)
~ THEN REPLY #49235 /* ~Нам нужно поговорить о Хирете. Он явно болен, но не позволяет мне исцелить его из-за его веры.~ */ GOTO 43
  IF ~  GlobalGT("bd_sdd302_uncommon_cold","global",2)
GlobalLT("bd_sdd302_death_count","global",5)
Global("BD_WOUNDED_ZEALOT_DOSIA","BD3000",2)
Global("BD_WOUNDED_ZEALOT","BD3000",0)
~ THEN REPLY #63373 /* ~Я хочу поговорить с тобой о Хирете. Он явно болен, и я убедил его принять исцеление, но сам не могу его вылечить. Ты можешь исцелить его?~ */ GOTO 34
  IF ~  GlobalGT("bd_sdd302_uncommon_cold","global",2)
GlobalGT("bd_sdd302_death_count","global",4)
GlobalLT("bd_sdd302_death_count","global",10)
Global("BD_WOUNDED_ZEALOT_DOSIA","BD3000",2)
Global("BD_WOUNDED_ZEALOT","BD3000",0)
~ THEN REPLY #63373 /* ~Я хочу поговорить с тобой о Хирете. Он явно болен, и я убедил его принять исцеление, но сам не могу его вылечить. Ты можешь исцелить его?~ */ GOTO 36
  IF ~  GlobalGT("bd_sdd302_uncommon_cold","global",2)
Global("bd_sdd302_death_count","global",10)
Global("BD_WOUNDED_ZEALOT_DOSIA","BD3000",2)
Global("BD_WOUNDED_ZEALOT","BD3000",0)
~ THEN REPLY #63373 /* ~Я хочу поговорить с тобой о Хирете. Он явно болен, и я убедил его принять исцеление, но сам не могу его вылечить. Ты можешь исцелить его?~ */ GOTO 37
  IF ~  GlobalLT("bd_sdd302_uncommon_cold","global",3)
Global("BD_WOUNDED_ZEALOT_DOSIA","BD3000",2)
Global("BD_WOUNDED_ZEALOT","BD3000",0)
~ THEN REPLY #63373 /* ~Я хочу поговорить с тобой о Хирете. Он явно болен, и я убедил его принять исцеление, но сам не могу его вылечить. Ты можешь исцелить его?~ */ GOTO 43
  IF ~  GlobalGT("bd_sdd302_uncommon_cold","global",2)
Global("bd_sdd326_battles_past","GLOBAL",1)
GlobalLT("bd_dosia_story","global",1)
Global("bd_sdd302_death_count","global",10)
~ THEN REPLY #50981 /* ~Скажи мне, Дося, зачем ты здесь? Ты могла бы остаться в своём храме и выполнять работу Илматера оттуда, не так ли?~ */ GOTO 45
  IF ~  GlobalGT("bd_sdd302_uncommon_cold","global",2)
Global("bd_sdd326_battles_past","GLOBAL",1)
GlobalLT("bd_dosia_story","global",1)
GlobalGT("bd_sdd302_death_count","global",4)
GlobalLT("bd_sdd302_death_count","global",10)
~ THEN REPLY #50981 /* ~Скажи мне, Дося, зачем ты здесь? Ты могла бы остаться в своём храме и выполнять работу Илматера оттуда, не так ли?~ */ GOTO 46
  IF ~  GlobalGT("bd_sdd302_uncommon_cold","global",2)
Global("bd_sdd326_battles_past","GLOBAL",1)
GlobalLT("bd_dosia_story","global",1)
GlobalLT("bd_sdd302_death_count","global",5)
~ THEN REPLY #50981 /* ~Скажи мне, Дося, зачем ты здесь? Ты могла бы остаться в своём храме и выполнять работу Илматера оттуда, не так ли?~ */ GOTO 48
  IF ~  Global("bd_sdd326_battles_past","GLOBAL",1)
GlobalLT("bd_sdd302_uncommon_cold","global",3)
~ THEN REPLY #50982 /* ~Тогда зачем это делать? Зачем присоединяться к коалиции, вместо того, чтобы выполнять работу Илматера другим способом?~ */ GOTO 44
  IF ~  Global("bd_sdd302_uncommon_cold","global",1)
!GlobalGT("bd_patient_xerra","global",0)
!GlobalGT("bd_patient_yestimell","global",0)
!GlobalGT("bd_patient_zidrand","global",0)
~ THEN REPLY #48242 /* ~Я вернусь к этим пациентам.~ */ GOTO 24
  IF ~  Global("bd_sdd302_uncommon_cold","global",1)
GlobalGT("bd_patient_xerra","global",0)
!GlobalGT("bd_patient_yestimell","global",0)
!GlobalGT("bd_patient_zidrand","global",0)
~ THEN REPLY #48242 /* ~Я вернусь к этим пациентам.~ */ GOTO 24
  IF ~  Global("bd_sdd302_uncommon_cold","global",1)
!GlobalGT("bd_patient_xerra","global",0)
GlobalGT("bd_patient_yestimell","global",0)
!GlobalGT("bd_patient_zidrand","global",0)
~ THEN REPLY #48242 /* ~Я вернусь к этим пациентам.~ */ GOTO 24
  IF ~  Global("bd_sdd302_uncommon_cold","global",1)
!GlobalGT("bd_patient_xerra","global",0)
!GlobalGT("bd_patient_yestimell","global",0)
GlobalGT("bd_patient_zidrand","global",0)
~ THEN REPLY #48242 /* ~Я вернусь к этим пациентам.~ */ GOTO 24
  IF ~  Global("bd_sdd302_uncommon_cold","global",1)
OR(2)
GlobalGT("bd_patient_xerra","global",0)
GlobalGT("bd_patient_yestimell","global",0)
OR(2)
GlobalGT("bd_patient_xerra","global",0)
GlobalGT("bd_patient_zidrand","global",0)
OR(2)
GlobalGT("bd_patient_yestimell","global",0)
GlobalGT("bd_patient_zidrand","global",0)
~ THEN REPLY #48243 /* ~Я закончил осмотр всех пациентов.~ */ GOTO 11
  IF ~  Global("bd_sdd302_uncommon_cold","global",2)
PartyHasItem("BDMISC31")
~ THEN REPLY #48394 /* ~Я нашёл то, что, по моему мнению, поможет вылечить пациентов. Это кора терновника.~ */ GOTO 29
  IF ~  Global("bd_sdd302_uncommon_cold","global",2)
PartyHasItem("BDMISC31")
IsValidForPartyDialogue("Rasaad")
~ THEN REPLY #48395 /* ~Возможно, я нашёл лекарство в этой коре терновника. Заполучить его стоило много неприятностей и усилий. Сколько ты мне дашь за неё?~ */ EXTERN ~BDRASAAJ~ 133
  IF ~  Global("bd_sdd302_uncommon_cold","global",2)
PartyHasItem("BDMISC31")
!IsValidForPartyDialogue("Rasaad")
~ THEN REPLY #48395 /* ~Возможно, я нашёл лекарство в этой коре терновника. Заполучить его стоило много неприятностей и усилий. Сколько ты мне дашь за неё?~ */ GOTO 25
  IF ~  Global("bd_sdd302_uncommon_cold","global",0)
~ THEN REPLY #48133 /* ~Я уверен, что у тебя найдётся время для героя Врат Балдура.~ */ GOTO 4
  IF ~  Global("bd_sdd302_uncommon_cold","global",0)
~ THEN REPLY #48134 /* ~Удели время. Тебе не понравится альтернатива. Как тебя зовут?~ */ GOTO 5
  IF ~~ THEN REPLY #58532 /* ~Тогда я тебя оставлю.~ */ GOTO 10
END

IF ~~ THEN BEGIN 4 // from: 3.0 3.21
  SAY #48139 /* ~Герой Врат Балдура? Это честь. Я слышала много историй о тебе.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 3.22 4.0 43.1
  SAY #48143 /* ~Я Феодосия Иммартиред, но зови меня Дося - все так зовут. Я священница Ильматера, на которую возложена незавидная задача управлять этим полевым госпиталем.~ */
  IF ~~ THEN REPLY #48144 /* ~Ильматера, говоришь?~ */ GOTO 7
  IF ~~ THEN REPLY #48145 /* ~Зачем нам нужен полевой госпиталь? Бои ещё не начались.~ */ GOTO 6
  IF ~~ THEN REPLY #48146 /* ~Я могу тебе чем-нибудь помочь?~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.1 5.2 7.0 7.1 7.2 43.0 44.0
  SAY #58533 /* ~В лагере свирепствует болезнь. Десятки заболели. Мы делаем всё возможное, чтобы исцелить их, но этого недостаточно. Если мы не сможем найти лекарство для этих людей, осада закончится.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 7 // from: 5.0
  SAY #48151 /* ~Божество страдания и покаяния - некоторые называют его Плачущим Богом. Ещё молодой девочкой я дала обет, чтобы буду служить ему всю свою жизнь.~ */
  IF ~~ THEN REPLY #48152 /* ~Какая помощь тут требуется?~ */ GOTO 6
  IF ~~ THEN REPLY #48153 /* ~Рад за тебя. Что, собственно, тут происходит?~ */ GOTO 6
  IF ~~ THEN REPLY #48154 /* ~Твоя вера меня не интересует, так же, как и то, что случилось с этими больными.~ */ GOTO 6
END

IF ~~ THEN BEGIN 8 // from: 6.0
  SAY #48156 /* ~Есть ли у тебя какие-либо знания об исцелении? Или спутники, у которых могут быть? Осмотри наших пациентов. Возможно, ты обнаружишь то, что я не смогла.~ */
  IF ~~ THEN REPLY #48157 /* ~Я осмотрю пациентов и вскоре к тебе вернусь.~ */ DO ~SetGlobal("bd_sdd302_uncommon_cold","global",1)
SetGlobal("bd_sdd302_death_count","global",5)
AddJournalEntry(61433,QUEST)
~ GOTO 9
  IF ~~ THEN REPLY #48158 /* ~Я осмотрю их - с расстояния. Я не хочу подхватить заразу.~ */ DO ~SetGlobal("bd_sdd302_uncommon_cold","global",1)
SetGlobal("bd_sdd302_death_count","global",5)
AddJournalEntry(61433,QUEST)
~ GOTO 9
  IF ~~ THEN REPLY #48159 /* ~Если я это сделаю, я надеюсь получить вознаграждение за это.~ */ DO ~SetGlobal("bd_sdd302_uncommon_cold","global",1)
SetGlobal("bd_sdd302_death_count","global",5)
AddJournalEntry(61433,QUEST)
~ GOTO 10
END

IF ~~ THEN BEGIN 9 // from: 8.0 8.1 44.1 44.2
  SAY #48160 /* ~Я не прошу ничего более. Возвращайся, когда только осмотришь больных.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 3.23 8.2 43.10
  SAY #58534 /* ~Пусть Илматер найдет тебя достойным. Всего хорошего.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 3.17 43.6
  SAY #48247 /* ~Что ты узнал?~ */
  IF ~  Global("bd_patient_xerra","global",2)
Global("bd_patient_yestimell","global",2)
Global("bd_patient_zidrand","global",2)
~ THEN REPLY #48248 /* ~Больные страдают от сильной лихорадки, становятся агрессивными и им становятся ещё хуже, когда они находятся в непосредственной близости друг к другу. Дайте им лечебные мази, чтобы сбить им жар, привяжите их к своим койкам и положите их подальше друг от друга.~ */ GOTO 12
  IF ~  Global("bd_patient_xerra","global",2)
Global("bd_patient_yestimell","global",2)
!Global("bd_patient_zidrand","global",2)
~ THEN REPLY #48249 /* ~Больные страдают от сильной лихорадки и становятся агрессивными. Дайте им лечебные мази, чтобы сбить им жар и привяжите их к своим койкам.~ */ GOTO 12
  IF ~  Global("bd_patient_xerra","global",2)
!Global("bd_patient_yestimell","global",2)
Global("bd_patient_zidrand","global",2)
~ THEN REPLY #48250 /* ~Больные страдают от сильной лихорадки и им становятся ещё хуже, когда они находятся в непосредственной близости друг к другу. Дайте им лечебные мази, чтобы сбить им жар и положите их подальше друг от друга.~ */ GOTO 12
  IF ~  !Global("bd_patient_xerra","global",2)
Global("bd_patient_yestimell","global",2)
Global("bd_patient_zidrand","global",2)
~ THEN REPLY #61468 /* ~Заражённые становятся буйными и начинают чувствовать себя хуже, когда они оказываются слишком близко друг к другу. Привяжите больных к кроватям и раздвиньте их.~ */ GOTO 12
  IF ~  Global("bd_patient_xerra","global",2)
!Global("bd_patient_yestimell","global",2)
!Global("bd_patient_zidrand","global",2)
~ THEN REPLY #61469 /* ~У заражённых сильная лихорадка. Дайте им травной бальзам, чтобы сбить температуру.~ */ GOTO 12
  IF ~  !Global("bd_patient_xerra","global",2)
Global("bd_patient_yestimell","global",2)
!Global("bd_patient_zidrand","global",2)
~ THEN REPLY #61470 /* ~Заражённые впадают в буйство. Предлагаю привязать их к кроватям.~ */ GOTO 12
  IF ~  !Global("bd_patient_xerra","global",2)
!Global("bd_patient_yestimell","global",2)
Global("bd_patient_zidrand","global",2)
~ THEN REPLY #61471 /* ~Заражённые начинают чувствовать себя хуже, когда оказываются слишком близко друг к другу. Необходимо увеличить расстояние между ними.~ */ GOTO 12
  IF ~~ THEN REPLY #48251 /* ~Только то, что ты и так уже знаешь.~ */ GOTO 13
END

IF ~~ THEN BEGIN 12 // from: 11.0 11.1 11.2 11.3 11.4 11.5 11.6
  SAY #48252 /* ~Это очень помогло. Я немедленно воспользуюсь этой информацией. Ильматер благословит тебя за твою помощь.~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 11.7 12.0 20.0 22.0
  SAY #48264 /* ~У тебя есть какие-нибудь идеи, что дальше делать в этой ситуации?~ */
  IF ~  !IsValidForPartyDialogue("minsc")
Global("bd_sdd302_rat_hunt","global",1)
~ THEN REPLY #48265 /* ~Симптомы пациентов напоминают симптомы больных крыс. В лагере есть несколько крыс, поэтому я постараюсь поймать их и посмотреть, смогу ли я что-нибудь извлечь из этого.~ */ DO ~SetGlobal("bd_sdd302_uncommon_cold","global",2)
SetGlobal("bd_sdd302_rat_hunt","global",2)
AddJournalEntry(61437,QUEST)
~ GOTO 16
  IF ~  IsValidForPartyDialogue("minsc")
Global("bd_sdd302_rat_hunt","global",1)
~ THEN REPLY #48265 /* ~Симптомы пациентов напоминают симптомы больных крыс. В лагере есть несколько крыс, поэтому я постараюсь поймать их и посмотреть, смогу ли я что-нибудь извлечь из этого.~ */ DO ~SetGlobal("bd_sdd302_uncommon_cold","global",2)
SetGlobal("bd_sdd302_rat_hunt","global",2)
AddJournalEntry(61437,QUEST)
~ EXTERN ~BDMINSCJ~ 120
  IF ~  !Class(Player1,SHAMAN)
OR(2)
Class(Player1,CLERIC_ALL)
Class(Player1,DRUID_ALL)
~ THEN REPLY #48269 /* ~Я кое-что знаю об искусстве исцеления. Я думаю, что дерево терновника может иметь свойства, необходимые для приготовления лекарства. Я постараюсь поискать его в лесу.~ */ DO ~SetGlobal("bd_sdd302_uncommon_cold","global",2)
SetGlobal("bd_sdd302_blackthorn","global",1)
AddJournalEntry(61438,QUEST)
~ GOTO 16
  IF ~  IsValidForPartyDialogue("Viconia")
~ THEN REPLY #48270 /* ~Никаких. Викония, у тебя есть какие-нибудь идеи?~ */ EXTERN ~BDVICONJ~ 142
  IF ~  IsValidForPartyDialogue("Glint")
~ THEN REPLY #48271 /* ~Глинт? Что ты думаешь?~ */ EXTERN ~BDGLINTJ~ 215
  IF ~  IsValidForPartyDialogue("mkhiin")
~ THEN REPLY #61472 /* ~М'Кхиин, есть предложения?~ */ EXTERN ~BDMKHIIJ~ 121
  IF ~  IsValidForPartyDialogue("jaheira")
~ THEN REPLY #61473 /* ~Ты можешь использовать свои знания, чтобы помочь нам, Джахейра?~ */ EXTERN ~BDJAHEIJ~ 95
  IF ~~ THEN REPLY #48274 /* ~Я думаю, что всё, что мы можем сделать, это позволить болезни течь своим чередом. Держите больных от здоровых и надейтесь на лучшее.~ */ GOTO 17
  IF ~~ THEN REPLY #48273 /* ~Я собирался спросить тебя о том же, Дося.~ */ GOTO 15
  IF ~  IsValidForPartyDialogue("dorn")
~ THEN REPLY #48275 /* ~Мы не можем рисковать и заразить весь лагерь. Самое милосердное, что можем сделать, так это умертвить этоих людей и сжечь тела.~ */ EXTERN ~BDDORNJ~ 73
  IF ~  !IsValidForPartyDialogue("dorn")
~ THEN REPLY #48275 /* ~Мы не можем рисковать и заразить весь лагерь. Самое милосердное, что можем сделать, так это умертвить этоих людей и сжечь тела.~ */ GOTO 20
END

IF ~~ THEN BEGIN 14 // from:
  SAY #48277 /* ~Подходящее место для начала. Друид и следопыт возможно смогут что-нибудь узнать, изучая крыс. Тут их много вокруг лагеря.~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 15 // from: 13.8 17.0
  SAY #61475 /* ~Я размышлял и молился так усердно, как только мог. Но я так ничего и не придумал, разве что вспомнил истории об отшельнике, который живёт в лесу. Предположительно это друид, обладающий некой силой, но это всё, что я знаю. Если ты найдёшь его, возможно, он знает целебное растение, которое поможет исцелить болезнь.~ */
  IF ~~ THEN DO ~SetGlobal("bd_sdd302_uncommon_cold","global",2)
SetGlobal("bd_sdd302_recluse","global",1)
AddJournalEntry(61439,QUEST)
~ GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 13.0 13.2 14.0 15.0
  SAY #48289 /* ~Это не такой уж хороший план, но другого у меня нет. Пожалуйста, поспеши. Боюсь, у нас осталось мало времени.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 17 // from: 13.7
  SAY #48290 /* ~Это неприемлемо. Может быть, мы не сможем помочь этим людям прямо сейчас, но мы не должны останавливаться в поисках лекарства.~ */
  IF ~~ THEN REPLY #48291 /* ~Мы не остановимся. Они ещё живы, и пока есть жизнь, есть надежда. У тебя есть какие-нибудь идеи, с чего мне начать?~ */ GOTO 15
  IF ~~ THEN REPLY #48292 /* ~Судьба Побережья Меча висит на волоске. Мы не можем терять это из вида. Держи больных подальше от остальных в лагере и позволь болезни течь своим руслом.~ */ GOTO 18
  IF ~~ THEN REPLY #48293 /* ~Сильнейшие выживут. Нам будет только лучше без слабых.~ */ GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.1 17.2
  SAY #48294 /* ~Возможно, ты думаешь, что это лучший вариант, но я продолжу искать лекарство. А теперь оставь меня.~ */
  IF ~~ THEN DO ~AddJournalEntry(61476,QUEST_DONE)
SetGlobal("bd_sdd302_uncommon_cold","global",4)
SetGlobal("bd_sdd302_death_count","global",5)
ReputationInc(-2)
~ EXIT
END

IF ~~ THEN BEGIN 19 // from:
  SAY #48295 /* ~Наконец-то разумное решение.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 20 // from: 13.10
  SAY #48296 /* ~Что?! Нет, нет. Неприемлемо. Ты же не серьёзно.~ */
  IF ~~ THEN REPLY #48297 /* ~Мне это тоже не нравится. Позвольте мне ещё подумать...~ */ GOTO 13
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #48298 /* ~Потребности многих перевешивают потребности немногих, Дося. Мы не можем закрывать глаза на то, что нужно сделать.~ */ GOTO 22
  IF ~  !CheckStatGT(Player1,15,CHR)
~ THEN REPLY #48298 /* ~Потребности многих перевешивают потребности немногих, Дося. Мы не можем закрывать глаза на то, что нужно сделать.~ */ GOTO 21
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #48299 /* ~Разве похоже, что я шучу? Наши враги, не колеблясь, предпримут такие действия, и мы не можем, если хотим выиграть этот бой.~ */ GOTO 22
  IF ~  !CheckStatGT(Player1,15,CHR)
~ THEN REPLY #48299 /* ~Разве похоже, что я шучу? Наши враги, не колеблясь, предпримут такие действия, и мы не можем, если хотим выиграть этот бой.~ */ GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.2 20.4 22.2 22.4
  SAY #48300 /* ~Я думала, что ты герой. Ты - ничто, кроме как монстр. Если ты здесь не ради помощи - уходи. У меня есть дела.~ */
  IF ~~ THEN DO ~AddJournalEntry(61477,QUEST_DONE)
SetGlobal("bd_sdd302_uncommon_cold","global",4)
SetGlobal("bd_sdd302_death_count","global",5)
ReputationInc(-2)
~ EXIT
END

IF ~~ THEN BEGIN 22 // from: 20.1 20.3
  SAY #48301 /* ~Нет! Нет. Я не могу с этим согласиться.~ */
  IF ~~ THEN REPLY #48302 /* ~Я тоже не хочу с этим соглашаться, но есть и другие варианты.~ */ GOTO 13
  IF ~  CheckStatGT(Player1,17,CHR)
~ THEN REPLY #48303 /* ~Быть хорошим лидером, значит принимать трудные решения. Мы должны делать то, что лучше для лагеря.~ */ GOTO 23
  IF ~  !CheckStatGT(Player1,17,CHR)
~ THEN REPLY #48303 /* ~Быть хорошим лидером, значит принимать трудные решения. Мы должны делать то, что лучше для лагеря.~ */ GOTO 21
  IF ~  CheckStatGT(Player1,17,CHR)
~ THEN REPLY #48304 /* ~Твоим моральным принципам тут не место. Мы должны делать всё возможное, идти на любые жертвы, необходимые для победы.~ */ GOTO 23
  IF ~  !CheckStatGT(Player1,17,CHR)
~ THEN REPLY #48304 /* ~Твоим моральным принципам тут не место. Мы должны делать всё возможное, идти на любые жертвы, необходимые для победы.~ */ GOTO 21
END

IF ~~ THEN BEGIN 23 // from: 22.1 22.3
  SAY #48305 /* ~Я передам то, что ты сказал генералу. Но мне это не нравится.~ */
  IF ~~ THEN DO ~AddJournalEntry(61477,QUEST_DONE)
SetGlobal("bd_sdd302_uncommon_cold","global",4)
SetGlobal("bd_sdd302_death_count","global",10)
ReputationInc(-4)
~ EXIT
END

IF ~~ THEN BEGIN 24 // from: 3.13 3.14 3.15 3.16 43.2 43.3 43.4 43.5
  SAY #48306 /* ~Да снизойдет на тебя благословение Ильматера. Прощай.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 25 // from: 3.20 43.9
  SAY #48403 /* ~Ты требуешь оплаты за спасение жизней? Какой же ты герой?~ */
  IF ~~ THEN REPLY #48404 /* ~Практичный. Я просто хочу, чтобы мне справедливо заплатили за мои усилия.~ */ GOTO 26
  IF ~~ THEN REPLY #48405 /* ~Я никогда не утверждал, что я герой. Если ты хочешь лекарство, заплати мне. Если нет, я разобью его об землю.~ */ GOTO 26
  IF ~~ THEN REPLY #48406 /* ~Плохой, если позволил бы больным умереть. Вот, возьми лекарство.~ */ GOTO 29
END

IF ~~ THEN BEGIN 26 // from: 25.0 25.1
  SAY #48407 /* ~Я служу Ильматеру, а не Вокин. У меня есть несколько целебных зелий, которые я могу тебе дать, хотя наши солдаты нуждаются в них больше.~ */
  IF ~~ THEN REPLY #48408 /* ~Сойдёт. Давай их сюда.~ */ GOTO 27
  IF ~~ THEN REPLY #48409 /* ~Этого мало. Я придержу лекарство до тех пор, пока не получу лучше предложение.~ */ GOTO 28
  IF ~~ THEN REPLY #48410 /* ~Я не хочу лишиться союзников по своей вине. Вот, возьми лекарство.~ */ GOTO 29
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #48411 /* ~Ты слишком загибаешь цену. Вот твоя награда, «герой».~ */
  IF ~~ THEN DO ~SetGlobal("bd_sdd302_uncommon_cold","global",3)
TakePartyItem("BDMISC31")
GiveItemCreate("POTN52",Player1,3,0,0)
ReputationInc(-1)
SetGlobal("mdd1105ac_healed","GLOBAL",-1)
AddexperienceParty(6000)
AddJournalEntry(61447,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 28 // from: 26.1
  SAY #48412 /* ~От тебя меня тошнит. Убирайся из моего госпиталя.~ */
  IF ~~ THEN DO ~SetGlobal("bd_sdd302_uncommon_cold","global",4)
SetGlobal("bd_sdd302_death_count","global",10)
ReputationInc(-2)
AddJournalEntry(61448,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 29 // from: 3.18 25.2 26.2 43.7
  SAY #48413 /* ~Слава Ильматеру! Твоя репутация вполне заслужена, и я расскажу всем, кто спросит, что ты настоящий герой. Я немедленно введу лекарство. Вот, возьми это в знак моей благодарности. Это меньшее, что я могу сделать.~ */
  IF ~~ THEN DO ~SetGlobal("bd_sdd302_uncommon_cold","global",3)
TakePartyItem("BDMISC31")
GiveItemCreate("BDBLUN04",Player1,0,0,0)
ReputationInc(1)
SetGlobal("mdd1105ac_healed","GLOBAL",-1)
AddexperienceParty(6000)
AddJournalEntry(61447,QUEST_DONE)
~ EXIT
  IF ~  GlobalLT("bd_sdd302_death_count","global",2)
~ THEN DO ~SetGlobal("bd_sdd302_uncommon_cold","global",3)
GiveItemCreate("BDBLUN04",Player1,0,0,0)
ReputationInc(2)
TakePartyItem("BDMISC31")
SetGlobal("mdd1105ac_healed","GLOBAL",-1)
AddexperienceParty(6000)
AddJournalEntry(61447,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 30 // from:
  SAY #48414 /* ~Возвращайся скорее.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  Global("BD_WOUNDED_ZEALOT_DOSIA","BD3000",4)
AreaCheck("bd3000")
GlobalLT("bd_plot","global",395)
~ THEN BEGIN 31 // from:
  SAY #48750 /* ~Хирет, ты меня знаешь. Я Феодосия Иммартиред, священница Ильматера.~ */
  IF ~~ THEN EXTERN ~BDHYRETH~ 16
END

IF ~~ THEN BEGIN 32 // from:
  SAY #48752 /* ~Ильматер говорит нам, что мы должны предлагать исцеление тем, кто страдает. Я дарую тебе это исцеление сейчас. Твоя сила необходима в борьбе с Сияющей Леди. Это мой приказ тебе от Несущего Боль.~ */
  IF ~~ THEN EXTERN ~BDHYRETH~ 17
END

IF ~~ THEN BEGIN 33 // from: 3.1
  SAY #48758 /* ~О да, Хирет очень предан, хотя он не священник, каким являюсь я.~ */
  IF ~~ THEN REPLY #48759 /* ~Не могла бы ты поговорить с ним? Я думаю, что с твоей помощью он позволил бы мне помочь ему.~ */ GOTO 39
  IF ~~ THEN REPLY #58553 /* ~Он симулянт, который предпочитает страдать за своего бога, чем служить Побережью Меча. Ты должна убедить его принять исцеление.~ */ GOTO 39
END

IF ~~ THEN BEGIN 34 // from: 3.5
  SAY #63374 /* ~Учитывая помощь, которую вы мне оказали, это меньшее, что я могу сделать. Вернитесь к Хирету и скажите ему, что я приду и поговорю с ним. Я его вылечу.~ */
  IF ~~ THEN DO ~SetGlobal("BD_WOUNDED_ZEALOT_DOSIA","BD3000",3)
~ EXIT
END

IF ~~ THEN BEGIN 35 // from: 3.2
  SAY #48760 /* ~Что из этого?~ */
  IF ~~ THEN REPLY #48761 /* ~Ну, я надеялся, что ты поговоришь с ним. Я думаю, что с твоей помощью он позволит мне помочь ему.~ */ GOTO 38
  IF ~~ THEN REPLY #58554 /* ~Он симулянт, который предпочитает страдать за своего бога, чем служить Побережью Меча. Ты должна убедить его принять исцеление.~ */ GOTO 38
END

IF ~~ THEN BEGIN 36 // from: 3.6
  SAY #63375 /* ~Если это то, чего хочет Хирет, я не буду противиться. Вернись к Хирету и скажи, что я приду и поговорю с ним. Я его вылечу.~ */
  IF ~~ THEN DO ~SetGlobal("BD_WOUNDED_ZEALOT_DOSIA","BD3000",3)
~ EXIT
END

IF ~~ THEN BEGIN 37 // from: 3.3 3.7
  SAY #48762 /* ~У меня достаточно собственных проблем, чтобы брать ещё и твои. Теперь уходи.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 38 // from: 35.0 35.1
  SAY #48763 /* ~Вера Хирета очень сильна. Я не имею права противоречить учениям Илматера.~ */
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #48764 /* ~Его вера подвергает все наши усилия опасности. Нам понадобится каждый воин, которого мы можем заполучить, если мы собираемся взять Драконье Копьё.~ */ GOTO 39
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #48764 /* ~Его вера подвергает все наши усилия опасности. Нам понадобится каждый воин, которого мы можем заполучить, если мы собираемся взять Драконье Копьё.~ */ GOTO 42
  IF ~~ THEN REPLY #48765 /* ~Если это твоё мнение, я пойму.~ */ GOTO 40
  IF ~~ THEN REPLY #48766 /* ~Безумие. Ты не можешь допустить, чтобы такой идиотизм стоил коалиции ценных солдат.~ */ GOTO 41
END

IF ~~ THEN BEGIN 39 // from: 33.0 33.1 38.0
  SAY #48767 /* ~Я поняла твою точку зрения. Иди ещё раз поговори с Хирет, и я приду и поддержу тебя.~ */
  IF ~~ THEN DO ~AddJournalEntry(61870,QUEST)
SetGlobal("BD_WOUNDED_ZEALOT_DOSIA","BD3000",3)
~ EXIT
END

IF ~~ THEN BEGIN 40 // from: 38.2 42.0
  SAY #48768 /* ~Благодарю. Теперь я должна вернуться к работе.~ */
  IF ~~ THEN DO ~AddJournalEntry(61871,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 41 // from: 38.3 42.1
  SAY #48769 /* ~Такой «идиотизм» даёт мне силу исцелять ЛЮБОГО солдата. Если ты хочешь сражаться с Сияющей Леди без исцеления на поле битвы, то ты имеешь право на это. А теперь прошу прощения, у меня есть пациенты, которые требуют внимания.~ */
  IF ~~ THEN DO ~AddJournalEntry(61871,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 42 // from: 38.1
  SAY #48770 /* ~Я не буду говорить Хирет, или кому-либо ещё, чтобы они шли против их веры. Прости.~ */
  IF ~~ THEN REPLY #48771 /* ~Если это твоё мнение, я пойму.~ */ GOTO 40
  IF ~~ THEN REPLY #48772 /* ~Этот идиотизм подвергает все наши усилия опасности. Ваш абсурдный бог стоит нам ценных солдат!~ */ GOTO 41
END

IF ~~ THEN BEGIN 43 // from: 3.4 3.8
  SAY #58557 /* ~Извини, у меня на очереди полно тяжело больных людей. Я не могу заниматься Хиретом, пока другие мои пациенты при смерти.~ */
  IF ~  Global("bd_sdd302_uncommon_cold","global",0)
~ THEN REPLY #49238 /* ~Я могу чем-то помочь?~ */ GOTO 6
  IF ~  Global("bd_sdd302_uncommon_cold","global",0)
~ THEN REPLY #49239 /* ~Если не можешь разобраться с Хиретом, БУДЕШЬ разбираться со мной. Как тебя зовут?~ */ GOTO 5
  IF ~  Global("bd_sdd302_uncommon_cold","global",1)
!GlobalGT("bd_patient_xerra","global",0)
!GlobalGT("bd_patient_yestimell","global",0)
!GlobalGT("bd_patient_zidrand","global",0)
~ THEN REPLY #48242 /* ~Я вернусь к этим пациентам.~ */ GOTO 24
  IF ~  Global("bd_sdd302_uncommon_cold","global",1)
GlobalGT("bd_patient_xerra","global",0)
!GlobalGT("bd_patient_yestimell","global",0)
!GlobalGT("bd_patient_zidrand","global",0)
~ THEN REPLY #48242 /* ~Я вернусь к этим пациентам.~ */ GOTO 24
  IF ~  Global("bd_sdd302_uncommon_cold","global",1)
!GlobalGT("bd_patient_xerra","global",0)
GlobalGT("bd_patient_yestimell","global",0)
!GlobalGT("bd_patient_zidrand","global",0)
~ THEN REPLY #48242 /* ~Я вернусь к этим пациентам.~ */ GOTO 24
  IF ~  Global("bd_sdd302_uncommon_cold","global",1)
!GlobalGT("bd_patient_xerra","global",0)
!GlobalGT("bd_patient_yestimell","global",0)
GlobalGT("bd_patient_zidrand","global",0)
~ THEN REPLY #48242 /* ~Я вернусь к этим пациентам.~ */ GOTO 24
  IF ~  Global("bd_sdd302_uncommon_cold","global",1)
OR(2)
GlobalGT("bd_patient_xerra","global",0)
GlobalGT("bd_patient_yestimell","global",0)
OR(2)
GlobalGT("bd_patient_xerra","global",0)
GlobalGT("bd_patient_zidrand","global",0)
OR(2)
GlobalGT("bd_patient_yestimell","global",0)
GlobalGT("bd_patient_zidrand","global",0)
~ THEN REPLY #48243 /* ~Я закончил осмотр всех пациентов.~ */ GOTO 11
  IF ~  Global("bd_sdd302_uncommon_cold","global",2)
PartyHasItem("BDMISC31")
~ THEN REPLY #48394 /* ~Я нашёл то, что, по моему мнению, поможет вылечить пациентов. Это кора терновника.~ */ GOTO 29
  IF ~  Global("bd_sdd302_uncommon_cold","global",2)
PartyHasItem("BDMISC31")
IsValidForPartyDialogue("Rasaad")
~ THEN REPLY #48395 /* ~Возможно, я нашёл лекарство в этой коре терновника. Заполучить его стоило много неприятностей и усилий. Сколько ты мне дашь за неё?~ */ EXTERN ~BDRASAAJ~ 133
  IF ~  Global("bd_sdd302_uncommon_cold","global",2)
PartyHasItem("BDMISC31")
!IsValidForPartyDialogue("Rasaad")
~ THEN REPLY #48395 /* ~Возможно, я нашёл лекарство в этой коре терновника. Заполучить его стоило много неприятностей и усилий. Сколько ты мне дашь за неё?~ */ GOTO 25
  IF ~~ THEN REPLY #58532 /* ~Тогда я тебя оставлю.~ */ GOTO 10
END

IF ~~ THEN BEGIN 44 // from: 3.12
  SAY #50986 /* ~Мой полевой госпиталь полон серьёзно больными пациентами. Извини, я не могу тратить время на разговор, пока им не станет лучше.~ */
  IF ~  Global("bd_sdd302_uncommon_cold","global",0)
~ THEN REPLY #51887 /* ~Я могу чем-то помочь?~ */ GOTO 6
  IF ~  GlobalGT("bd_sdd302_uncommon_cold","global",0)
~ THEN REPLY #61513 /* ~Я продолжу поиски лекарства.~ */ GOTO 9
  IF ~~ THEN REPLY #51888 /* ~Тогда пока.~ */ GOTO 9
END

IF ~~ THEN BEGIN 45 // from: 3.9
  SAY #50987 /* ~У меня нет ни времени, ни желания разговаривать с тобой по этому вопросу или по какому-нибудь другому в данный момент. Извини.~ */
  IF ~~ THEN DO ~SetGlobal("bd_dosia_story","global",2)
~ EXIT
END

IF ~~ THEN BEGIN 46 // from: 3.10
  SAY #50988 /* ~Зачем ты хочешь это знать?~ */
  IF ~  !Kit(Player1,Blackguard)
OR(3)
CheckStatGT(Player1,12,CHR)
Class(Player1,PALADIN_ALL)
Class(Player1,CLERIC_ALL)
~ THEN REPLY #50989 /* ~Часовой Туэджд посоветовала мне узнать, почему разные члены нашей коалиции сражаются вместе.~ */ GOTO 48
  IF ~  CheckStatGT(Player1,12,CHR)
Kit(Player1,Blackguard)
~ THEN REPLY #50989 /* ~Часовой Туэджд посоветовала мне узнать, почему разные члены нашей коалиции сражаются вместе.~ */ GOTO 48
  IF ~  CheckStatLT(Player1,13,CHR)
!Class(Player1,CLERIC_ALL)
OR(2)
!Class(Player1,PALADIN_ALL)
Kit(Player1,Blackguard)
~ THEN REPLY #50989 /* ~Часовой Туэджд посоветовала мне узнать, почему разные члены нашей коалиции сражаются вместе.~ */ GOTO 47
  IF ~  !Kit(Player1,Blackguard)
OR(3)
CheckStatGT(Player1,13,CHR)
Class(Player1,PALADIN_ALL)
Class(Player1,CLERIC_ALL)
~ THEN REPLY #50990 /* ~Я хочу понять, что это такое, что объединяет народ в эти тёмные времена.~ */ GOTO 48
  IF ~  CheckStatGT(Player1,13,CHR)
Kit(Player1,Blackguard)
~ THEN REPLY #50990 /* ~Я хочу понять, что это такое, что объединяет народ в эти тёмные времена.~ */ GOTO 48
  IF ~  CheckStatLT(Player1,14,CHR)
!Class(Player1,CLERIC_ALL)
OR(2)
!Class(Player1,PALADIN_ALL)
Kit(Player1,Blackguard)
~ THEN REPLY #50990 /* ~Я хочу понять, что это такое, что объединяет народ в эти тёмные времена.~ */ GOTO 47
  IF ~  !Kit(Player1,Blackguard)
OR(3)
CheckStatGT(Player1,14,CHR)
Class(Player1,PALADIN_ALL)
Class(Player1,CLERIC_ALL)
~ THEN REPLY #50991 /* ~Мне просто интересно.~ */ GOTO 48
  IF ~  CheckStatGT(Player1,14,CHR)
Kit(Player1,Blackguard)
~ THEN REPLY #50991 /* ~Мне просто интересно.~ */ GOTO 48
  IF ~  CheckStatLT(Player1,15,CHR)
!Class(Player1,CLERIC_ALL)
OR(2)
!Class(Player1,PALADIN_ALL)
Kit(Player1,Blackguard)
~ THEN REPLY #50991 /* ~Мне просто интересно.~ */ GOTO 47
END

IF ~~ THEN BEGIN 47 // from: 46.2 46.5 46.8
  SAY #50994 /* ~Тебе придётся спросить кого-то другого. У меня просто слишком много дел прямо сейчас. Извини.~ */
  IF ~~ THEN DO ~SetGlobal("bd_dosia_story","global",2)
~ EXIT
END

IF ~~ THEN BEGIN 48 // from: 3.11 46.0 46.1 46.3 46.4 46.6 46.7
  SAY #50995 /* ~Я думаю, что смогу уделить минутку.~ */
  IF ~~ THEN GOTO 49
  IF ~  IsValidForPartyDialogue("Voghiln")
~ THEN EXTERN ~BDVOGHIJ~ 198
END

IF ~~ THEN BEGIN 49 // from: 48.0
  SAY #50996 /* ~Сначала я служила полевым медиком в первой Войне Драконьего Копья. Дьяволы из замка атаковали Даггерфорд. Орды мерзких тварей вломились мой дом. Они были повсюду. Те раны, которые они причинили... я до сих пор вижу их в своих кошмарах.~ */
  IF ~~ THEN GOTO 50
END

IF ~~ THEN BEGIN 50 // from: 49.0
  SAY #51008 /* ~Те, которых я знала всю свою жизнь, были разорваны на куски прямо на моих глазах. Я обращалась Илматеру до тех пор, пока мой голос не охрип, и моя сила истощилась. Каким-то образом, я выжила и даже сохранила жизнь несколько другим.~ */
  IF ~~ THEN REPLY #51009 /* ~Ты чтишь себя и своего бога, Дося. Я благодарю тебя за твою службу.~ */ GOTO 51
  IF ~~ THEN REPLY #51010 /* ~И теперь ты снова здесь, чтобы сражаться с силами Драконьего Копья. Коалиция в долгу перед тобой.~ */ GOTO 51
  IF ~~ THEN REPLY #51003 /* ~Спасибо, что рассказала мне о себе.~ */ GOTO 51
END

IF ~~ THEN BEGIN 51 // from: 50.0 50.1 50.2
  SAY #51011 /* ~Пожалуйста. Забавно, я присоединилась к ополчению Даггерфорда несколько лет назад, чтобы помогать горожанам. Теперь, когда мы здесь, в замке, я чувствую себя так... как будто это моя судьба. Теперь я должна вернуться к своим обязанностям. Береги себя.~ */
  IF ~~ THEN DO ~SetGlobal("bd_dosia_story","global",1)
AddJournalEntry(61451,QUEST)
AddJournalEntry(66970,QUEST)
~ EXIT
  IF ~  GlobalLT("bd_sdd326_heard_stories","bd3000",2)
~ THEN DO ~SetGlobal("bd_dosia_story","global",1)
IncrementGlobal("bd_sdd326_heard_stories","bd3000",1)
AddJournalEntry(61451,QUEST)
~ EXIT
END

IF WEIGHT #3 ~  Global("bd_battle","global",5)
Global("bd_dosia_battle","locals",0)
~ THEN BEGIN 52 // from:
  SAY #65010 /* ~Прошу прощения, <CHARNAME>. Я Дося, жрица Илматера. Я здесь, чтобы присматривать за тобой в грядущем сражении.~ */
  IF ~~ THEN DO ~SetGlobal("bd_dosia_battle","locals",1)
~ GOTO 53
END

IF ~~ THEN BEGIN 53 // from: 52.0
  SAY #65401 /* ~По милости Илматера я могу предложить тебе обычное исцеление, как в храме, но также и специальное исцеление. Я могу восстановить твоё тело, разум и дух, как это делает спокойный ночной сон.~ */
  IF ~~ THEN REPLY #65011 /* ~Мне нужно обычное лечение прямо сейчас.~ */ GOTO 54
  IF ~~ THEN REPLY #65012 /* ~Мне нужен отдых. Дай мне свою силу омоложения.~ */ GOTO 56
  IF ~~ THEN REPLY #65013 /* ~Я понял. Я скажу тебе, если мне понадобятся твои услуги.~ */ GOTO 57
END

IF ~~ THEN BEGIN 54 // from: 53.0
  SAY #65014 /* ~Конечно, герой.~ */
  IF ~~ THEN DO ~StartStore("bddosia",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 55 // from: 56.0 56.1
  SAY #65015 /* ~Илматер, послушай меня, твоего верного слугу... Когда я принимаю чужие страдания и жертвую собой, чтобы они могли жить, я молю, чтобы ты дал мне силы для продолжения.~ */
  IF ~~ THEN DO ~SetInterrupt(FALSE)
SetGlobalTimer("bd_dosia_rejuvenate_timer","locals",FIVE_ROUNDS)
IncrementGlobal("mdd1105ac_healed","GLOBAL",1)
ReallyForceSpellRES("bdrest",Player1)
ReallyForceSpellRES("bdrest",Player2)
ReallyForceSpellRES("bdrest",Player3)
ReallyForceSpellRES("bdrest",Player4)
ReallyForceSpellRES("bdrest",Player5)
ReallyForceSpellRES("bdrest",Player6)
SetSequence(SEQ_CONJURE)
SmallWait(15)
SetSequence(SEQ_CAST)
SmallWait(5)
CreateVisualEffectObject("SPWHIRL",Myself)
PlaySound("EFF_M07")
Wait(4)
DisplayStringHead(Myself,65030)
SetInterrupt(TRUE)
~ EXIT
END

IF ~~ THEN BEGIN 56 // from: 53.1
  SAY #65018 /* ~Каждый раз, когда я восстанавливаю твои силы, я истощаю свою жизненную энергию, и эта энергия никогда не пополнится. Если я буду делать это слишком часто, я умру. Я не знаю точно, на сколько хватит моей энергии, но думаю, что смогу исцелить тебя минимум дважды. Используй дар Плачущего Бога осмотрительно.~ */
  IF ~~ THEN REPLY #65019 /* ~Я понимаю твой риск, и благодарю тебя за это. Восстанови меня сейчас.~ */ GOTO 55
  IF ~~ THEN REPLY #65020 /* ~Я бы так и поступил, но я уже крайне нуждаюсь в лечении, и это не может ждать.~ */ GOTO 55
  IF ~~ THEN REPLY #65021 /* ~Мне не нужен отдых на таких условиях.~ */ GOTO 57
END

IF ~~ THEN BEGIN 57 // from: 53.2 56.2
  SAY #65022 /* ~Слуги Илматера призваны, чтобы страдать. Надеюсь, ты сделал всё, что должен, чтобы слуги Каэлар страдали тоже. Если тебе понадобится моя помощь, ты найдешь меня здесь. Прощай.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~  AreaCheck("bd4000")
!GlobalLT("bd_plot","global",440)
GlobalLT("bd_plot","global",450)
~ THEN BEGIN 58 // from:
  SAY #66681 /* ~Ильматер будет прославлен! Наш противник почти за решёткой — нам нужно только повернуть ручку.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 ~  GlobalTimerNotExpired("bd_dosia_rejuvenate_timer","locals")
~ THEN BEGIN 59 // from:
  SAY #65030 /* ~Я должна собраться с силами. Оставь меня наедине с этой болью, пока я тебе снова не понадоблюсь.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 ~  True()
~ THEN BEGIN 60 // from:
  SAY #65023 /* ~Чем я могу помочь тебе, герой?~ */
  IF ~~ THEN REPLY #65024 /* ~Мне нужны твои услуги лечения.~ */ GOTO 62
  IF ~  GlobalLT("bd_plot","global",440)
~ THEN REPLY #65025 /* ~Мне нужен отдых. Можешь ли ты восстановить мои силы?~ */ GOTO 61
  IF ~~ THEN REPLY #65026 /* ~Сейчас мне не нужна помощь. Я скажу, если будет нужна.~ */ GOTO 63
END

IF ~~ THEN BEGIN 61 // from: 60.1
  SAY #65028 /* ~Илматер, послушай меня, твоего верного слугу... Когда я принимаю чужие страдания и жертвую собой, чтобы они могли жить, я молю, чтобы ты дал мне силы для продолжения.~ */
  IF ~~ THEN DO ~SetInterrupt(FALSE)
SetGlobalTimer("bd_dosia_rejuvenate_timer","locals",FIVE_ROUNDS)
IncrementGlobal("mdd1105ac_healed","GLOBAL",1)
ReallyForceSpellRES("bdrest",Player1)
ReallyForceSpellRES("bdrest",Player2)
ReallyForceSpellRES("bdrest",Player3)
ReallyForceSpellRES("bdrest",Player4)
ReallyForceSpellRES("bdrest",Player5)
ReallyForceSpellRES("bdrest",Player6)
SetSequence(SEQ_CONJURE)
SmallWait(15)
SetSequence(SEQ_CAST)
SmallWait(5)
CreateVisualEffectObject("SPWHIRL",Myself)
PlaySound("EFF_M07")
Wait(4)
DisplayStringHead(Myself,65030)
SetInterrupt(TRUE)
~ EXIT
  IF ~  GlobalGT("mdd1105ac_healed","GLOBAL",0)
~ THEN DO ~SetInterrupt(FALSE)
DialogueInterrupt(FALSE)
SetGlobalTimer("bd_dosia_rejuvenate_timer","locals",FIVE_ROUNDS)
ReallyForceSpellRES("bdrest",Player1)
ReallyForceSpellRES("bdrest",Player2)
ReallyForceSpellRES("bdrest",Player3)
ReallyForceSpellRES("bdrest",Player4)
ReallyForceSpellRES("bdrest",Player5)
ReallyForceSpellRES("bdrest",Player6)
SetSequence(SEQ_CONJURE)
SmallWait(15)
SetSequence(SEQ_CAST)
SmallWait(5)
CreateVisualEffectObject("SPWHIRL",Myself)
PlaySound("EFF_M07")
Wait(4)
DisplayStringHead(Myself,65031)
Wait(4)
SetInterrupt(TRUE)
Kill(Myself)
~ EXIT
END

IF ~~ THEN BEGIN 62 // from: 60.0
  SAY #65032 /* ~Конечно. Я помогу, чем смогу.~ */
  IF ~~ THEN DO ~StartStore("bddosia",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 63 // from: 60.2
  SAY #65037 /* ~Как хочешь. Помни, я здесь, если понадоблюсь.~ */
  IF ~~ THEN EXIT
END
