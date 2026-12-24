// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDSINDRE.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDSINDRE~

IF ~  Global("bd_sindret_plot","bd4000",0)
Global("bd_troll_wrangled","bd4000",0)
!Dead("bdulori")
~ THEN BEGIN 0 // from:
  SAY #49141 /* ~Остерегайся его когтей! Ты же не хочешь быть выпотрошенным?~ [BD49141] */
  IF ~  OR(2)
IsValidForPartyDialogue("BAELOTH")
IsValidForPartyDialogue("VICONIA")
OR(2)
See("BAELOTH")
IsValidForPartyDialogue("VICONIA")
OR(2)
IsValidForPartyDialogue("BAELOTH")
See("VICONIA")
OR(2)
See("BAELOTH")
See("VICONIA")
~ THEN REPLY #49142 /* ~Ты укротитель троллей?~ */ GOTO 2
  IF ~  OR(2)
!IsValidForPartyDialogue("BAELOTH")
!See("BAELOTH")
OR(2)
!IsValidForPartyDialogue("VICONIA")
!See("VICONIA")
~ THEN REPLY #49142 /* ~Ты укротитель троллей?~ */ GOTO 5
  IF ~~ THEN REPLY #49143 /* ~У меня есть к тебе несколько вопросов.~ */ GOTO 1
  IF ~~ THEN REPLY #49144 /* ~Ты, кажется, занята. Я вернусь позже.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2 0.3 5.2 5.3
  SAY #49145 /* ~Убирайся отсюда! Мне нужно получить контроль над этим троллем и ты этому не способствуешь!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #49146 /* ~Это дроу с тобой?~ */
  IF ~  IsValidForPartyDialogue("BAELOTH")
See("BAELOTH")
~ THEN REPLY #49147 /* ~Кто, Баэлот? Он мой друг.~ */ EXTERN ~BDBAELOJ~ 31
  IF ~  IsValidForPartyDialogue("VICONIA")
See("VICONIA")
~ THEN REPLY #49148 /* ~Ты имеешь в виду Викония? Не волнуйся, она заслуживает доверия.~ */ EXTERN ~BDVICONJ~ 38
  IF ~~ THEN REPLY #58817 /* ~Да. У тебя с этим проблемы?~ */ GOTO 3
  IF ~~ THEN REPLY #49149 /* ~Дроу! Где?~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.2
  SAY #49152 /* ~Если ты считаешь дроу своим другом, ты мне не друг. Освободительный поход принимает всех, кто клянётся верности Каэлар. Я нет. Удачи тебе - если ты продолжишь сотрудничать с этим отбросом, тебе она обязательно понадобится.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.3
  SAY #49153 /* ~Вот же! Хватай его!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.1
  SAY #49154 /* ~Нет, но я им помогаю. Я могу исцелить любого, кто получит когтём по лицу. В большинстве случаев.~ */
  IF ~  Global("bd_deneld_plot","bd4000",2)
Global("bd_deneld_sindret","bd4000",0)
~ THEN REPLY #49082 /* ~Поэтому ты присоединилась к Освободительному походу? Исцелять нуждающихся?~ */ GOTO 29
  IF ~~ THEN REPLY #49155 /* ~Похоже, у тебя проблемы. Могу ли я помочь?~ */ GOTO 6
  IF ~~ THEN REPLY #49156 /* ~Выглядит, как опасная работа. Не буду тогда мешать.~ */ GOTO 1
  IF ~~ THEN REPLY #49157 /* ~У меня есть к тебе несколько вопросов.~ */ GOTO 1
END

IF ~~ THEN BEGIN 6 // from: 5.1
  SAY #49158 /* ~Вообще-то, да. Мы не можем найти Гнарг, штатного хранителя троллей. Он держит кандалы для троллей в сундуке в конце лагеря. ...иди забери их!~ [BD49158] */
  IF ~~ THEN REPLY #49159 /* ~Да, мэм.~ */ DO ~SetGlobal("bd_sindret_plot","bd4000",1)
~ UNSOLVED_JOURNAL #58698 /* ~Укрощение тролля

Мне нужно найти кандалы тролля где-то в лагере.

Синдрет, священница и помощница укротителей троллей, попросила меня принести специальные кандалы для тролля. Они должны быть в сундуке где-то в лагере.~ */ GOTO 7
  IF ~  Global("bd_where_is_chest","locals",0)
~ THEN REPLY #49160 /* ~Как я узнаю сундук?~ */ DO ~SetGlobal("bd_sindret_plot","bd4000",1)
SetGlobal("bd_where_is_chest","locals",1)
~ UNSOLVED_JOURNAL #58698 /* ~Укрощение тролля

Мне нужно найти кандалы тролля где-то в лагере.

Синдрет, священница и помощница укротителей троллей, попросила меня принести специальные кандалы для тролля. Они должны быть в сундуке где-то в лагере.~ */ GOTO 8
  IF ~~ THEN REPLY #49161 /* ~У меня есть более важные дела.~ */ DO ~SetGlobal("bd_sindret_plot","bd4000",1)
~ UNSOLVED_JOURNAL #58698 /* ~Укрощение тролля

Мне нужно найти кандалы тролля где-то в лагере.

Синдрет, священница и помощница укротителей троллей, попросила меня принести специальные кандалы для тролля. Они должны быть в сундуке где-то в лагере.~ */ GOTO 9
END

IF ~~ THEN BEGIN 7 // from: 6.0 8.0
  SAY #49162 /* ~Следите за когтями, солдаты!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.1 11.1
  SAY #49163 /* ~Это рядом с одной из черно-белых палаток.~ */
  IF ~~ THEN REPLY #49164 /* ~Я скоро их принесу.~ */ DO ~AddMapNoteColor([1410.1675],58688,SLATE)
~ GOTO 7
  IF ~~ THEN REPLY #49165 /* ~У меня есть более важные дела.~ */ DO ~AddMapNoteColor([1410.1675],58688,SLATE)
~ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 6.2 8.1
  SAY #49166 /* ~Прошу прощения, РЕКРУТ, но я твоя начальница, и я даю тебе конкретный приказ. Принеси эти кандалы или я прослежу, чтобы ты носил свои!~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("bd_sindret_plot","bd4000",2)
Dead("bdulori")
~ THEN BEGIN 10 // from:
  SAY #49229 /* ~Ну, похоже, ты выполнил работу на отлично. Натворил много ГЛУПОСТЕЙ.~ */
  IF ~~ THEN DO ~SetGlobal("bd_sindret_plot","bd4000",6)
EscapeArea()
~ EXIT
END

IF ~  Global("bd_sindret_plot","bd4000",1)
Global("bd_troll_wrangled","bd4000",0)
!Dead("bdulori")
~ THEN BEGIN 11 // from:
  SAY #49167 /* ~Этот монстр сам не подчинится, рекрут! Кандалы у тебя?~ */
  IF ~  PartyHasItem("bdshackl")
~ THEN REPLY #49168 /* ~Да, они у меня.~ */ GOTO 13
  IF ~  !PartyHasItem("bdshackl")
Global("bd_where_is_chest","locals",0)
~ THEN REPLY #58814 /* ~Ты сказал, что они в сундуке. Как я их узнаю?~ */ DO ~SetGlobal("bd_where_is_chest","locals",1)
~ GOTO 8
  IF ~~ THEN REPLY #49169 /* ~Мне нужно ещё немного времени.~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.2
  SAY #49170 /* ~Поторопись! Мы не можем удерживать этого тролля на расстоянии вечно.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 13 // from: 11.0
  SAY #49171 /* ~Хорошая работа - теперь иди туда и надень эти кандалы на зверя!~ */
  IF ~  IsValidForPartyDialogue("MKHIIN")
~ THEN REPLY #49172 /* ~Будет сделано!~ */ EXTERN ~BDMKHIIJ~ 86
  IF ~  !IsValidForPartyDialogue("MKHIIN")
~ THEN REPLY #49172 /* ~Будет сделано!~ */ GOTO 14
  IF ~~ THEN REPLY #49173 /* ~Уххх... Что?~ */ GOTO 15
  IF ~  IsValidForPartyDialogue("MKHIIN")
~ THEN REPLY #49174 /* ~Монстр подчинится... или умрёт.~ */ EXTERN ~BDMKHIIJ~ 87
  IF ~  !IsValidForPartyDialogue("MKHIIN")
~ THEN REPLY #49174 /* ~Монстр подчинится... или умрёт.~ */ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.1 13.4 15.1 15.4 16.3
  SAY #49176 /* ~Вот это сила духа. Мы будем рядом, если понадобится помощь!~ */
  IF ~~ THEN DO ~SetGlobal("bd_sindret_plot","bd4000",2)
~ UNSOLVED_JOURNAL #58699 /* ~Укрощение тролля

Я должен поговорить с троллем и убедить позволить сковать его.

Я согласился попытаться сковать тролля. Надеюсь, что я справлюсь, и мне при этом не откусят голову.~ */ EXIT
END

IF ~~ THEN BEGIN 15 // from: 13.2
  SAY #49177 /* ~Прояви силу воли, укротитель! Иди туда и укроти этого монстра!~ */
  IF ~  IsValidForPartyDialogue("MKHIIN")
~ THEN REPLY #49178 /* ~Я сейчас же этим займусь~ */ EXTERN ~BDMKHIIJ~ 86
  IF ~  !IsValidForPartyDialogue("MKHIIN")
~ THEN REPLY #49178 /* ~Я сейчас же этим займусь~ */ GOTO 14
  IF ~~ THEN REPLY #49179 /* ~Ты хочешь его укротить, иди туда и сделай это сама.~ */ GOTO 16
  IF ~  IsValidForPartyDialogue("MKHIIN")
~ THEN REPLY #49180 /* ~Он сломается, или умрёт.~ */ EXTERN ~BDMKHIIJ~ 87
  IF ~  !IsValidForPartyDialogue("MKHIIN")
~ THEN REPLY #49180 /* ~Он сломается, или умрёт.~ */ GOTO 14
END

IF ~~ THEN BEGIN 16 // from: 15.2
  SAY #49181 /* ~Видишь эту эмблему? Это означает, что я выше званием - я отдаю приказы тут. Иди туда, или клянусь Шевараш, будут последствия!~ */
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #49182 /* ~Я могу показаться простым рекрутом, но я нахожусь на секретном задании от Каэлар, агитация войск и оценка морального духа.~ */ GOTO 19
  IF ~  !CheckStatGT(Player1,15,CHR)
~ THEN REPLY #49182 /* ~Я могу показаться простым рекрутом, но я нахожусь на секретном задании от Каэлар, агитация войск и оценка морального духа.~ */ GOTO 18
  IF ~  IsValidForPartyDialogue("dorn")
~ THEN REPLY #49183 /* ~Я попробую.~ */ EXTERN ~BDDORNJ~ 154
  IF ~  !IsValidForPartyDialogue("dorn")
~ THEN REPLY #49183 /* ~Я попробую.~ */ GOTO 14
  IF ~~ THEN REPLY #49184 /* ~Ух, ты хотя бы видела эту тварь? Я и близко к ней не подойду!~ */ GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.4
  SAY #49185 /* ~Ты нарушаешь порядок, рекрут! Неподчиненность стоит пресекать жёстко!~ */
  IF ~~ THEN DO ~Enemy()
~ SOLVED_JOURNAL #58701 /* ~Укрощение тролля

Я вступил в бой с Синдрет из-за вопроса, кто должен сковать тролля.

Синдрет хотела, чтобы я сковал тролля, но я отказался. Она разозлилась, и последовал бой.~ */ EXIT
END

IF ~~ THEN BEGIN 18 // from: 16.1
  SAY #49186 /* ~Ты нарушаешь порядок, рекрут. Ложь и неподчинение стоит пресекать жёстко!~ */
  IF ~~ THEN DO ~Enemy()
~ SOLVED_JOURNAL #58701 /* ~Укрощение тролля

Я вступил в бой с Синдрет из-за вопроса, кто должен сковать тролля.

Синдрет хотела, чтобы я сковал тролля, но я отказался. Она разозлилась, и последовал бой.~ */ EXIT
END

IF ~~ THEN BEGIN 19 // from: 16.0
  SAY #49187 /* ~Ты выглядишь знакомо.~ */
  IF ~~ THEN REPLY #49188 /* ~Возьми эти кандалы и надень их на тролля. Сейчас же. Это приказ.~ */ GOTO 21
  IF ~~ THEN REPLY #49189 /* ~Я разберусь с троллем, но лучше будь готова поддержать меня. И на будущее, сбавь свой тон.~ */ GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.1
  SAY #49190 /* ~Да, <PRO_SIRMAAM>.~ */
  IF ~~ THEN DO ~SetGlobal("bd_sindret_plot","bd4000",2)
~ UNSOLVED_JOURNAL #58699 /* ~Укрощение тролля

Я должен поговорить с троллем и убедить позволить сковать его.

Я согласился попытаться сковать тролля. Надеюсь, что я справлюсь, и мне при этом не откусят голову.~ */ EXIT
END

IF ~~ THEN BEGIN 21 // from: 19.0
  SAY #49191 /* ~Как прикажете, <PRO_SIRMAAM>.~ */
  IF ~~ THEN DO ~SetGlobal("bd_sindret_plot","bd4000",3)
SetGlobal("bd_wranglers_assist","bd4000",1)
TakePartyItem("bdshackl")
DestroyItem("bdshackl")
ActionOverride("bdulori",Enemy())
ActionOverride("bdulori",AttackOneRound("bdsindr3"))
~ EXIT
END

IF ~  Global("bd_sindret_plot","bd4000",2)
Global("bd_troll_wrangled","bd4000",0)
!Dead("bdulori")
~ THEN BEGIN 22 // from:
  SAY #49170 /* ~Поторопись! Мы не можем удерживать этого тролля на расстоянии вечно.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_sindret_plot","bd4000",3)
Global("bd_troll_wrangled","bd4000",0)
!Dead("bdulori")
~ THEN BEGIN 23 // from:
  SAY #49162 /* ~Следите за когтями, солдаты!~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_sindret_plot","bd4000",0)
GlobalLT("bd_sindret_plot","bd4000",4)
OR(2)
Global("bd_troll_wrangled","bd4000",1)
Dead("bdulori")
~ THEN BEGIN 24 // from:
  SAY #49222 /* ~Ты вернулся.~ */
  IF ~  Global("bd_sindret_plot","bd4000",2)
Global("bd_troll_wrangled","bd4000",1)
!Dead("bdulori")
~ THEN REPLY #49223 /* ~Я пришёл потребовать свою награду.~ */ GOTO 26
  IF ~  Global("bd_sindret_plot","bd4000",2)
Dead("bdulori")
~ THEN REPLY #49223 /* ~Я пришёл потребовать свою награду.~ */ GOTO 27
  IF ~  Global("bd_sindret_plot","bd4000",3)
OR(2)
Global("bd_troll_wrangled","bd4000",1)
Dead("bdulori")
~ THEN REPLY #49224 /* ~А ты не такая уж «ни рыба ни мясо».~ */ GOTO 28
  IF ~~ THEN REPLY #49225 /* ~У меня есть несколько вопросов.~ */ GOTO 25
END

IF ~  Global("bd_sindret_plot","bd4000",0)
Global("bd_troll_wrangled","bd4000",1)
!Dead("bdulori")
~ THEN BEGIN 25 // from: 24.3
  SAY #49226 /* ~Прости, мне нужно разыскать Гнарга и закончить сотню других дел. Мы поговорим позже.~ */
  IF ~~ THEN DO ~SetGlobal("bd_sindret_plot","bd4000",5)
AddJournalEntry(58704,QUEST_DONE)
EscapeArea()
~ EXIT
  IF ~  !Global("bd_sindret_plot","bd4000",3)
Dead("bdulori")
~ THEN DO ~SetGlobal("bd_sindret_plot","bd4000",5)
AddJournalEntry(58705,QUEST_DONE)
EscapeArea()
~ EXIT
  IF ~  Global("bd_sindret_plot","bd4000",3)
~ THEN DO ~SetGlobal("bd_sindret_plot","bd4000",5)
AddJournalEntry(58700,QUEST_DONE)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 26 // from: 24.0
  SAY #49227 /* ~Ты хорошо поработал, рекрут. Вот, эти зелья должны послужить знаком моей признательности. Они понадобятся тебе, когда мы выступим против врагов, которые собираются за воротами. Они приспешники дьявола. Мы должны уничтожить их.~ */
  IF ~~ THEN DO ~SetGlobal("bd_sindret_plot","bd4000",5)
AddexperienceParty(4000)
GiveItem("POTN41",LastTalkedToBy(Myself))
GiveItem("POTN34",LastTalkedToBy(Myself))
GiveItemCreate("POTN09",LastTalkedToBy(Myself),1,0,0)
GiveItemCreate("POTN21",LastTalkedToBy(Myself),1,0,0)
GiveItemCreate("POTN45",LastTalkedToBy(Myself),1,0,0)
EscapeArea()
~ SOLVED_JOURNAL #58704 /* ~Укрощение тролля

Я успешно укротил тролля.

Наверное, я могу добавить «укротитель троллей» в список моих титулов. Похоже, что Освободительный поход планирует подставлять троллей под удары в битве. Боюсь, что это затруднит предстоящую битву для коалиции.~ */ EXIT
END

IF ~~ THEN BEGIN 27 // from: 24.1
  SAY #49230 /* ~Проклятье! Тебе нужно было надеть кандалы на тролля, а не убивать его! Сияющая Леди могла бы использовать его силу, а благодаря тебе возможность упущена! Уходи, убирайся с глаз моих, пока я не посадила тебя в колодки!~ */
  IF ~~ THEN DO ~SetGlobal("bd_sindret_plot","bd4000",6)
AddexperienceParty(4000)
EscapeArea()
~ SOLVED_JOURNAL #58705 /* ~Укрощение тролля

Я убил тролля, которого освободители пытались сковать.

Синдрет хотела, чтобы я сковал тролля, но вместо этого я убил его. Похоже, что Освободительный поход планирует подставлять троллей под наши удары в предстоящей битве. Одним меньше - нашим легче, даже если Синдрет в ярости.~ */ EXIT
END

IF ~~ THEN BEGIN 28 // from: 24.2
  SAY #49231 /* ~Да, <PRO_SIRMAAM>, мне удалось подлатать выживших. Более или менее. А теперь, если позволите, у меня есть дела.~ */
  IF ~~ THEN DO ~SetGlobal("bd_sindret_plot","bd4000",5)
AddexperienceParty(4000)
EscapeArea()
~ SOLVED_JOURNAL #58700 /* ~Укрощение тролля

Синдрет взяла на себя задачу сковать тролля.

Я заставил Синдрет саму попытаться заковать тролля в кандалы. У освободителей дела пошли плохо.~ */ EXIT
END

IF ~~ THEN BEGIN 29 // from: 5.0
  SAY #49085 /* ~Можно и так сказать. Тебе что-нибудь известно о Шевараше?~ [BD49085] */
  IF ~  Class(Player1,CLERIC_ALL)
~ THEN REPLY #49086 /* ~Он эльфийский бог мести, не так ли? Его верные часто охотятся на дроу.~ */ GOTO 30
  IF ~  CheckStatGT(Player1,15,WIS)
!Class(Player1,CLERIC_ALL)
~ THEN REPLY #49087 /* ~Я слышал это имя. Он какой-то бог мести...?~ */ GOTO 30
  IF ~  Race(Player1,ELF)
~ THEN REPLY #49088 /* ~Конечно. Чёрный лучник направляет своих верных прямо к мести.~ */ GOTO 30
  IF ~~ THEN REPLY #49089 /* ~Нет, боюсь, что нет.~ */ GOTO 30
  IF ~~ THEN REPLY #49090 /* ~Конечно. Старый добрый Шевараш.~ */ GOTO 30
  IF ~~ THEN REPLY #49091 /* ~Почему меня должна волновать твоя вера?~ */ GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 29.0 29.1 29.2 29.3 29.4 29.5
  SAY #49092 /* ~Многие слуги Шевараша сосредоточены на нашем враге, дроу, но он также бог Освободительных походов. Я думала раньше, что здесь я могла бы выучиться тактике, которой я могла бы потом обучить остальных у себя дома.~ [BD49092] */
  IF ~~ THEN GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 30.0
  SAY #49098 /* ~Вместо этого я пришла к новому пониманию веры. Каэлар настолько чиста, настолько целеустремлена. Она получила доступ к силе, которая защитит нас в самих Девяти Адах.~ [BD49098] */
  IF ~  IsValidForPartyDialogue("glint")
~ THEN REPLY #49099 /* ~Это невероятно.~ */ EXTERN ~BDGLINTJ~ 206
  IF ~  !IsValidForPartyDialogue("glint")
~ THEN REPLY #49099 /* ~Это невероятно.~ */ GOTO 32
  IF ~  IsValidForPartyDialogue("glint")
~ THEN REPLY #49100 /* ~Каэлар - нечто, понятно.~ */ EXTERN ~BDGLINTJ~ 206
  IF ~  !IsValidForPartyDialogue("glint")
~ THEN REPLY #49100 /* ~Каэлар - нечто, понятно.~ */ GOTO 32
  IF ~  IsValidForPartyDialogue("glint")
~ THEN REPLY #49101 /* ~Так она говорит. Я в этом сомневаюсь.~ */ EXTERN ~BDGLINTJ~ 206
  IF ~  !IsValidForPartyDialogue("glint")
~ THEN REPLY #49101 /* ~Так она говорит. Я в этом сомневаюсь.~ */ GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 31.1 31.3 31.5
  SAY #49103 /* ~Надеюсь, когда-нибудь я смогу достичь такого благочестия, как у Каэлар и использовать его, как и она, чтобы защитить свой народ от Андердарка.~ [BD49103] */
  IF ~~ THEN REPLY #49104 /* ~Если Каэлар действительно может защитить нас от ярости Девяти Адов, я уверен, что ты справишься с Андердарком.~ */ GOTO 33
  IF ~~ THEN REPLY #49105 /* ~Желаю удачи в этом.~ */ GOTO 33
  IF ~~ THEN REPLY #49106 /* ~Благородная цель.~ */ GOTO 33
END

IF ~~ THEN BEGIN 33 // from: 32.0 32.1 32.2
  SAY #49107 /* ~Мне нужно вернуться к работе сейчас. Всего хорошего.~ */
  IF ~~ THEN DO ~SetGlobal("bd_deneld_sindret","bd4000",1)
~ UNSOLVED_JOURNAL #58810 /* ~Понимание Освободительного похода

После того, как я поговорю с несколькими людьми в лагере об Освободительном походе, я могу вернуться к офицеру по морали Денелду.

Я поговорил с священницей Шевараша по имени Синдрет. Охотница дроу, как велело её божество, изначально присоединилась к Освободительному походу, чтобы освоить новую тактику. Однако вера Каэлар вдохновила её. Теперь она от всей души борется за дело Сияющей Леди. Интересно, что люди разных вероисповеданий воспринимают Каэлар, как духовного лидера.~ */ EXIT
END
