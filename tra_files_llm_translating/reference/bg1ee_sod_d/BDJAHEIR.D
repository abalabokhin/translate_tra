// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDJAHEIR.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDJAHEIR~

IF ~  AreaCheck("bd4700")
GlobalLT("bd_plot","global",570)
~ THEN BEGIN 0 // from:
  SAY #67438 /* ~Я останусь на твоей стороне и уничтожу этого посланца зла!~ */
  IF ~~ THEN DO ~SetGlobal("bd_jaheira_kicked_mdd1330","global",1)
SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~  GlobalGT("bd_joined","locals",0)
HappinessLT(Myself,-290)
~ THEN BEGIN 1 // from:
  SAY #60631 /* ~Я смела надеяться, что ты сможешь уберечь себя, <CHARNAME>, но это было очень глупо. Ты переступил черту, из-за которой ты никогда не сможешь вернуться. Ты приспешник зла. А я не буду... не могу быть частью этого зла. ~ */
  IF ~~ THEN REPLY #60632 /* ~Я понимаю, хотя мне жаль, что ты уходишь.~ */ GOTO 2
  IF ~~ THEN REPLY #60633 /* ~Твоё высокомерие просто поражает. Да кто ты такая, чтобы судить меня?~ */ GOTO 4
  IF ~~ THEN REPLY #60634 /* ~Я думал, сколько же ты ещё выдержишь.~ */ GOTO 3
  IF ~~ THEN REPLY #60635 /* ~Мне жаль тебя, Джахейра. Думать, что я зло, значит продемонстрировать глубокую, даже пугающую нехватку воображения.~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #60636 /* ~Это мне жаль. Это твоя жизнь, и ты тот, кем решил быть. Мне грустно от того, что ты выбрал стать...таким. Прощай, <CHARNAME>.~ */
  IF ~~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXIT
  IF ~  IsValidForPartyDialogue("Khalid")
~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXTERN ~BDKHALIJ~ 97
END

IF ~~ THEN BEGIN 3 // from: 1.2
  SAY #60637 /* ~Ты ответил. Надеюсь, ты счастлив от этого. Прощай, <CHARNAME>.~ */
  IF ~~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXIT
  IF ~  IsValidForPartyDialogue("Khalid")
~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXTERN ~BDKHALIJ~ 97
END

IF ~~ THEN BEGIN 4 // from: 1.1
  SAY #60639 /* ~Та, кто знает разницу между добром и злом. Та, кто знает, с какой стороны этой линии идти и когда. Ты стремглав летишь к своей погибели. И меня не будет там, когда ты встретишься с ней.~ */
  IF ~~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXIT
  IF ~  IsValidForPartyDialogue("Khalid")
~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXTERN ~BDKHALIJ~ 97
END

IF ~~ THEN BEGIN 5 // from: 1.3
  SAY #60640 /* ~Ты стремглав летишь к своей погибели. Возможно, я не смогу спасти тебя, и я не хочу быть там, когда ты упадёшь. Прощай.~ */
  IF ~~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXIT
  IF ~  IsValidForPartyDialogue("Khalid")
~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXTERN ~BDKHALIJ~ 97
END

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
GlobalGT("bd_joined","locals",0)
~ THEN BEGIN 6 // from:
  SAY #66313 /* ~Ты хочешь, чтобы я ушла? Верно?~ */
  IF ~  IsValidForPartyDialogue("khalid")
OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("jaheira")
~ THEN REPLY #66314 /* ~Да. Отправляйся ко входу в склеп и жди меня там.~ */ DO ~SetGlobal("bd_npc_camp","locals",1)
~ EXTERN ~BDKHALIJ~ 0
  IF ~  !IsValidForPartyDialogue("khalid")
OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("jaheira")
~ THEN REPLY #66314 /* ~Да. Отправляйся ко входу в склеп и жди меня там.~ */ DO ~SetGlobal("bd_npc_camp","locals",1)
~ GOTO 8
  IF ~  IsValidForPartyDialogue("khalid")
~ THEN REPLY #66315 /* ~Оставайся здесь. Я вернусь к тебе со временем.~ */ EXTERN ~BDKHALIJ~ 0
  IF ~  !IsValidForPartyDialogue("khalid")
~ THEN REPLY #66315 /* ~Оставайся здесь. Я вернусь к тебе со временем.~ */ GOTO 8
  IF ~~ THEN REPLY #66316 /* ~Пока нет, но это может измениться в любой момент. Будь готова.~ */ GOTO 9
END

IF ~~ THEN BEGIN 7 // from:
  SAY #66318 /* ~Не волнуйся, Кхалид. Мне не нравится быть отделенной от тебя так же сильно, как и тебе, но я уверена, что <CHARNAME> скоро увидит нас воссоединенными. До тех пор я буду ждать, как он просил.~ */
  IF ~~ THEN EXTERN ~BDKHALIJ~ 1
END

IF ~~ THEN BEGIN 8 // from: 6.1 6.3
  SAY #66320 /* ~Ты слишком быстро сбрасываешь со счетов мой вклад в эти усилия, <CHARNAME>. Но я сделаю, как ты просишь.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 6.4
  SAY #66321 /* ~Я всегда такой.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
  IF ~  IsValidForPartyDialogue("khalid")
~ THEN EXTERN ~BDKHALIJ~ 2
END

IF ~  GlobalGT("bd_joined","locals",0)
~ THEN BEGIN 10 // from:
  SAY #57088 /* ~Ты хочешь, чтобы я ушла от тебя?~ */
  IF ~  !IsValidForPartyDialogue("khalid")
GlobalGT("bd_npc_camp_chapter","global",1)
GlobalLT("bd_npc_camp_chapter","global",5)
OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("jaheira")
~ THEN REPLY #57089 /* ~Да. Нужно, чтобы ты временно вернулась в лагерь. ~ */ DO ~SetGlobal("bd_npc_camp","locals",1)
~ GOTO 13
  IF ~  IsValidForPartyDialogue("khalid")
GlobalGT("bd_npc_camp_chapter","global",1)
GlobalLT("bd_npc_camp_chapter","global",5)
OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("jaheira")
~ THEN REPLY #57089 /* ~Да. Нужно, чтобы ты временно вернулась в лагерь. ~ */ EXTERN ~BDKHALIJ~ 3
  IF ~  !IsValidForPartyDialogue("khalid")
OR(2)
AreaCheck("bd0120")
AreaCheck("bd0130")
~ THEN REPLY #64976 /* ~Да. Будет лучше, если ты покинешь это место сейчас.~ */ GOTO 15
  IF ~  IsValidForPartyDialogue("khalid")
OR(2)
AreaCheck("bd0120")
AreaCheck("bd0130")
~ THEN REPLY #64976 /* ~Да. Будет лучше, если ты покинешь это место сейчас.~ */ GOTO 17
  IF ~  !IsValidForPartyDialogue("khalid")
~ THEN REPLY #57090 /* ~Оставайся тут и жди моего возвращения.~ */ GOTO 15
  IF ~  IsValidForPartyDialogue("khalid")
~ THEN REPLY #57090 /* ~Оставайся тут и жди моего возвращения.~ */ EXTERN ~BDKHALIJ~ 4
  IF ~~ THEN REPLY #57091 /* ~Нет. Ты мне нужна.~ */ GOTO 18
END

IF ~~ THEN BEGIN 11 // from:
  SAY #57092 /* ~Я х-хочу пойти с тобой, любовь моя. Было бы п-прекрасно провести хоть немного, хоть чуточку времени н-наедине.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0 14.0
  SAY #57093 /* ~После случившегося в Бриджфорте, я больше никогда с тебя глаз не спущу. Ну что скажешь, <CHARNAME>? Ты не против если Кхалид будет со мной, или же он тебе нужен?~ */
  IF ~~ THEN REPLY #57094 /* ~Мне нужен Кхалид. Но если вы двое не можете отлипнуть друг от друга, тогда, полагаю ты тоже можешь остаться со мной.~ */ GOTO 19
  IF ~~ THEN REPLY #57095 /* ~Вы оба, возвращайтесь назад в лагерь.~ */ DO ~ActionOverride("khalid",SetGlobal("bd_npc_camp","locals",1))
SetGlobal("bd_npc_camp","locals",1)
~ GOTO 20
  IF ~~ THEN REPLY #57096 /* ~Пусть Кхалид остаётся с тобой. До встречи.~ */ GOTO 20
END

IF ~~ THEN BEGIN 13 // from: 10.0
  SAY #57097 /* ~Отлично. Там и увидимся.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~~ THEN BEGIN 14 // from:
  SAY #57098 /* ~Я останусь и с-составлю тебе к-компанию. Мы прекрасно проведём в-в-время наедине.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 15 // from: 10.2 10.4
  SAY #57099 /* ~Если тебе этого хочется, значит прощаемся. До встречи.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~~ THEN BEGIN 16 // from:
  SAY #57099 /* ~Если тебе этого хочется, значит прощаемся. До встречи.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 10.3
  SAY #57100 /* ~А что насчёт Кхалида?~ */
  IF ~~ THEN REPLY #64977 /* ~Мне нужен Кхалид. Если вы двое не можете расстаться, я думаю, вы оба остаётесь со мной.~ */ GOTO 19
  IF ~~ THEN REPLY #64978 /* ~Вы оба можете идти.~ */ GOTO 21
  IF ~~ THEN REPLY #64979 /* ~Кхалид может остаться с тобой здесь. Увидимся позже.~ */ GOTO 20
END

IF ~~ THEN BEGIN 18 // from: 10.6
  SAY #57101 /* ~Кажется возникло недопонимание. Прошу прощения.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 19 // from: 12.0 17.0
  SAY #57102 /* ~Наверное, нам придётся отложить наше уединённое времяпрепровождение, муж. Ох, не дуйся... я сделаю так, что ты не пожалеешь об этом ожидании. ~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 20 // from: 12.1 12.2 17.2
  SAY #57103 /* ~Как пожелаешь.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
ActionOverride("khalid",SetGlobal("bd_joined","locals",0))
ActionOverride("khalid",ChangeAIScript("bdparty",DEFAULT))
ActionOverride("khalid",JumpToObject("jaheira"))
ActionOverride("khalid",DestroyAllFragileEquipment(ADAMANTINE))
ActionOverride("khalid",LeaveParty())
~ EXIT
END

IF ~~ THEN BEGIN 21 // from: 17.1
  SAY #57103 /* ~Как пожелаешь.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
ActionOverride("khalid",SetGlobal("bd_joined","locals",0))
ActionOverride("khalid",ChangeAIScript("",DEFAULT))
ActionOverride("khalid",JumpToObject("jaheira"))
ActionOverride("khalid",DestroyAllFragileEquipment(ADAMANTINE))
ActionOverride("khalid",LeaveParty())
ActionOverride("khalid",EscapeArea())
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 22 // from:
  SAY #65647 /* ~Это лучше, чем то, как некоторые тебя не так давно называли. На радостях победы многие отставили в сторону то, что произошло на Боарескирском мосту. Но скоро тебя придётся объяснять появление плачущего черепа.~ */
  IF ~~ THEN EXTERN ~BDRAYPHU~ 1
  IF ~  !Dead("khalid")
!InParty("khalid")
Range("khalid",30)
~ THEN EXTERN ~BDKHALID~ 19
END

IF ~  AreaCheck("bd4300")
GlobalGT("bd_plot","global",585)
~ THEN BEGIN 23 // from:
  SAY #65654 /* ~Сначала Саревок, теперь Каэлар Аргент. Не думай, что твои действия остались незамеченными или недооцененными.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 24 // from:
  SAY #42314 /* ~Придержи коней, Вогильн! У них цвета не освободителей.~ */
  IF ~~ THEN EXTERN ~BDVOGHIL~ 10
END

IF ~  Global("bd_jaheira_join","global",0)
GlobalLT("bd_plot","global",240)
AreaCheck("bd7100")
~ THEN BEGIN 25 // from:
  SAY #42319 /* ~<CHARNAME>? Ты же был<PRO_HIMHER> во Вратах Балдура. Что ты делаешь здесь?~ */
  IF ~~ THEN REPLY #42320 /* ~Направляюсь в Драконье Копье, чтобы сразиться с Каэлар и ее крестовым походом. А ты?~ */ DO ~SetGlobal("bd_jaheira_join","global",1)
SetGlobal("bd_pc_remembers_jaheira","global",1)
~ GOTO 27
  IF ~~ THEN REPLY #42321 /* ~Как ты оказалась тут без Кхалида?~ */ DO ~SetGlobal("bd_jaheira_join","global",1)
SetGlobal("bd_pc_remembers_jaheira","global",1)
~ GOTO 27
END

IF ~~ THEN BEGIN 26 // from:
  SAY #65486 /* ~Джахейра, друг твоего приемного отца Горайона. Он велел мне и моему мужу Кхалиду присматривать за тобой. Я хорошо знаю твою историю.~ */
  IF ~~ THEN GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 25.0 25.1 26.0 42.0
  SAY #42323 /* ~Когда ты покончил<PRO_HIMHER> с железным кризисом, Кхалид и я решили отправиться в Бриджфорт в надежде на приятный отдых от Врат Балдура. Так и было до тех пор, пока освободительный поход не захватил Мост Боарескира. Я оказалась в ловушке за пределами Бриджфорта, а Кхалид внутри.~ */
  IF ~~ THEN REPLY #42324 /* ~Присоединяйся ко мне, Джахейра. Вместе мы освободим Бриджфорт и воссоединим тебя с твоим мужем.~ */ GOTO 29
  IF ~~ THEN REPLY #42325 /* ~Значит ты и те, кто с тобой, противостоите крестовому походу? Не похоже на честный бой.~ */ GOTO 28
  IF ~~ THEN REPLY #42326 /* ~Пока вы не показали впечатляющих результатов.~ */ GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 27.1 27.2 43.2
  SAY #42327 /* ~Их много. Нас мало.~ */
  IF ~~ THEN REPLY #42329 /* ~По крайне мере, теперь у вас есть пополнение. Присоединяйся ко мне.~ */ GOTO 29
  IF ~~ THEN REPLY #42328 /* ~Тысяча плохо подготовленных освободителей не чета мне... и сопровождающим меня войскам. У нас лагерь к юго-западу отсюда, приходи туда и жди моего возвращения.~ */ GOTO 36
  IF ~~ THEN REPLY #42330 /* ~Я прорежу строи освободительного похода. Отправляйся на юго-запад в лагерь Пламенного Кулака. Встретимся там.~ */ GOTO 36
END

IF ~~ THEN BEGIN 29 // from: 27.0 28.0 43.0
  SAY #64014 /* ~Вместе мы сильнее, чем порознь. Я присоединюсь к тебе.~ */
  IF ~~ THEN GOTO 30
  IF ~  IsValidForPartyDialogue("Safana")
Gender(Player1,MALE)
~ THEN EXTERN ~BDSAFANJ~ 50
END

IF ~~ THEN BEGIN 30 // from: 29.0 44.0
  SAY #64015 /* ~Есть другой путь путь в форт. Магический круг может телепортировать что-то не очень большое из форта. Если мы найдём Охранный камень его активации, мы могли бы использовать этот круг, чтобы также попасть в Бриджфорт.~ */
  IF ~~ THEN GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 30.0
  SAY #64676 /* ~Вскоре после наступления Освободительного похода, Охранный камень исчез в воцарившемся в форте хаосе. Я заметила женщину в пурпурной мантии рядом с тем местом, откуда исчез камень - вероятно, жрицу Цирика.~ */
  IF ~~ THEN DO ~AddJournalEntry(64980,QUEST)
SetGlobal("bd_bf_wardstone_plot","global",1)
~ GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 31.0
  SAY #64016 /* ~В этом районе находится разрушенный храм Баала, который, по слухам, был превращён в место поклонения Цирику. Я хотела бы найти его и посмотреть, есть ли там какие-нибудь следы жрецов безумного бога и этого Охранного камня. Это самая слабая из надежд, но надежда всё-таки ЕСТЬ.~ */
  IF ~~ THEN EXTERN ~BDVOGHIL~ 11
END

IF ~~ THEN BEGIN 33 // from:
  SAY #58362 /* ~Ты должен пойти с ним, Вогильн. Пожалуйста. Я настаиваю.~ */
  IF ~~ THEN EXTERN ~BDVOGHIL~ 15
END

IF ~~ THEN BEGIN 34 // from:
  SAY #42337 /* ~Прости меня, <CHARNAME>. Это Вогильн из Лускана. Немного наглый, но достойный боец. Нас бы захватили освободители, если бы не он.~ */
  IF ~~ THEN REPLY #42338 /* ~Пошли со мной, Вогильн. Любой друг Джахейры — мой друг.~ */ GOTO 35
  IF ~~ THEN REPLY #42339 /* ~Он и другие твои последователи найдут убежище в лагере на юго-западе отсюда.~ */ EXTERN ~BDVOGHIL~ 17
  IF ~~ THEN REPLY #58363 /* ~Мне не помешает лишний меч. Ты окажешь мне честь присоединиться ко мне, Вогильн?~ */ EXTERN ~BDVOGHIL~ 13
END

IF ~~ THEN BEGIN 35 // from: 34.0
  SAY #42341 /* ~Я бы не назвала его другом, но от него будет польза.~ */
  IF ~~ THEN EXTERN ~BDVOGHIL~ 13
END

IF ~~ THEN BEGIN 36 // from: 28.1 28.2
  SAY #42344 /* ~Прежде чем ты забредешь слишком далеко, знай, что крестовый поход удерживает Мост Боарескира и тебе не позволят войти в Бриджфорт, по крайне мере, не через главные врата. Но возможно найдется другой путь...~ */
  IF ~~ THEN GOTO 37
END

IF ~~ THEN BEGIN 37 // from: 36.0
  SAY #64017 /* ~Рядом с фортом есть магический круг, который может телепортировать людей внутрь. Кажется, никто не знает, кто его создал и зачем. Если бы у нас был Охранный камень, мы могли бы проникнуть в Бриджфорт.~ */
  IF ~~ THEN GOTO 38
END

IF ~~ THEN BEGIN 38 // from: 37.0
  SAY #64677 /* ~Вскоре после прибытия Освободительного похода камень исчез. Он был у одного из наших во время отступления в форт, но тот человек был убит, а Охранный камень взят. Я видела рядом женщину в пурпурной мантии, возможно, жрицу Цирика.~ */
  IF ~~ THEN DO ~AddJournalEntry(64980,QUEST)
SetGlobal("bd_bf_wardstone_plot","global",1)
~ GOTO 39
END

IF ~~ THEN BEGIN 39 // from: 38.0
  SAY #64018 /* ~Недалеко отсюда находится разрушенный храм Баала. Если жрица, забравшая охранный камень, осталась в этом районе, она обязательно будет там, освящать заново место величайшей жертвы своего бога.~ */
  IF ~~ THEN GOTO 40
END

IF ~~ THEN BEGIN 40 // from: 39.0
  SAY #64019 /* ~Теперь я попрощаюсь с тобой - пойду искать этот лагерь Пламенного Кулака.~ */
  IF ~~ THEN EXTERN ~BDVOGHIL~ 14
END

IF ~~ THEN BEGIN 41 // from:
  SAY #64020 /* ~Прости, <CHARNAME>. Это мой... компаньон, Вогильн из Лускана. Немного... наглый, но сильный боец. Нас бы давно захватили освободители, если бы не он.~ */
  IF ~~ THEN REPLY #64021 /* ~Я всегда рад новым союзникам. Присоединяйся ко мне, Вогильн.~ */ EXTERN ~BDVOGHIL~ 12
  IF ~~ THEN REPLY #64022 /* ~Сопроводи Джахейру в лагерь, Вогильн. Там ты найдешь и гостеприимство, и вино.~ */ EXTERN ~BDVOGHIL~ 16
  IF ~~ THEN REPLY #64023 /* ~Мне не нужны помощники. Уходи.~ */ EXTERN ~BDVOGHIL~ 16
END

IF ~~ THEN BEGIN 42 // from:
  SAY #58706 /* ~Я хорошо тебя знаю, дитя Кендлкипа, подопечный Горайона. Он велел мне и моему мужу присматривать за тобой. Я Джахейра.~ */
  IF ~~ THEN REPLY #58707 /* ~Прости меня. В пылу момента я тебя не узнал.~ */ GOTO 27
  IF ~~ THEN REPLY #58708 /* ~Джахейра, да - Горайон говорил о тебе. Что привело тебя сюда?~ */ GOTO 43
END

IF ~~ THEN BEGIN 43 // from: 42.1
  SAY #42347 /* ~Я посещала Бриджфорт с моим мужем, Кхалидом, когда напали освободители. Он застрял внутри, а я снаружи. Все последние недели я искала способ вернуться.~ */
  IF ~~ THEN REPLY #42348 /* ~Присоединяйся ко мне, Джахейра. Вместе мы освободим Бриджфорт и воссоединим тебя с Кхалидом.~ */ GOTO 29
  IF ~~ THEN REPLY #42349 /* ~Подкрепление прибыло. Пламенный Кулак разбил лагерь внизу по дороге... присоединяйтесь к ним. Когда я вернусь, мы можем поговорить.~ */ EXTERN ~BDVOGHIL~ 14
  IF ~~ THEN REPLY #42350 /* ~Безрезультатно, я так понимаю?~ */ GOTO 28
END

IF ~~ THEN BEGIN 44 // from:
  SAY #42365 /* ~Похоже ты давно не смотрелась в зеркало, иначе бы держала язык за зубами.~ */
  IF ~~ THEN GOTO 30
END

IF ~~ THEN BEGIN 45 // from:
  SAY #42375 /* ~Ты так легко не избавишься от меня, Кхалид.~ */
  IF ~~ THEN EXTERN ~BDKHALIJ~ 17
END

IF ~~ THEN BEGIN 46 // from:
  SAY #42387 /* ~Береги себя, <CHARNAME>. Мы скоро снова поговорим, уверена в этом.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 47 // from:
  SAY #42389 /* ~Отлично. Значит, всё решено.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~  !Dead("khalid")
Global("BD_SDD223","GLOBAL",6)
GlobalLT("chapter","global",13)
~ THEN BEGIN 48 // from:
  SAY #50790 /* ~Кхалид только что дал мне это ожерелье. «Подарок на годовщину», он назвал его. Он тратит время на бессмысленные украшения посреди всего этого хаоса.~ */
  IF ~~ THEN REPLY #50791 /* ~Тебе оно не нравится?~ */ GOTO 49
  IF ~~ THEN REPLY #50792 /* ~Усилия, возможно, были непродуманными, но чувства достойны восхищения, верно?~ */ GOTO 49
  IF ~~ THEN REPLY #50793 /* ~Согласен. Это было непрактично с его стороны.~ */ GOTO 49
END

IF ~~ THEN BEGIN 49 // from: 48.0 48.1 48.2
  SAY #50794 /* ~Мне НРАВИТСЯ. Независимо от того, что произойдёт в нашей жизни, я знаю, что Кхалид всегда думает обо мне. Слова не всегда даются ему легко. Вот таким образом он показывает, что ему не все равно. Мне действительно повезло, что он есть в моей жизни.~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD223","GLOBAL",7)
GiveItemCreate("bdamul12",Myself,1,0,0)
~ SOLVED_JOURNAL #58558 /* ~Подарок на годовщину

Я помог Кхалиду с его просьбой.

Даже проведя много времени вместе, даже во время войны, Кхалид и Джахейра всё ещё находят способы показать свою любовь друг к другу. Кхалид правильно поступает. Не нужно ждать, чтобы сказать людям, что мы их любим, как мы к ним относимся. Кто знает, когда будет слишком поздно?~ */ EXIT
END

IF ~~ THEN BEGIN 50 // from:
  SAY #39715 /* ~То, что сообщил наёмник Имоен — правда. Пока что тебе удалось избежать правосудия Кулака и Сильвершилда. Я обещал Гориону следить за тобой и защищать тебя, однако твои действия заставляют меня задуматься над этим обещанием.~ */
  IF ~~ THEN EXTERN ~BDIMOEN~ 100
  IF ~  !Dead("KHALID")
InMyArea("KHALID")
!InParty("KHALID")
~ THEN EXTERN ~BDKHALID~ 104
END

IF ~~ THEN BEGIN 51 // from:
  SAY #69874 /* ~Эти подлецы обидели тебя, <CHARNAME>, но ты не один. Не позволяйте отчаянию взять над собой верх. По крайней мере у тебя есть свобода, а с ней и надежда.~ */
  IF ~~ THEN EXTERN ~BDIMOEN~ 101
  IF ~  !Dead("KHALID")
InMyArea("KHALID")
!InParty("KHALID")
~ THEN EXTERN ~BDKHALID~ 105
END

IF ~~ THEN BEGIN 52 // from:
  SAY #39731 /* ~Не нужно принижать усилия, которые Имоен потратила на тебя.~ */
  IF ~~ THEN EXTERN ~BDIMOEN~ 107
END

IF ~~ THEN BEGIN 53 // from:
  SAY #39739 /* ~Кто-то играет с нами в игры.~ */
  IF ~~ THEN EXTERN ~BDIMOEN~ 108
  IF ~  !Dead("KHALID")
InMyArea("KHALID")
!InParty("KHALID")
~ THEN EXTERN ~BDKHALID~ 106
END

IF ~~ THEN BEGIN 54 // from:
  SAY #68990 /* ~Тебя обвиняют в чудовищном преступлении, но я не могу в глубине души поверить, что подопечный Горайона не желает раскаиваться. Я обещала ему, что буду охранять тебя, и я выполню эту клятву.~ */
  IF ~~ THEN EXTERN ~BDIMOEN~ 119
  IF ~  !Dead("KHALID")
InMyArea("KHALID")
!InParty("KHALID")
~ THEN EXTERN ~BDKHALID~ 107
END

IF ~~ THEN BEGIN 55 // from:
  SAY #39746 /* ~То, что сообщил наёмник Имоен — правда. Пока что тебе удалось избежать правосудия Кулака и Сильвершилда. Я обещал Гориону следить за тобой и защищать тебя, однако твои действия заставляют меня задуматься над этим обещанием.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXTERN ~BDIMOEN~ 121
  IF ~  !Dead("KHALID")
InMyArea("KHALID")
!InParty("KHALID")
~ THEN DO ~JoinParty()
~ EXTERN ~BDKHALID~ 110
END

IF ~~ THEN BEGIN 56 // from:
  SAY #39776 /* ~Кто-то играет с нами.~ */
  IF ~~ THEN EXTERN ~BDIMOEN~ 127
  IF ~  !Dead("KHALID")
InMyArea("KHALID")
!InParty("KHALID")
~ THEN EXTERN ~BDKHALID~ 111
END

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
Global("bd_joined","locals",0)
~ THEN BEGIN 57 // from:
  SAY #66323 /* ~Да, что я могу для тебя сделать?~ */
  IF ~~ THEN REPLY #66324 /* ~Мне нужна твоя помощь, Джахейра. Пойдём со мной.~ */ DO ~JoinParty()
~ GOTO 58
  IF ~~ THEN REPLY #66325 /* ~Оставайся здесь. Я вернусь за тобой, если ты мне понадобишься.~ */ GOTO 58
  IF ~~ THEN REPLY #66326 /* ~Просто проверяю тебя. Я найду тебя, если мне понадобятся твои таланты.~ */ GOTO 58
END

IF ~~ THEN BEGIN 58 // from: 57.0 57.1 57.2
  SAY #66327 /* ~Очень хорошо.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_joined","locals",0)
Global("bd_mdd205a","global",0)
GlobalGT("chapter","global",8)
GlobalLT("chapter","global",11)
Gender(Player1,FEMALE)
~ THEN BEGIN 59 // from:
  SAY #68347 /* ~Тебя не должно быть здесь, <CHARNAME>. Герой Врат Балдура не должен так безрассудно рисковать собой.~ */
  IF ~~ THEN REPLY #68348 /* ~Риск неизбежен, но он был бы уменьшен, если бы ты был на моей стороне.~ */ DO ~SetGlobal("bd_mdd205a","global",1)
~ GOTO 61
  IF ~~ THEN REPLY #68349 /* ~В сложившихся обстоятельствах бездействие было бы глупостью.~ */ DO ~SetGlobal("bd_mdd205a","global",1)
~ GOTO 85
  IF ~~ THEN REPLY #68350 /* ~Я делал вещи и порискованнее. Расскажи мне все, что знаешь о Каэлар.~ */ DO ~SetGlobal("bd_mdd205a","global",1)
~ GOTO 67
  IF ~~ THEN REPLY #68351 /* ~Ты прав. Я должен встретиться с Каэлар.~ */ DO ~SetGlobal("bd_mdd205a","global",1)
~ GOTO 74
  IF ~~ THEN REPLY #68352 /* ~Не могу не согласиться. Но что сделано, то сделано.~ */ DO ~SetGlobal("bd_mdd205a","global",1)
~ GOTO 85
END

IF ~  Global("bd_joined","locals",0)
Global("bd_mdd205a","global",0)
GlobalGT("chapter","global",8)
GlobalLT("chapter","global",11)
Gender(Player1,MALE)
~ THEN BEGIN 60 // from:
  SAY #44300 /* ~Ты не должен быть здесь, <CHARNAME>. Герой Врат Балдура не должен рисковать собой так необдуманно.~ */
  IF ~~ THEN REPLY #68348 /* ~Риск неизбежен, но он был бы уменьшен, если бы ты был на моей стороне.~ */ DO ~SetGlobal("bd_mdd205a","global",1)
~ GOTO 61
  IF ~~ THEN REPLY #68349 /* ~В сложившихся обстоятельствах бездействие было бы глупостью.~ */ DO ~SetGlobal("bd_mdd205a","global",1)
~ GOTO 85
  IF ~~ THEN REPLY #68350 /* ~Я делал вещи и порискованнее. Расскажи мне все, что знаешь о Каэлар.~ */ DO ~SetGlobal("bd_mdd205a","global",1)
~ GOTO 67
  IF ~~ THEN REPLY #68351 /* ~Ты прав. Я должен встретиться с Каэлар.~ */ DO ~SetGlobal("bd_mdd205a","global",1)
~ GOTO 74
  IF ~~ THEN REPLY #68352 /* ~Не могу не согласиться. Но что сделано, то сделано.~ */ DO ~SetGlobal("bd_mdd205a","global",1)
~ GOTO 85
END

IF ~~ THEN BEGIN 61 // from: 59.0 60.0 65.0 73.0
  SAY #68353 /* ~Тогда, если вы того пожелаете, я присоединюсь к вам. ~ */
  IF ~~ THEN REPLY #68354 /* ~Хорошо. Теперь давайте поговорим о чём-нибудь другом, кроме опасности, с которой я сталкиваюсь - а ещё лучше, давай прекратим говорить.~ */ GOTO 63
  IF ~~ THEN REPLY #68355 /* ~Да. Теперь расскажи мне всё, что ты знаешь о Каэлар Аргент.~ */ GOTO 67
  IF ~~ THEN REPLY #68356 /* ~Я буду иметь это в виду. Нона настоящий момент я справлюсь без тебя~ */ GOTO 64
END

IF ~~ THEN BEGIN 62 // from: 73.1 73.2
  SAY #68357 /* ~Мудрые слушают мудрых, но я оставлю свою мудрость при себе... пока.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 63 // from: 61.0
  SAY #68357 /* ~Мудрые слушают мудрых, но я оставлю свою мудрость при себе... пока.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 64 // from: 61.2
  SAY #68358 /* ~Ты можешь вести лошадь в воду... Если ... КОГДА ты передумаешь, я буду здесь.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 65 // from:
  SAY #68359 /* ~Тебя не должно здесь быть, <CHARNAME>. Горайон хотел, чтобы я обеспечил твою безопасность.~ */
  IF ~~ THEN REPLY #68360 /* ~Риск неизбежен, но он был бы меньше, если бы ты присоединился ко мне.~ */ GOTO 61
  IF ~~ THEN REPLY #68361 /* ~По правде говоря, я не хочу быть здесь. И я определенно не хочу говорить о Горайоне.~ */ GOTO 66
  IF ~~ THEN REPLY #68362 /* ~Я делал вещи и порискованнее. Расскажи, что ты знаешь о Каэлар.~ */ GOTO 67
  IF ~~ THEN REPLY #68363 /* ~Я в порядке. Здесь так же безопасно, как и везде в наши дни.~ */ GOTO 75
  IF ~~ THEN REPLY #68364 /* ~Ты хреново делаешь работу. Люди Каэлар напали на меня и Имоен в Дворце Герцогов.~ */ GOTO 71
END

IF ~~ THEN BEGIN 66 // from: 65.1
  SAY #68365 /* ~Как пожелаешь.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 67 // from: 59.2 60.2 61.1 65.2
  SAY #68366 /* ~Она сбивает с толку. Некоторые из моих... друзья... обеспокоены её действиями. Кажется, они не поддаются никакой логике.~ */
  IF ~~ THEN GOTO 69
END

IF ~~ THEN BEGIN 68 // from:
  SAY #68367 /* ~Некоторые из наших ... друзей... обеспокоены Каэлар. Ее действия нелогичны.~ */
  IF ~~ THEN GOTO 69
END

IF ~~ THEN BEGIN 69 // from: 67.0 68.0
  SAY #68368 /* ~Она аасимар, из рода Аргентов, благородной и достойной семьи по любому признаку, который я знаю. Как она могла пасть так низко?~ */
  IF ~~ THEN REPLY #68369 /* ~Возможно, ей манипулируют?~ */ GOTO 77
  IF ~~ THEN REPLY #68370 /* ~Возможно, она споткнулась об один из трупов, которые оставила после себя.~ */ GOTO 70
  IF ~~ THEN REPLY #68371 /* ~Она падёт ещё сильнее, прежде чем это закончится.~ */ GOTO 70
END

IF ~~ THEN BEGIN 70 // from: 69.1 69.2 72.0
  SAY #68372 /* ~Она должна была стать доброй силой в этом мире. Что бы ни случилось—и что бы не случалось сейчас—это трагедия.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 71 // from: 65.4
  SAY #68373 /* ~Действительно? Может быть здесь небезопасно для тебя.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 72 // from: 74.0 85.0
  SAY #68374 /* ~Она аасимар, святой воин из рода Аргентов. Сила, с которой нужно считаться при любых обстоятельствах.~ */
  IF ~~ THEN GOTO 70
END

IF ~~ THEN BEGIN 73 // from: 75.0 81.0 82.0 84.0
  SAY #68375 /* ~Останься со мной. Я постараюсь выполнить своё обещание Горайону. Его смерть всё ещё лежит тяжестью на моей душе. Не хочу, чтобы на неё легла ещё и твоя.~ */
  IF ~~ THEN REPLY #68376 /* ~Я ценю твое предложение, Джахейра. Более того, я принимаю его.~ */ GOTO 61
  IF ~~ THEN REPLY #68377 /* ~Я не могу обещать этого, и не хочу принести тебе ещё больше горя. Лучше нам сохранять дистанцию, по крайней мере пока.~ */ GOTO 62
  IF ~~ THEN REPLY #68378 /* ~Моя смерть, как и моя жизнь - это не твоё дело. Проваливай.~ */ GOTO 62
END

IF ~~ THEN BEGIN 74 // from: 59.3 60.3
  SAY #68379 /* ~Не стоит её недооценивать.~ */
  IF ~~ THEN GOTO 72
END

IF ~~ THEN BEGIN 75 // from: 65.3
  SAY #68380 /* ~Когда это ты стал таким циником?~ */
  IF ~~ THEN REPLY #68381 /* ~Когда Саревок убил Горайона и оставил Имоен и меня выживать самим.~ */ GOTO 73
  IF ~~ THEN REPLY #68382 /* ~Я почти всегда был таким. Ты этого не замечала?~ */ GOTO 76
  IF ~~ THEN REPLY #68383 /* ~Когда я открыл глаза и увидел мир таким, какой он есть, а не таким, каким я хотел бы его видеть.~ */ GOTO 76
END

IF ~~ THEN BEGIN 76 // from: 75.1 75.2
  SAY #68384 /* ~Ты расстраиваешь меня, <CHARNAME>. Даже в самые тёмные времена мы должны держаться за свет и защищать его.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 77 // from: 69.0
  SAY #68385 /* ~Возможно. Некоторые полагают, что Поход в той же степени детище Хефернаана, как и Каэлар.~ */
  IF ~~ THEN REPLY #68386 /* ~Что ты знаешь об этом Хефернаане?~ */ GOTO 78
  IF ~~ THEN REPLY #68387 /* ~Думаю, она из своенравных. Мне трудно поверить, что кто-то может заставить ее делать то, чего она не хочет.~ */ GOTO 83
  IF ~~ THEN REPLY #68388 /* ~Кто несет ответственность - определит история. Важно, что это поскорее закончилось, и желательно от моей руки.~ */ GOTO 84
END

IF ~~ THEN BEGIN 78 // from: 77.0
  SAY #68389 /* ~Очень мало. Необходимость разузнать о нем была одной из причин, по которой мы с Кхалидом были посланы - хм, избраны прибыть сюда.~ */
  IF ~~ THEN GOTO 79
END

IF ~~ THEN BEGIN 79 // from: 78.0
  SAY #68390 /* ~Он из Достопочтенных Братьев - кто-то вроде монаха, но утверждающий, что служит всем богам, а не одному. Судя по всему, он самый доверенный советник Каэлар. Кроме этого, мы ничего не знаем.~ */
  IF ~~ THEN REPLY #68391 /* ~Пока нет. Возможно этот Достопочтенный Брат Хефернаан ответит на наши вопросы о Каэлар.~ */ GOTO 80
  IF ~~ THEN REPLY #68392 /* ~Слишком много вопросов и слишком много трупов. Каковы бы ни были ответы, Каэлар нужно остановить.~ */ GOTO 82
  IF ~~ THEN REPLY #68393 /* ~Мы заем что Хефернаан, Каэлар и прочие, кто выступит против нас, падут. Для меня этого достаточно.~ */ GOTO 81
END

IF ~~ THEN BEGIN 80 // from: 79.0
  SAY #68394 /* ~Возможно. Но добраться до него ничуть не легче, чем до неё.~ */
  IF ~~ THEN REPLY #68395 /* ~Наше цель - Каэлар. Хорошо, если мы доберемся до Хефернаана, но сосредоточиться мы должны на Сияющей Леди.~ */ GOTO 82
  IF ~~ THEN REPLY #68396 /* ~Я желал вещи посложнее.~ */ GOTO 81
  IF ~~ THEN REPLY #68397 /* ~Не думаю, что добраться до Каэлар будет так сложно. Когда мы встретим ее освободителей, она придёт к нам... и своей судьбе.~ */ GOTO 81
END

IF ~~ THEN BEGIN 81 // from: 79.2 80.1 80.2
  SAY #68398 /* ~В твоих устах это звучит просто. Надеюсь, ты прав.~ */
  IF ~~ THEN GOTO 73
END

IF ~~ THEN BEGIN 82 // from: 79.1 80.0
  SAY #68399 /* ~Согласна.~ */
  IF ~~ THEN GOTO 73
END

IF ~~ THEN BEGIN 83 // from: 77.1
  SAY #68400 /* ~Не силой возможно, но есть и другие способы влиять на людей.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 84 // from: 77.2
  SAY #68401 /* ~Ты слишком жаждешь битвы, <CHARNAME>. Продолжай, и когда-нибудь плата настигнет тебя - или тех, кто тебе небезразличен.~ */
  IF ~~ THEN GOTO 73
END

IF ~~ THEN BEGIN 85 // from: 59.1 59.4 60.1 60.4
  SAY #68402 /* ~Не желай предстоящей битвы, <CHARNAME>. Каэлар - сила, с которой нужно считаться.~ */
  IF ~~ THEN GOTO 72
END

IF ~  Global("bd_joined","locals",0)
~ THEN BEGIN 86 // from:
  SAY #57073 /* ~Хочешь что-то сказать мне?~ */
  IF ~  OR(3)
!See("khalid")
InParty("khalid")
Dead("khalid")
~ THEN REPLY #57074 /* ~Да, но не здесь и не сейчас. Не хочешь ли ты присоединиться ко мне?~ */ GOTO 87
  IF ~  See("khalid")
!InParty("khalid")
!Dead("khalid")
~ THEN REPLY #57074 /* ~Да, но не здесь и не сейчас. Не хочешь ли ты присоединиться ко мне?~ */ EXTERN ~BDKHALID~ 112
  IF ~  OR(3)
!See("khalid")
InParty("khalid")
Dead("khalid")
~ THEN REPLY #57075 /* ~Я хочу, чтобы в предстоящих мне испытаниях ты была рядом.~ */ GOTO 90
  IF ~  See("khalid")
!InParty("khalid")
!Dead("khalid")
~ THEN REPLY #57075 /* ~Я хочу, чтобы в предстоящих мне испытаниях ты была рядом.~ */ EXTERN ~BDKHALID~ 112
  IF ~  !Dead("khalid")
~ THEN REPLY #57076 /* ~Ну да, но из уважения к твоему мужу, не буду.~ */ GOTO 92
  IF ~  Dead("khalid")
~ THEN REPLY #57077 /* ~Сказал бы, но из уважения к памяти твоего мужа, не буду.~ */ GOTO 92
  IF ~~ THEN REPLY #57078 /* ~Ничего из того, что тебе хотелось бы услышать.~ */ GOTO 89
END

IF ~~ THEN BEGIN 87 // from: 86.0
  SAY #57079 /* ~Ты СПРАШИВАЕШЬ меня, не присоединюсь ли я к тебе?~ */
  IF ~~ THEN REPLY #57080 /* ~Так и есть.~ */ GOTO 88
  IF ~~ THEN REPLY #57081 /* ~Нет.~ */ GOTO 91
  IF ~~ THEN REPLY #57082 /* ~Боги, нет.~ */ GOTO 91
END

IF ~~ THEN BEGIN 88 // from: 87.0
  SAY #57083 /* ~Я прошу тебя не просто так присоединится ко мне. Нам предстоит столкнутся с тем, с чем мы сможем справится только совместно.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 89 // from: 86.6
  SAY #57084 /* ~Тогда, лучше всего будет вообще ничего не говорить.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 90 // from: 86.2
  SAY #57085 /* ~Ты всегда притягиваешь опасности. Но я всё равно приму твоё предложение.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 91 // from: 87.1 87.2
  SAY #57086 /* ~Значит нам нечего обсуждать, согласен?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 92 // from: 86.4 86.5
  SAY #57087 /* ~Так будет лучше.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 93 // from:
  SAY #64968 /* ~Не будь так не уверен, муж мой. Конечно, он хочет, чтобы мы оба присоединились к нему. Не так ли, <CHARNAME>?~ */
  IF ~~ THEN REPLY #64969 /* ~Конечно, Джахейра. Влюблённая пара никогда не должна расставаться, я бы и пытаться не стал.~ */ EXTERN ~BDKHALID~ 113
  IF ~~ THEN REPLY #64970 /* ~Ну, да. Вы оба можете присоединиться ко мне. Я этого и хотел.~ */ EXTERN ~BDKHALID~ 113
  IF ~~ THEN REPLY #64971 /* ~Если бы я приглашал вас обоих, я бы так и сказал. Мне нужна только ты, Джахейра.~ */ GOTO 95
END

IF ~~ THEN BEGIN 94 // from:
  SAY #64973 /* ~Мы с тобой, <CHARNAME>. Пойдём.~ */
  IF ~~ THEN DO ~ActionOverride("khalid",JoinParty())
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 95 // from: 93.2
  SAY #64974 /* ~Мы не всегда получаем то, что хотим, ваше величество. Я больше ни за что не расстанусь с моей возлюбленной. Если ты передумаешь, ты знаешь, где меня найти.~ */
  IF ~~ THEN EXTERN ~BDKHALID~ 114
END

IF ~~ THEN BEGIN 96 // from:
  SAY #57115 /* ~Твоё воодушевление поражает меня, <CHARNAME>.~ */
  IF ~~ THEN EXTERN ~BDKHALID~ 122
END

IF ~~ THEN BEGIN 97 // from:
  SAY #57117 /* ~«Должна»? Ты переходишь все границы, <CHARNAME>.~ */
  IF ~~ THEN EXTERN ~BDKHALID~ 122
END

IF ~~ THEN BEGIN 98 // from:
  SAY #57119 /* ~Куда пойдёт Кхалид, туда и я. Если это проблема, то только твоя, а не наша.~ */
  IF ~~ THEN EXTERN ~BDKHALID~ 123
END

IF ~~ THEN BEGIN 99 // from:
  SAY #57120 /* ~Как ты посмел оскорбить Кхалида? Ты даже не достоин вычистить его сапоги. Прочь, <CHARNAME>. Не желаю больше иметь с тобой ничего общего. Уходи!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 100 // from:
  SAY #66309 /* ~Тебе было бы лучше держать свой гражданский язык за зубами, <CHARNAME>. У Кхалида добрая душа, которая стерпит твои оскорбления. А у меня нет такой покладистости.~ */
  IF ~~ THEN EXTERN ~BDKHALID~ 116
END
