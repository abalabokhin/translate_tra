// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDWAIZAH.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDWAIZAH~

IF ~~ THEN BEGIN 0 // from: 1.0 1.2 13.2
  SAY #48802 /* ~Я могу что-то устроить. Приходи к северной части лагеря. Я пошлю кого-нибудь, чтобы встретиться с тобой.~ */
  IF ~~ THEN REPLY #48804 /* ~Отлично. Я приду.~ */ DO ~AddJournalEntry(61531,QUEST)
SetGlobal("bd_sdd305_den_of_thieves","global",2)
CreateCreature("bdrhynwi",[2246.246],SW)
~ GOTO 9
  IF ~~ THEN REPLY #58658 /* ~Хорошо. Увидимся вечером.~ */ DO ~AddJournalEntry(61531,QUEST)
SetGlobal("bd_sdd305_den_of_thieves","global",2)
CreateCreature("bdrhynwi",[2246.246],SW)
~ GOTO 9
END

IF ~~ THEN BEGIN 1 // from: 10.1 13.4
  SAY #48803 /* ~Боюсь, что вас дизинформировали, милорд.~ */
  IF ~  OR(2)
CheckStatGT(Player1,13,CHR)
Class(Player1,BARD_ALL)
~ THEN REPLY #48805 /* ~Я так не думаю, и это хорошо. Я не собираюсь вас прикрывать. На самом деле, я хотел бы встретиться с представителем гильдии воров в лагере. Ты можешь это устроить?~ */ GOTO 0
  IF ~  !CheckStatGT(Player1,13,CHR)
!Class(Player1,BARD_ALL)
~ THEN REPLY #48805 /* ~Я так не думаю, и это хорошо. Я не собираюсь вас прикрывать. На самом деле, я хотел бы встретиться с представителем гильдии воров в лагере. Ты можешь это устроить?~ */ GOTO 2
  IF ~~ THEN REPLY #58659 /* ~Для твоего же блага я надеюсь, что это не так. Мне надо поговорить с членом гильдии воров, формирующейся в лагере. Ты поспособствуешь этому - если ты понимаешь, что для тебя лучше.~ */ GOTO 0
  IF ~  Class(Player1,PALADIN)
!Kit(Player1,Blackguard)
~ THEN REPLY #48806 /* ~У меня нет желания играть в твои игры. Мне нужно встретиться с кем-то из гильдии воров. Устрой это, или с тобой произойдут очень неприятные вещи.~ */ GOTO 3
  IF ~  OR(4)
Kit(Player1,BARBARIAN)
Class(Player1,FIGHTER_ALL)
Race(Player1,HALFORC)
CheckStatGT(Player1,15,STR)
OR(2)
!Class(Player1,PALADIN)
Kit(Player1,Blackguard)
~ THEN REPLY #48806 /* ~У меня нет желания играть в твои игры. Мне нужно встретиться с кем-то из гильдии воров. Устрой это, или с тобой произойдут очень неприятные вещи.~ */ GOTO 4
  IF ~  !Kit(Player1,BARBARIAN)
!Class(Player1,FIGHTER_ALL)
!Kit(Player1,Blackguard)
!Race(Player1,HALFORC)
!Class(Player1,PALADIN)
!CheckStatGT(Player1,15,STR)
~ THEN REPLY #48806 /* ~У меня нет желания играть в твои игры. Мне нужно встретиться с кем-то из гильдии воров. Устрой это, или с тобой произойдут очень неприятные вещи.~ */ GOTO 5
  IF ~  Class(Player1,MAGE_ALL)
~ THEN REPLY #48807 /* ~Сразу видно, что ты никогда раньше не была проклята. Я обещаю, что это изменится, если ты не устроишь встречу между мною и представителем гильдии воров. Брось эти шуточки, женщина.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.1
  SAY #48808 /* ~Ты сильно ошибаешься. Я не вор, и я буду благодарна, если ты больше не будешь меня оскорблять. Всего хорошего.~ */
  IF ~~ THEN DO ~AddJournalEntry(61532,QUEST)
SetGlobal("bd_sdd305_den_of_thieves","global",3)
SaveLocation("LOCALS","bd_default_loc",[2337.300])
SetGlobal("bd_retreat","locals",1)
CreateCreature("bdrhynwi",[2246.246],SW)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.3
  SAY #48809 /* ~Как будто паладин захочет встретиться с ворами! Ты каким-то образом хочешь меня обмануть, я не куплюсь на это. Всего хорошего.~ */
  IF ~~ THEN DO ~AddJournalEntry(61532,QUEST)
SetGlobal("bd_sdd305_den_of_thieves","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.4 1.6
  SAY #48810 /* ~Хорошо, хорошо. Приходи к северной части лагеря, когда стемнеет. Я пошлю кого-нибудь, кто будет готов встретиться с тобой.~ */
  IF ~~ THEN REPLY #48811 /* ~Я приду.~ */ DO ~AddJournalEntry(61531,QUEST)
SetGlobal("bd_sdd305_den_of_thieves","global",2)
CreateCreature("bdrhynwi",[2246.246],SW)
~ GOTO 9
  IF ~~ THEN REPLY #58658 /* ~Хорошо. Увидимся вечером.~ */ DO ~AddJournalEntry(61531,QUEST)
SetGlobal("bd_sdd305_den_of_thieves","global",2)
CreateCreature("bdrhynwi",[2246.246],SW)
~ GOTO 9
END

IF ~~ THEN BEGIN 5 // from: 1.5
  SAY #48812 /* ~Я рискну. А теперь убирайся.~ */
  IF ~~ THEN DO ~AddJournalEntry(61532,QUEST)
SetGlobal("bd_sdd305_den_of_thieves","global",3)
SaveLocation("LOCALS","bd_default_loc",[2337.300])
SetGlobal("bd_retreat","locals",1)
CreateCreature("bdrhynwi",[2246.246],SW)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 13.5
  SAY #48813 /* ~А я как раз слышала, что освободители были поражены болезнью. Они предлагают 250 золотых за лекарство.~ */
  IF ~~ THEN REPLY #48814 /* ~Хорошая цена. Я принимаю её.~ */ GOTO 8
  IF ~~ THEN REPLY #48815 /* ~Мне кажется, что, возможно, кто-то другой заплатить за него больше. Сделки не будет.~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.1
  SAY #48816 /* ~Как пожелаешь. Удачи тебе.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.0
  SAY #48817 /* ~Ты сделал выгодную сделку сегодня.~ */
  IF ~~ THEN DO ~TakePartyItem("BDMISC31")
GiveGoldForce(250)
ReputationInc(-1)
~ EXIT
  IF ~  Global("bd_sdd302_uncommon_cold","global",2)
~ THEN DO ~SetGlobal("bd_sdd302_uncommon_cold","global",4)
SetGlobal("bd_sdd302_death_count","global",10)
TakePartyItem("BDMISC31")
GiveGoldForce(250)
ReputationInc(-1)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 0.0 0.1 4.0 4.1
  SAY #48818 /* ~Удачи тебе.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 13.3
  SAY #48819 /* ~То, что ты видишь, это всё, что у меня есть.~ */
  IF ~~ THEN REPLY #48820 /* ~Позволь мне тогда посмотреть на твои обычные товары.~ */ EXIT
  IF ~~ THEN REPLY #48821 /* ~До меня дошли слухи, что у тебя имеется более экзотические предметы. Вещи, приобретённые, скажем так, не совсем этичным способом.~ */ GOTO 1
END

IF ~  Global("bd_sdd305_den_of_thieves","global",5)
~ THEN BEGIN 11 // from:
  SAY #60291 /* ~Снова ты. Не думал, что ты вернёшься и снова будешь надоедать мне.~ */
  IF ~~ THEN REPLY #60292 /* ~Я сделал то, что было лучше для лагеря. Мне не за что извиняться.~ */ DO ~SetGlobal("bd_sdd305_den_of_thieves","global",6)
~ GOTO 12
  IF ~~ THEN REPLY #60293 /* ~Я не ссорился с тобой. Мы решали общественные, а не личные вопросы.~ */ DO ~SetGlobal("bd_sdd305_den_of_thieves","global",6)
~ GOTO 12
  IF ~~ THEN REPLY #60294 /* ~И я тоже. Но вот я здесь.~ */ DO ~SetGlobal("bd_sdd305_den_of_thieves","global",6)
~ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0 11.1 11.2
  SAY #60295 /* ~Честно говоря, большую часть прибыли гильдия забирала себе. Я рад, что всё это осталось позади. Хочешь что-нибудь купить у меня?~ */
  IF ~  !Global("bd_fence_plot","global",0)
~ THEN REPLY #60296 /* ~Дай взглянуть, что у тебя есть.~ */ GOTO 28
  IF ~  Global("bd_fence_plot","global",0)
~ THEN REPLY #60296 /* ~Дай взглянуть, что у тебя есть.~ */ GOTO 14
  IF ~~ THEN REPLY #60297 /* ~Сегодня мне ничего не нужно, спасибо.~ */ GOTO 26
END

IF ~  True()
~ THEN BEGIN 13 // from:
  SAY #51119 /* ~Приветствую вас, милорд. В поиске нового оружия? Или, быть может, зелья?~ */
  IF ~  !Global("bd_fence_plot","global",0)
~ THEN REPLY #51120 /* ~Позволь взглянуть, что у тебя есть.~ */ GOTO 28
  IF ~  Global("bd_fence_plot","global",0)
~ THEN REPLY #51120 /* ~Позволь взглянуть, что у тебя есть.~ */ GOTO 14
  IF ~  Global("bd_sdd305_den_of_thieves","global",1)
OR(3)
Class(Player1,THIEF_ALL)
Class(Player1,BARD_ALL)
CheckStatGT(Player1,15,CHR)
~ THEN REPLY #51121 /* ~Я ищу что-то необыкновенное.~ */ GOTO 0
  IF ~  Global("bd_sdd305_den_of_thieves","global",1)
!Class(Player1,THIEF_ALL)
!Class(Player1,BARD_ALL)
CheckStatLT(Player1,16,CHR)
~ THEN REPLY #51121 /* ~Я ищу что-то необыкновенное.~ */ GOTO 10
  IF ~  Global("bd_sdd305_den_of_thieves","global",1)
~ THEN REPLY #51122 /* ~Я слышал, что ты скупщик краденного в гильдии лагеря воров.~ */ GOTO 1
  IF ~  PartyHasItem("BDMISC31")
~ THEN REPLY #51123 /* ~Ты слышал о болезни, которая распространяется в лагере? У меня есть лекарство против неё. Я ищу покупателя.~ */ GOTO 6
  IF ~  GlobalGT("bd_fence_plot","global",0)
GlobalLT("bd_fence_plot","global",6)
OR(5)
PartyHasItem("bdmisc26")
PartyHasItem("bdring04")
PartyHasItem("bdmisc23")
PartyHasItem("bdmisc24")
PartyHasItem("bdmisc25")
~ THEN REPLY #60255 /* ~У меня есть кое-что из того, что ты просила меня найти.~ */ GOTO 29
  IF ~  Global("bd_fence_plot","global",6)
~ THEN REPLY #60256 /* ~Я нашёл то, что ты искала.~ */ GOTO 34
  IF ~~ THEN REPLY #51124 /* ~В этот раз ничего, спасибо.~ */ GOTO 26
END

IF ~~ THEN BEGIN 14 // from: 12.1 13.1
  SAY #51125 /* ~Ты выглядишь так, как будто тебя может заинтересовать некоторые из моих специальных товаров. Они довольно необычные. Очень трудно достать.~ */
  IF ~~ THEN REPLY #51126 /* ~Пожалуйста, просто твои обычные товары.~ */ GOTO 28
  IF ~  OR(2)
Class(Player1,THIEF_ALL)
CheckStatGT(Player1,13,WIS)
~ THEN REPLY #51127 /* ~Ты говоришь о краденных товарах?~ */ GOTO 15
  IF ~~ THEN REPLY #51128 /* ~Это звучит интересно. Что у тебя есть?~ */ GOTO 17
END

IF ~~ THEN BEGIN 15 // from: 14.1
  SAY #51129 /* ~Краденные? Воровство ли это, когда армия отсекает линии снабжения противника? От этого противнику становится труднее, подавляет их моральных дух - это может даже ускорить конец этому конфликту.~ */
  IF ~~ THEN REPLY #51130 /* ~Тем не менее, не ты отсекаешь линии снабжения. Ты говоришь о предметах, украденных у освободителей, не так ли?~ */ GOTO 16
  IF ~  Class(Player1,PALADIN_ALL)
!Kit(Player1,Blackguard)
~ THEN REPLY #51131 /* ~Воровство - преступление. Даже наши враги не заслуживают того, чтобы их личные вещи были конфискованы. Я должен доложить о тебе.~ */ GOTO 25
  IF ~~ THEN REPLY #51132 /* ~Справедливо. Что у тебя есть?~ */ GOTO 17
  IF ~~ THEN REPLY #51133 /* ~Сейчас я не интересуюсь твоими товарами.~ */ GOTO 26
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #51134 /* ~Возможно... но факт в том, что подавленный солдат сражается не так хорошо. Я просто вношу свой вклад, чтобы помочь покончить с дилеммой.~ */
  IF ~  Class(Player1,PALADIN_ALL)
!Kit(Player1,Blackguard)
~ THEN REPLY #51135 /* ~Воровство - мерзкое преступление. Даже враги не заслуживают того, чтобы их личные вещи были украдены. Я должен доложить о тебе командующим.~ */ GOTO 25
  IF ~  !Class(Player1,THIEF_ALL)
~ THEN REPLY #51136 /* ~Справедливо. Что у тебя есть в наличии?~ */ GOTO 17
  IF ~  Class(Player1,THIEF_ALL)
~ THEN REPLY #60257 /* ~Достаточно справедливо, и, разумеется, намного справедливее, чем поступили бы наши враги, окажись они на моём месте. Так что там у тебя?~ */ GOTO 17
  IF ~~ THEN REPLY #51137 /* ~Сейчас меня не интересуют твои товары.~ */ GOTO 26
END

IF ~~ THEN BEGIN 17 // from: 14.2 15.2 16.1 16.2
  SAY #51138 /* ~К сожалению, на данный момент, у меня есть только несколько незначительных предметов в наличии. Я продаю повседневные предметы освободителей... неуместны, как память для наших собственных солдат.~ */
  IF ~~ THEN GOTO 18
  IF ~  IsValidForPartyDialogue("khalid")
~ THEN EXTERN ~BDKHALIJ~ 36
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #51141 /* ~Есть предметы, которые я хочу приобрести, но их оказывается трудно достать. Все говорят, что ты можешь сделать невозможное. Заинтересован быстро заработать несколько монет?~ */
  IF ~  !IsValidForPartyDialogue("safana")
~ THEN REPLY #51142 /* ~Конечно. Что ты ищешь?~ */ GOTO 19
  IF ~  IsValidForPartyDialogue("safana")
~ THEN REPLY #51142 /* ~Конечно. Что ты ищешь?~ */ EXTERN ~BDSAFANJ~ 79
  IF ~  !IsValidForPartyDialogue("safana")
~ THEN REPLY #51143 /* ~Может быть. Расскажи мне больше.~ */ GOTO 19
  IF ~  IsValidForPartyDialogue("safana")
~ THEN REPLY #51143 /* ~Может быть. Расскажи мне больше.~ */ EXTERN ~BDSAFANJ~ 79
  IF ~~ THEN REPLY #51144 /* ~В такой манере, как ты это предлагаешь? Нет.~ */ GOTO 26
END

IF ~~ THEN BEGIN 19 // from: 18.0 18.2 20.0 21.0 22.0 23.0 24.0
  SAY #51146 /* ~Я ищу пять вещей: кольцо, знамя, жетон веры, карту и священный символ.~ */
  IF ~~ THEN REPLY #51147 /* ~Расскажи мне о кольце.~ */ GOTO 20
  IF ~~ THEN REPLY #51148 /* ~Какое-то конкретное знамя?~ */ GOTO 21
  IF ~~ THEN REPLY #51149 /* ~Что это за «жетон веры»?~ */ GOTO 22
  IF ~~ THEN REPLY #51150 /* ~Любую карту?~ */ GOTO 23
  IF ~~ THEN REPLY #51151 /* ~Священный символ отличается от жетона веры?~ */ GOTO 24
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #51152 /* ~Командир освободителей по имени Дреон носит кольцо с печатью Каэлар. С ним, как известно, трудно найти общий язык, но, может быть, ты сможешь найти подход.~ */
  IF ~~ THEN REPLY #51153 /* ~У меня есть вопрос по поводу другого предмета.~ */ GOTO 19
  IF ~~ THEN REPLY #51154 /* ~Я вернусь, когда найду то, что ты ищешь.~ */ GOTO 27
END

IF ~~ THEN BEGIN 21 // from: 19.1
  SAY #51155 /* ~Якобы в одном из сундуков лагеря находится стопка военных знамён освободителей. Мне нужно только одно. Слишком много только обесценит свою значимость.~ */
  IF ~~ THEN REPLY #51153 /* ~У меня есть вопрос по поводу другого предмета.~ */ GOTO 19
  IF ~~ THEN REPLY #51154 /* ~Я вернусь, когда найду то, что ты ищешь.~ */ GOTO 27
END

IF ~~ THEN BEGIN 22 // from: 19.2
  SAY #51158 /* ~Некоторые новые освободители взяли моду изготавливать из монет амулеты, как проявление своей вере к Сияющей Леди. Один из них должен носит такой предмет.~ */
  IF ~~ THEN REPLY #51153 /* ~У меня есть вопрос по поводу другого предмета.~ */ GOTO 19
  IF ~~ THEN REPLY #51154 /* ~Я вернусь, когда найду то, что ты ищешь.~ */ GOTO 27
END

IF ~~ THEN BEGIN 23 // from: 19.3
  SAY #51161 /* ~Если бы это была любая карта, я бы смог её и сам достать. То, что я хочу, так это карта, которая показывает прогресс Освободительного похода вдоль Побережья Меча, аннотированную самой Каэлар. Она висит где-то в лагере освободителей.~ */
  IF ~~ THEN REPLY #51153 /* ~У меня есть вопрос по поводу другого предмета.~ */ GOTO 19
  IF ~~ THEN REPLY #51154 /* ~Я вернусь, когда найду то, что ты ищешь.~ */ GOTO 27
END

IF ~~ THEN BEGIN 24 // from: 19.4
  SAY #51164 /* ~Безусловно. Это символ Красного Рыцаря. Похож на коня в шахматах, но с рубинами в глазах! Один и священников Освободительного похода носит его.~ */
  IF ~~ THEN REPLY #51153 /* ~У меня есть вопрос по поводу другого предмета.~ */ GOTO 19
  IF ~~ THEN REPLY #51154 /* ~Я вернусь, когда найду то, что ты ищешь.~ */ GOTO 27
END

IF ~~ THEN BEGIN 25 // from: 15.1 16.0
  SAY #51167 /* ~Ну, разве ты не праведник? Тогда не бери в голову. Я найду другой способ получить то, что хочу.~ */
  IF ~~ THEN DO ~SetGlobal("bd_fence_plot","global",-1)
~ EXIT
END

IF ~~ THEN BEGIN 26 // from: 12.2 13.8 15.3 16.3 18.4
  SAY #51168 /* ~Возвращайся, если вдруг передумаешь.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 27 // from: 20.1 21.1 22.1 23.1 24.1
  SAY #51169 /* ~Принеси мне, что сможешь, когда сможешь. Я буду тут.~ */
  IF ~~ THEN DO ~SetGlobal("bd_fence_plot","global",1)
SetGlobal("bd_symbol_fence","global",1)
SetGlobal("bd_token_fence","global",1)
SetGlobal("bd_map_fence","global",1)
SetGlobal("bd_ring_fence","global",1)
SetGlobal("bd_standard_fence","global",1)
AddJournalEntry(60259,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 28 // from: 12.0 13.0 14.0
  SAY #51170 /* ~Я думаю, тебе понравится мой выбор.~ */
  IF ~~ THEN DO ~StartStore("bdwaizah",LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 29 // from: 13.6
  SAY #51301 /* ~Не разочаровывай меня. Что у тебя есть?~ */
  IF ~  GlobalLT("bd_fence_plot","global",6)
GlobalLT("bd_ring_fence","global",5)
PartyHasItem("bdring04")
~ THEN REPLY #51302 /* ~Я нашёл кольцо.~ */ DO ~SetGlobal("bd_ring_fence","global",5)
TakePartyItemNum("bdring04",1)
DestroyItem("bdring04")
~ GOTO 30
  IF ~  GlobalLT("bd_fence_plot","global",6)
GlobalLT("bd_standard_fence","global",5)
PartyHasItem("bdmisc26")
~ THEN REPLY #51303 /* ~Я нашёл знамя.~ */ DO ~SetGlobal("bd_standard_fence","global",5)
TakePartyItemNum("bdmisc26",1)
DestroyItem("bdmisc26")
~ GOTO 30
  IF ~  GlobalLT("bd_fence_plot","global",6)
GlobalLT("bd_symbol_fence","global",5)
PartyHasItem("bdmisc23")
~ THEN REPLY #51304 /* ~Я нашёл священный символ.~ */ DO ~SetGlobal("bd_symbol_fence","global",5)
TakePartyItemNum("bdmisc23",1)
DestroyItem("bdmisc23")
~ GOTO 30
  IF ~  GlobalLT("bd_fence_plot","global",6)
GlobalLT("bd_token_fence","global",5)
PartyHasItem("bdmisc25")
~ THEN REPLY #51305 /* ~Я нашёл жетон веры.~ */ DO ~SetGlobal("bd_token_fence","global",5)
TakePartyItemNum("bdmisc25",1)
DestroyItem("bdmisc25")
~ GOTO 30
  IF ~  GlobalLT("bd_fence_plot","global",6)
GlobalLT("bd_map_fence","global",5)
PartyHasItem("bdmisc24")
~ THEN REPLY #51306 /* ~Я нашёл карту, подписанную Каэлар.~ */ DO ~SetGlobal("bd_map_fence","global",5)
TakePartyItemNum("bdmisc24",1)
DestroyItem("bdmisc24")
~ GOTO 30
  IF ~~ THEN REPLY #51307 /* ~Скоро у меня будут хорошие новости. Я скоро вернусь.~ */ GOTO 33
  IF ~  Global("bd_fence_plot","global",6)
~ THEN REPLY #51308 /* ~Что тебе ещё нужно? Я принёс тебе всё, что ты просила.~ */ GOTO 34
END

IF ~~ THEN BEGIN 30 // from: 29.0 29.1 29.2 29.3 29.4 32.0 32.1 32.2 32.3 32.4
  SAY #51309 /* ~Ах, отлично! Да, это то. Именно то, что я хотела!~ */
  IF ~~ THEN DO ~IncrementGlobal("bd_fence_plot","global",1)
~ GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 30.0
  SAY #51310 /* ~Как и было обещано, хорошее вознаграждение.~ */
  IF ~~ THEN DO ~GiveGoldForce(250)
AddexperienceParty(2000)
~ GOTO 32
  IF ~  Global("bd_fence_plot","global",2)
~ THEN DO ~GiveGoldForce(500)
AddexperienceParty(2000)
~ GOTO 32
  IF ~  Global("bd_fence_plot","global",3)
~ THEN DO ~GiveItemCreate("helm18",LastTalkedToBy,1,0,0)
AddexperienceParty(2000)
~ GOTO 32
  IF ~  Global("bd_fence_plot","global",4)
~ THEN DO ~GiveGoldForce(1000)
AddexperienceParty(2000)
~ GOTO 32
  IF ~  Global("bd_fence_plot","global",5)
~ THEN DO ~GiveItemCreate("bdsper01",LastTalkedToBy,1,0,0)
AddexperienceParty(2000)
~ GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 31.0 31.1 31.2 31.3 31.4
  SAY #51311 /* ~Есть ещё что-нибудь для меня?~ */
  IF ~  GlobalLT("bd_fence_plot","global",6)
GlobalLT("bd_ring_fence","global",5)
PartyHasItem("bdring04")
~ THEN REPLY #51302 /* ~Я нашёл кольцо.~ */ DO ~SetGlobal("bd_ring_fence","global",5)
TakePartyItemNum("bdring04",1)
DestroyItem("bdring04")
~ GOTO 30
  IF ~  GlobalLT("bd_fence_plot","global",6)
GlobalLT("bd_standard_fence","global",5)
PartyHasItem("bdmisc26")
~ THEN REPLY #51303 /* ~Я нашёл знамя.~ */ DO ~SetGlobal("bd_standard_fence","global",5)
TakePartyItemNum("bdmisc26",1)
DestroyItem("bdmisc26")
~ GOTO 30
  IF ~  GlobalLT("bd_fence_plot","global",6)
GlobalLT("bd_symbol_fence","global",5)
PartyHasItem("bdmisc23")
~ THEN REPLY #51304 /* ~Я нашёл священный символ.~ */ DO ~SetGlobal("bd_symbol_fence","global",5)
TakePartyItemNum("bdmisc23",1)
DestroyItem("bdmisc23")
~ GOTO 30
  IF ~  GlobalLT("bd_fence_plot","global",6)
GlobalLT("bd_token_fence","global",5)
PartyHasItem("bdmisc25")
~ THEN REPLY #51305 /* ~Я нашёл жетон веры.~ */ DO ~SetGlobal("bd_token_fence","global",5)
TakePartyItemNum("bdmisc25",1)
DestroyItem("bdmisc25")
~ GOTO 30
  IF ~  GlobalLT("bd_fence_plot","global",6)
GlobalLT("bd_map_fence","global",5)
PartyHasItem("bdmisc24")
~ THEN REPLY #51306 /* ~Я нашёл карту, подписанную Каэлар.~ */ DO ~SetGlobal("bd_map_fence","global",5)
TakePartyItemNum("bdmisc24",1)
DestroyItem("bdmisc24")
~ GOTO 30
  IF ~  Global("bd_fence_plot","global",6)
~ THEN REPLY #51312 /* ~Ещё что-нибудь? Я принёс тебе всё, что ты просила, не так ли?~ */ GOTO 34
  IF ~~ THEN REPLY #51313 /* ~Не сейчас.~ */ GOTO 33
END

IF ~~ THEN BEGIN 33 // from: 29.5 32.6
  SAY #51314 /* ~Пока всё идёт отлично. Так держать.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 34 // from: 13.7 29.6 32.5
  SAY #51315 /* ~Так и есть. Честно говоря, я не ожидала, что ты пройдёшь через всё это! Вот, возьми кое-что вдобавок ко всему за твоё упорство.~ */
  IF ~~ THEN DO ~SetGlobal("bd_fence_plot","global",10)
GiveItemCreate("potn07",LastTalkedToBy,1,0,0)
GiveItemCreate("potn35",LastTalkedToBy,1,0,0)
GiveItemCreate("potn41",LastTalkedToBy,1,0,0)
AddJournalEntry(60284,QUEST_DONE)
~ EXIT
END
