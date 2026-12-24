// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDDYNAHJ.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDDYNAHJ~

IF ~~ THEN BEGIN 0 // from:
  SAY #66244 /* ~Если таково твоё желание, мы сделаем так, как ты просишь.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #56863 /* ~Если уйдёт Минск, я уйду вместе с ним, ты должен знать это.~ */
  IF ~~ THEN REPLY #56864 /* ~Я знаю. Тогда мы разделимся на какое-то время, так будет лучше для вас. Увидимся в лагере.~ */ DO ~ActionOverride("minsc",SetGlobal("bd_npc_camp","locals",1))
SetGlobal("bd_npc_camp","locals",1)
~ GOTO 2
  IF ~~ THEN REPLY #56865 /* ~Неприятно, но вполне ожидаемо. Минск и Бу, оставайтесь здесь и ждите. Я вернусь за вами позже, может быть.~ */ DO ~ActionOverride("minsc",SetGlobal("bd_npc_camp","locals",0))
SetGlobal("bd_npc_camp","locals",0)
~ GOTO 2
  IF ~~ THEN REPLY #56866 /* ~Я понял. Хорошо. Можете пока оба остаться со мной.~ */ EXTERN ~BDMINSC~ 13
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.1
  SAY #56867 /* ~Если ты хочешь этого, так тому и быть.~ */
  IF ~~ THEN DO ~ActionOverride("minsc",SetGlobal("bd_joined","locals",0))
SetGlobal("bd_joined","locals",0)
ChangeAIScript("bdparty",DEFAULT)
JumpToObject("minsc")
DestroyAllFragileEquipment(ADAMANTINE)
LeaveParty()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #65041 /* ~У них злые сердца, если они следуют за Саревоком. Их потеря - не много значит.~ */
  IF ~~ THEN EXTERN ~BDIMOEN~ 2
END

IF ~~ THEN BEGIN 4 // from:
  SAY #65067 /* ~Предметы, раньше принадлежавшие могущественным личностям, могут развить свои собственные уникальные свойства. Я не доверяю никому, кто ищет такой темный артефакт.~ */
  IF ~~ THEN EXTERN ~BDIMOEN~ 11
END

IF ~~ THEN BEGIN 5 // from:
  SAY #46067 /* ~Что ты ещё хочешь знать?~ */
  IF ~~ THEN EXTERN ~BDCHILD~ 7
END

IF ~~ THEN BEGIN 6 // from:
  SAY #46121 /* ~Твой энтузиазм по поводу бойни беспокоит меня, полуорк.~ */
  IF ~~ THEN EXTERN ~BDDORNJ~ 2
END

IF ~  GlobalGT("bd_plot","global",25)
GlobalLT("bd_plot","global",30)
GlobalLT("bd_child_plot","bd0120",7)
Global("bd_mdd000ha_ot","bd0120",0)
Dead("bdkorlas")
~ THEN BEGIN 7 // from:
  SAY #46156 /* ~Корлаз сдалась, но ты всё равно предпочёл убить её. В этом нет никакой чести.~ */
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN REPLY #46157 /* ~Это кровавая работа. Иногда, мы должны делать то, что находим... противным... чтобы добиться успеха в деле.~ */ DO ~SetGlobal("bd_mdd000ha_ot","bd0120",1)
~ EXTERN ~BDMINSCJ~ 7
  IF ~  !IsValidForPartyDialogue("MINSC")
~ THEN REPLY #46157 /* ~Это кровавая работа. Иногда, мы должны делать то, что находим... противным... чтобы добиться успеха в деле.~ */ DO ~SetGlobal("bd_mdd000ha_ot","bd0120",1)
~ GOTO 8
  IF ~~ THEN REPLY #46158 /* ~Пусть нет чести, зато эффективно.~ */ DO ~SetGlobal("bd_mdd000ha_ot","bd0120",1)
~ GOTO 9
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN REPLY #46159 /* ~Ты хочешь, чтобы я пощадил врага? Нет. Она должна была умереть.~ */ DO ~SetGlobal("bd_mdd000ha_ot","bd0120",1)
~ EXTERN ~BDDORNJ~ 3
  IF ~  !IsValidForPartyDialogue("DORN")
~ THEN REPLY #46159 /* ~Ты хочешь, чтобы я пощадил врага? Нет. Она должна была умереть.~ */ DO ~SetGlobal("bd_mdd000ha_ot","bd0120",1)
~ GOTO 10
END

IF ~~ THEN BEGIN 8 // from: 7.1
  SAY #46161 /* ~Это более чем неприятно. Это недопустимо. Ты не должен был этого делать.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.2
  SAY #46162 /* ~Ты не должен шутить в таком деле. Я не желаю больше видеть бессмысленных смертей - ни на счету Саревока, ни на твоём.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 7.4
  SAY #46164 /* ~Возможно, ты прав. Но я верю в другой, лучший, путь. Постарайся увидеть его тоже.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #46210 /* ~Это доппенгангер! Бей его!~ */
  IF ~~ THEN DO ~ActionOverride("bdkorlas",Enemy())
ActionOverride("bdimoedo",ChangeAnimation("bddoppgr"))
MoveViewObject("bdkorlas",INSTANT)
AddJournalEntry(59575,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #52750 /* ~Это правда, что призрак эльфийской служанки иногда поёт здесь?~ [BD52750] */
  IF ~~ THEN EXTERN ~BDGARRIC~ 14
END

IF ~~ THEN BEGIN 13 // from:
  SAY #52752 /* ~Тогда почему ты вообще здесь?~ [BD52752] */
  IF ~~ THEN EXTERN ~BDGARRIC~ 15
END

IF ~~ THEN BEGIN 14 // from:
  SAY #52757 /* ~У тебя кусок угля вместо сердца. Я в этом уверена.~ [BD52757] */
  IF ~~ THEN EXTERN ~BDGARRIC~ 30
END

IF ~~ THEN BEGIN 15 // from:
  SAY #52764 /* ~Ты веришь, что она отродье бога? Может она дитя Баала?~ [BD52764] */
  IF ~~ THEN EXTERN ~BDGARRIC~ 49
END

IF ~~ THEN BEGIN 16 // from:
  SAY #52786 /* ~Ты только сейчас это понял<PRO_HIMHER>?..~ [BD52786] */
  IF ~~ THEN EXTERN ~BDTIAX~ 38
END

IF ~~ THEN BEGIN 17 // from:
  SAY #52787 /* ~Ну, не зря было потрачено время.~ [BD52787] */
  IF ~~ THEN EXTERN ~BDTIAX~ 37
END

IF ~~ THEN BEGIN 18 // from:
  SAY #52788 /* ~В чудеса я могу поверить, но в славу? Ты слишком высокого мнения о себе, гном.~ [BD52788] */
  IF ~~ THEN EXTERN ~BDTIAX~ 42
END

IF ~~ THEN BEGIN 19 // from:
  SAY #52814 /* ~Мы живём в тревожные времена. Возможно, твои товарищи просто заняты своими делами, и не позаботились сообщить тебе о своих планах. Или ты серьёзно считаешь, что произошло нечто ужасное?~ [BD52814] */
  IF ~~ THEN EXTERN ~BDRASAAD~ 30
END

IF ~~ THEN BEGIN 20 // from:
  SAY #52821 /* ~Ты серьёзно считаешь, что произошло нечто ужасное? Мы живём в тревожные времена. Возможно, твои коллеги просто заняты своими делами, и не позаботились сообщить тебе.~ [BD52821] */
  IF ~~ THEN EXTERN ~BDRASAAD~ 50
END

IF ~~ THEN BEGIN 21 // from:
  SAY #57489 /* ~Неужели Каэлар не достаточно мучила этих людей, <CHARNAME>? Я признаю, что их преступление велико, но действительно ли они заслуживают такого наказания? ~ [BD57489] */
  IF ~~ THEN EXTERN ~BDBERAHL~ 15
END

IF ~~ THEN BEGIN 22 // from:
  SAY #52824 /* ~Монах ясно выразил свои намерения. Эта жалкая попытка вызвать чувство вины за его решение ниже твоего достоинства.~ [BD52824] */
  IF ~~ THEN EXTERN ~BDRASAAD~ 61
END

IF ~~ THEN BEGIN 23 // from:
  SAY #52826 /* ~Возможно, ты должен дать монаху высказаться, Минск. Расаад, ты хочешь рассказать нам о Сияющей Леди?..~ [BD52826] */
  IF ~~ THEN EXTERN ~BDRASAAD~ 63
END

IF ~~ THEN BEGIN 24 // from:
  SAY #52832 /* ~Не думаю, что Бу понравилось бы не спать так, как они рассчитывали.~ [BD52832] */
  IF ~~ THEN EXTERN ~BDSCHAEL~ 127
END

IF ~~ THEN BEGIN 25 // from:
  SAY #52834 /* ~И то, что мы можем остановить её.~ [BD52834] */
  IF ~~ THEN EXTERN ~BDSCHAEL~ 136
END

IF ~~ THEN BEGIN 26 // from:
  SAY #52844 /* ~Теперь, когда я смотрю на него, я не уверена, что это правда. У этого эльфа аура негодяя.~ [BD52844] */
  IF ~~ THEN EXTERN ~BDCORAN~ 11
  IF ~  IsValidForPartyDialogue("Minsc")
~ THEN EXTERN ~BDMINSCJ~ 16
END

IF ~~ THEN BEGIN 27 // from:
  SAY #52847 /* ~Я думаю, у неё редко бывают плохие дни.~ [BD52847] */
  IF ~~ THEN EXTERN ~BDSAFANA~ 21
END

IF ~~ THEN BEGIN 28 // from:
  SAY #52848 /* ~В самых общих чертах, пожалуйста. Я, например, мало интересуюсь деталями.~ [BD52848] */
  IF ~~ THEN EXTERN ~BDSAFANA~ 28
  IF ~  IsValidForPartyDialogue("Minsc")
~ THEN EXTERN ~BDMINSCJ~ 17
END

IF ~~ THEN BEGIN 29 // from:
  SAY #52862 /* ~Как она освободилась?~ [BD52862] */
  IF ~~ THEN EXTERN ~BDFIST1A~ 2
END

IF ~~ THEN BEGIN 30 // from:
  SAY #52864 /* ~Прояви немного сострадания, <CHARNAME>. Несколько секунд назад эти стражники боролись за свою жизнь. В их венах течёт горячая кровь. Только глупец ожидал бы поэзии при таких обстоятельствах.~ [BD52864] */
  IF ~~ THEN EXTERN ~BDFIST1A~ 7
END

IF ~~ THEN BEGIN 31 // from:
  SAY #52905 /* ~Ничего, кроме ложных обещаний лживого дьявола. Нас не обмануть.~ [BD52905] */
  IF ~~ THEN DO ~SetGlobal("BD_ENEMYALLY_CHANGE","BD0116",2)
SetGlobal("BD_BACKINJAIL","BD0116",1)
SetGlobal("BD_EXIT_DOPP","BD0116",0)
ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("bdcutdo3",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 32 // from:
  SAY #52877 /* ~Кто ты, и как попал в ловушку?~ [BD52877] */
  IF ~~ THEN EXTERN ~BDFFDOPP~ 26
END

IF ~~ THEN BEGIN 33 // from:
  SAY #52910 /* ~Ты разумно поступил<PRO_HIMHER>, проигнорировав слова этого существа, <CHARNAME>. Оно бы сказало что угодно, чтобы перехитрить тебя и освободиться.~ [BD52910] */
  IF ~~ THEN EXTERN ~BDFFDOPP~ 62
END

IF ~~ THEN BEGIN 34 // from:
  SAY #52915 /* ~Он должен. С чего ещё ему быть здесь?~ [BD52915] */
  IF ~~ THEN EXTERN ~BDFFDOPP~ 73
END

IF ~~ THEN BEGIN 35 // from:
  SAY #56304 /* ~Такие уроки лучше оставить для матери ребенка, Минск.~ [BD56304] */
  IF ~~ THEN EXTERN ~BDSCHAEL~ 251
END

IF ~~ THEN BEGIN 36 // from:
  SAY #56307 /* ~Удачи тебе во всём, дитя.~ */
  IF ~~ THEN EXTERN ~BDROHMA~ 19
END

IF ~~ THEN BEGIN 37 // from:
  SAY #56327 /* ~Разве ты ещё не усвоил урок, <CHARNAME>? Викония надёжно хранит свои секреты, как требует того её вера.~ [BD56327] */
  IF ~~ THEN EXTERN ~BDPFAUG~ 5
END

IF ~~ THEN BEGIN 38 // from:
  SAY #58174 /* ~Лучше знать своего врага, чем умереть в невежестве.~ [BD58174] */
  IF ~~ THEN EXTERN ~BDRAYPHU~ 19
END

IF ~~ THEN BEGIN 39 // from:
  SAY #56331 /* ~Викония принадлежит самой себе, дуэргар. Ты не можешь претендовать на неё.~ [BD56331] */
  IF ~~ THEN EXTERN ~BDPFAUG~ 10
END

IF ~~ THEN BEGIN 40 // from:
  SAY #42140 /* ~Ты бежишь... или я должна сказать ковыляешь... прочь от Сияющей Леди?~ [BD42140] */
  IF ~~ THEN EXTERN ~BDEDWIN~ 22
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN EXTERN ~BDCORWIJ~ 3
END

IF ~~ THEN BEGIN 41 // from:
  SAY #70475 /* ~Вы хотите, чтобы я стояла плечом к плечу с этой напыщенной жабой? Не бывать этому.~ */
  IF ~~ THEN GOTO 42
END

IF ~~ THEN BEGIN 42 // from: 41.0
  SAY #70476 /* ~Выбирай, <CHARNAME>, чья компания тебе тебе нужнее: моя, вичларан благородных Рашеменов, или этого напыщенного Красного Волшебника?~ */
  IF ~~ THEN REPLY #70477 /* ~Ты достойная союзница, Динахейр, но я не собираюсь отказываться от помощи тех, кто готов сражаться с Сияющей Леди.~ */ GOTO 43
  IF ~~ THEN REPLY #70478 /* ~Если это всё, из чего я могу выбирать - это не выбор вообще. Тэец! Лагерь Пламенного Кулака не так далеко отсюда. Если ты собираешься противостоять Сияющей Леди, тебе будут там рады.~ */ EXTERN ~BDEDWIN~ 43
  IF ~~ THEN REPLY #70479 /* ~Я не отвечаю на ультиматумы, ведьма. Прочь. Сейчас же.~ */ GOTO 43
END

IF ~~ THEN BEGIN 43 // from: 42.0 42.2
  SAY #70480 /* ~Да будет так. Когда опомнишься, найдешь меня с Пламенным Кулаком.~ */
  IF ~~ THEN DO ~SetGlobal("bd_edwin_talk_again","bd1000",1)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
ChangeAIScript("bdparty",DEFAULT)
LeaveParty()
~ EXIT
  IF ~  IsValidForPartyDialogue("Minsc")
~ THEN EXTERN ~BDMINSCJ~ 39
END

IF ~~ THEN BEGIN 44 // from:
  SAY #42156 /* ~«Шимпанзе с куриными мозгами», говоришь? Сейчас я кое-что метну в тебя, дьявольский тэйец!~ [BD42156] */
  IF ~~ THEN EXTERN ~BDEDWIN~ 23
  IF ~  IsValidForPartyDialogue("Minsc")
~ THEN EXTERN ~BDMINSCJ~ 40
END

IF ~~ THEN BEGIN 45 // from:
  SAY #42162 /* ~Ты пестрый василиск! Умри!~ [BD42162] */
  IF ~~ THEN EXTERN ~BDEDWIN~ 23
END

IF ~~ THEN BEGIN 46 // from:
  SAY #42189 /* ~Она хочет тебя убить? Возможно, она не злодейка, как мы думали.~ [BD42189] */
  IF ~~ THEN EXTERN ~BDEDWIN~ 33
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN EXTERN ~BDCORWIJ~ 3
END

IF ~~ THEN BEGIN 47 // from:
  SAY #42214 /* ~Давай уйдем отсюда, <CHARNAME>. Вонь от тэйца невыносима.~ [BD42214] */
  IF ~~ THEN EXTERN ~BDEDWIN~ 58
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN EXTERN ~BDCORWIJ~ 4
END

IF ~~ THEN BEGIN 48 // from:
  SAY #42266 /* ~У тебя больше терпения, чем у я.~ */
  IF ~~ THEN EXTERN ~BDEDWINJ~ 49
END

IF ~~ THEN BEGIN 49 // from:
  SAY #35651 /* ~Освободители блокируют нам проход. К этому всё и шло.~ [BD35651] */
  IF ~~ THEN EXTERN ~BDIVANN~ 0
  IF ~  IsValidForPartyDialogue("MKhiin")
~ THEN EXTERN ~BDMKHIIJ~ 0
  IF ~  IsValidForPartyDialogue("Safana")
~ THEN EXTERN ~BDSAFANJ~ 37
  IF ~  IsValidForPartyDialogue("Edwin")
~ THEN EXTERN ~BDEDWINJ~ 3
END

IF ~~ THEN BEGIN 50 // from:
  SAY #60746 /* ~А какой путь остаётся нам?~ */
  IF ~~ THEN EXTERN ~BDFSCOUT~ 2
END

IF ~~ THEN BEGIN 51 // from:
  SAY #39993 /* ~<CHARNAME>, нет. Ты не можешь доверять этому... ЭТОМУ.~ [BD39993] */
  IF ~~ THEN EXTERN ~BDBAELOT~ 32
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN EXTERN ~BDMINSCJ~ 135
END

IF ~~ THEN BEGIN 52 // from:
  SAY #40041 /* ~Минск? Ты плачешь?~ [BD40041] */
  IF ~~ THEN EXTERN ~BDMINSCJ~ 44
END

IF ~~ THEN BEGIN 53 // from:
  SAY #43179 /* ~Позволь мне немного подумать. Да, мне кажется, что это трио: сильный ветер, подвижная река и дерево на берегу.~ [BD43179] */
  IF ~~ THEN DO ~SetGlobal("bd_menhir_riddle_won","global",1)
~ EXTERN ~BDMENHI2~ 2
END

IF ~~ THEN BEGIN 54 // from:
  SAY #46606 /* ~Осторожнее, <CHARNAME>. Ты пугаешь этих людей, это не к добру.~ [BD46606] */
  IF ~~ THEN EXTERN ~BDELANDR~ 8
  IF ~  IsValidForPartyDialogue("MKHIIN")
~ THEN EXTERN ~BDMKHIIJ~ 11
END

IF ~~ THEN BEGIN 55 // from:
  SAY #46703 /* ~Это фэйр! Ударь его снизу, быстро!~ [BD46703] */
  IF ~~ THEN EXTERN ~BDELANDR~ 18
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN EXTERN ~BDMINSCJ~ 57
END

IF ~~ THEN BEGIN 56 // from:
  SAY #46729 /* ~Как и все живое, они стремятся создать условия, которые позволят их роду выжить. Они внушают страх, и этот страх питает их.~ [BD46729] */
  IF ~~ THEN EXTERN ~BDTHARAN~ 7
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN EXTERN ~BDMINSCJ~ 58
END

IF ~~ THEN BEGIN 57 // from:
  SAY #64771 /* ~Держи себя в руках, <CHARNAME>. Сияющую Леди защищают не только доспехи. Её окружает магическая защита от большинства атак.~ */
  IF ~~ THEN EXTERN ~BDCORWIJ~ 33
END

IF ~~ THEN BEGIN 58 // from:
  SAY #35714 /* ~Что ты будешь делать, <CHARNAME>?~ [BD35714] */
  IF ~~ THEN EXTERN ~BDCAELAR~ 7
END

IF ~  Global("bd_edwin_join","global",1)
IsValidForPartyDialogue("edwin")
~ THEN BEGIN 59 // from:
  SAY #42270 /* ~Ты приглашаешь эту змею к нам, <CHARNAME>? Ты потерял<PRO_HIMHER> рассудок?~ [BD42270] */
  IF ~~ THEN EXTERN ~BDEDWIN~ 57
  IF ~  InParty("edwin")
~ THEN EXTERN ~BDEDWINJ~ 8
END

IF ~~ THEN BEGIN 60 // from:
  SAY #42272 /* ~Мудрый избежит скорпиона. Так и нужно поступить с ним.~ [BD42272] */
  IF ~~ THEN EXTERN ~BDEDWIN~ 58
  IF ~  InParty("edwin")
~ THEN EXTERN ~BDEDWINJ~ 9
END

IF ~~ THEN BEGIN 61 // from:
  SAY #42278 /* ~Если таково твое желание, то я его уважаю. Всего хорошего и почаще оглядывайся.~ [BD42278] */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
ChangeAIScript("bdparty",DEFAULT)
DestroyAllFragileEquipment(ADAMANTINE)
LeaveParty()
~ EXIT
  IF ~  IsValidForPartyDialogue("minsc")
~ THEN DO ~ActionOverride("minsc",SetGlobal("bd_joined","locals",0))
ActionOverride("minsc",SetGlobal("bd_npc_camp","locals",1))
ActionOverride("minsc",ChangeAIScript("bdparty",DEFAULT))
ActionOverride("MINSC",DestroyAllFragileEquipment(ADAMANTINE))
ActionOverride("MINSC",LeaveParty())
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
ChangeAIScript("bdparty",DEFAULT)
DestroyAllFragileEquipment(ADAMANTINE)
LeaveParty()
~ EXIT
END

IF ~~ THEN BEGIN 62 // from:
  SAY #42295 /* ~Я... уважаю твое решение. Когда к тебе вернется здравый смысл, ищи меня в лагере. А пока, будь осторожнее.~ [BD42295] */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
ChangeAIScript("bdparty",DEFAULT)
DestroyAllFragileEquipment(ADAMANTINE)
LeaveParty()
~ EXIT
  IF ~  IsValidForPartyDialogue("minsc")
~ THEN DO ~ActionOverride("minsc",SetGlobal("bd_joined","locals",0))
ActionOverride("minsc",SetGlobal("bd_npc_camp","locals",1))
ActionOverride("minsc",ChangeAIScript("bdparty",DEFAULT))
ActionOverride("MINSC",DestroyAllFragileEquipment(ADAMANTINE))
ActionOverride("MINSC",LeaveParty())
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
ChangeAIScript("bdparty",DEFAULT)
DestroyAllFragileEquipment(ADAMANTINE)
LeaveParty()
~ EXIT
END

IF ~~ THEN BEGIN 63 // from:
  SAY #35930 /* ~От твоих слов вянут цветы, <CHARNAME>.~ [BD35930] */
  IF ~~ THEN EXTERN ~BDCORWIN~ 19
  IF ~  IsValidForPartyDialogue("MKHIIN")
~ THEN EXTERN ~BDMKHIIJ~ 2
END

IF ~  Global("bd_mdd018","global",2)
~ THEN BEGIN 64 // from:
  SAY #65437 /* ~Так что, Сияющая Леди не дитя Баала, как утверждали некоторые?~ [BD65437] */
  IF ~~ THEN REPLY #65438 /* ~Но она аасимар - её семья была затронута божеством, хотя и давно, в отличие от меня.~ */ GOTO 66
  IF ~~ THEN REPLY #65439 /* ~Если я никогда не увижу ещё одного ребёнка Баала - это уже будет слишком рано.~ */ GOTO 66
  IF ~~ THEN REPLY #65440 /* ~Нет... По крайней мере, если верить ей на слово.~ */ GOTO 65
END

IF ~~ THEN BEGIN 65 // from: 64.2
  SAY #65441 /* ~Ты думаешь, она лжёт о своём происхождении?~ [BD65441] */
  IF ~~ THEN REPLY #65442 /* ~Нет. Она делает всё, чтобы достичь своей цели, но я не вижу никаких причин ей лгать в этом случае.~ */ GOTO 66
  IF ~~ THEN REPLY #65443 /* ~Если бы она лгала, она бы преувеличивала свою божественность, а не пренебрегла ею, как она сделала.~ */ GOTO 66
  IF ~~ THEN REPLY #65444 /* ~Говорить правду врагу - мало пользы.~ */ GOTO 67
END

IF ~~ THEN BEGIN 66 // from: 64.0 64.1 65.0 65.1 67.0
  SAY #65445 /* ~Хотя в ней нет крови Баала, она есть в тебе. Я останусь с тобой в этом походе и посмотрю, как это может пролить свет на пророчества мудрого Алаундо.~ [BD65445] */
  IF ~~ THEN REPLY #65446 /* ~Я рад, что ты остаёшься со мной, Динахейр.~ */ GOTO 68
  IF ~~ THEN REPLY #65447 /* ~Поступай, как хочешь.~ */ GOTO 68
END

IF ~~ THEN BEGIN 67 // from: 65.2
  SAY #65448 /* ~У тебя ум более хитрый, чем у Сияющей Леди. Что можно получить, сказав правду врагу? Лучше спросить - что будет потеряно. Она, по её словам, аасимар - небесная кровь течёт по её венам.~ [BD65448] */
  IF ~~ THEN GOTO 66
END

IF ~~ THEN BEGIN 68 // from: 66.0 66.1
  SAY #65449 /* ~Веди, <CHARNAME>. Я последую за тобой.~ [BD65449] */
  IF ~~ THEN DO ~SetGlobal("bd_mdd018","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 69 // from:
  SAY #43621 /* ~Как пожелаешь.~ [BD43621] */
  IF ~~ THEN DO ~SetGlobal("BD_SDD200","GLOBAL",3)
SetGlobal("BD2100GL","GLOBAL",3)
SetGlobal("bd_sdd200_dyna","bd2100",1)
StartCutSceneMode()
ClearAllActions()
StartCutSceneEx("bdcutgl5",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 70 // from:
  SAY #41011 /* ~Минск! Ты что, забыл наш разговор о чувстве приличия и о том, что неплохо воспитать его в себе?~ [BD41011] */
  IF ~~ THEN EXTERN ~BDMINSCJ~ 66
END

IF ~~ THEN BEGIN 71 // from:
  SAY #51628 /* ~Ты, безусловно, мудр. Мы не можем допустить, чтобы эти разбойники буйствовали по земле.~ [BD51628] */
  IF ~~ THEN EXTERN ~BDMURS~ 56
END

IF ~~ THEN BEGIN 72 // from:
  SAY #51277 /* ~Твоя игра выглядит просто гениальной.~ [BD51277] */
  IF ~~ THEN EXTERN ~BDTRISTI~ 15
END

IF ~~ THEN BEGIN 73 // from:
  SAY #58226 /* ~Другие искатели приключений родом из Рашемена! Это очень редкая удача.~ [BD58226] */
  IF ~~ THEN EXTERN ~BDRIGAH~ 3
END

IF ~~ THEN BEGIN 74 // from:
  SAY #52496 /* ~Я Динахейр, вичларан Рашеменов. Моего стража, Минска из ложи Ледяного Дракона-Берсерка, сейчас нет с нами. Его исключительная храбрость часто затмевает ему разум, и он слишком быстро мчится в битву.~ [BD52496] */
  IF ~~ THEN EXTERN ~BDRIGAH~ 6
END

IF ~~ THEN BEGIN 75 // from:
  SAY #52506 /* ~Мы здесь. Я Динахейр, вичларан Рашеменов и путешественница, как и ты. Это Минск, мой телохранитель из ложи Ледяного Дракона-Берсерка.~ [BD52506] */
  IF ~~ THEN EXTERN ~BDMINSCJ~ 70
END

IF ~~ THEN BEGIN 76 // from:
  SAY #52513 /* ~Нас представили? Я Динахейр, вичларан Рашеменов. Это мой телохранитель, Минск из ложи Ледяного Дракона-Берсерка.~ [BD52513] */
  IF ~~ THEN EXTERN ~BDMINSCJ~ 70
END

IF ~~ THEN BEGIN 77 // from:
  SAY #52516 /* ~Я бы хотела остаться и поговорить с тобой, сестра моя. Прошло много времени с тех пор, как я разговаривала с кем-то из наших краёв, кроме Минска.~ [BD52516] */
  IF ~~ THEN EXTERN ~BDJULANN~ 20
END

IF ~~ THEN BEGIN 78 // from:
  SAY #52523 /* ~Что они могут предложить? У Сияющей Леди нет ничего, кроме безумия и иллюзий! Как ты можешь думать о том, чтобы присоединиться к ней?~ [BD52523] */
  IF ~~ THEN EXTERN ~BDJULANN~ 22
END

IF ~~ THEN BEGIN 79 // from:
  SAY #52531 /* ~На вид освободители кажутся привлекательными, но внутри они гадкие, как змеи. Не дай себя обмануть, сестра.~ [BD52531] */
  IF ~~ THEN EXTERN ~BDJULANN~ 25
END

IF ~~ THEN BEGIN 80 // from:
  SAY #52537 /* ~Ты должна доверять сестре-вичларан, Джуланн. Освободительный поход — не то, чем кажется. Он разорвал эту землю на части!~ [BD52537] */
  IF ~~ THEN EXTERN ~BDJULANN~ 27
END

IF ~~ THEN BEGIN 81 // from:
  SAY #52542 /* ~Не могу поверить в то, что слышу. <CHARNAME>. Тебе следует помочь моей подруге ведьме. Нам нужны доказательства злодеяний освободителей и как можно скорее, пока она не поклялась служить Сияющей Леди.~ [BD52542] */
  IF ~~ THEN EXTERN ~BDJULANN~ 30
END

IF ~~ THEN BEGIN 82 // from:
  SAY #52611 /* ~Ты должна, сестра моя. Доказательство прямо перед твоими глазами.~ [BD52611] */
  IF ~~ THEN EXTERN ~BDJULANN~ 39
END

IF ~~ THEN BEGIN 83 // from:
  SAY #52625 /* ~Прошу тебя, Джуланн, доверься этой женщине, как и я. Уверяю, она говорит правду.~ [BD52625] */
  IF ~~ THEN EXTERN ~BDJULANN~ 40
  IF ~  CheckStatLT(Player1,14,INT)
~ THEN EXTERN ~BDJULANN~ 45
END

IF ~~ THEN BEGIN 84 // from:
  SAY #52635 /* ~Не делай этого, Ригах! Мы всё ещё можем заставить её прозреть!~ [BD52635] */
  IF ~~ THEN EXTERN ~BDJULANN~ 43
END

IF ~  Global("BD_SDD317_WYRMS","BD5100",0)
~ THEN BEGIN 85 // from:
  SAY #41579 /* ~Что такое я чувствую? Боль и скорбь сосредоточились где-то неподалеку отсюда.~ [BD41579] */
  IF ~~ THEN DO ~SetGlobal("BD_SDD317_WYRMS","BD5100",1)
~ EXIT
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN EXTERN ~BDMINSCJ~ 85
END

IF ~~ THEN BEGIN 86 // from:
  SAY #51816 /* ~Это был ты и только ты один. Наши союзники не хотят рисковать нашими жизнями.~ [BD51816] */
  IF ~~ THEN EXIT
  IF ~  !Global("bd_sdd420_barrel","myarea",0)
~ THEN EXTERN ~BDBWOOSH~ 0
  IF ~  IsValidForPartyDialogue("SAFANA")
~ THEN EXTERN ~BDSAFANJ~ 207
END

IF ~~ THEN BEGIN 87 // from:
  SAY #36147 /* ~Придержи язык, гном. У нас много дел.~ [BD36147] */
  IF ~~ THEN EXTERN ~BDNEERAJ~ 312
END

IF ~~ THEN BEGIN 88 // from:
  SAY #47430 /* ~Полуэльфийка права - нам стоит отойти от неё. Немедленно.~ [BD47430] */
  IF ~~ THEN EXIT
  IF ~  IsValidForPartyDialogue("glint")
~ THEN EXTERN ~BDGLINTJ~ 209
END

IF ~~ THEN BEGIN 89 // from:
  SAY #42692 /* ~Какое это имеет значение? От него несет кровью и предательством. Он там, где ему и место.~ [BD42692] */
  IF ~~ THEN EXTERN ~BDDORN~ 42
END

IF ~~ THEN BEGIN 90 // from:
  SAY #42528 /* ~Какая разница? От этого несет кровью и предательством. Он там, где ему и место.~ [BD42528] */
  IF ~~ THEN EXTERN ~BDDORN~ 24
END

IF ~~ THEN BEGIN 91 // from:
  SAY #43453 /* ~Это темная магия, <CHARNAME>. Энергия камня начнет увеличиваться, ослабляя сильных и ударяя по слабым. Чтобы спасти всех в Бриджфорте, нам нужно оригинальное заклинание чародея.~ [BD43453] */
  IF ~~ THEN EXTERN ~BDBF2~ 3
  IF ~  IsValidForPartyDialogue("KHALID")
~ THEN EXTERN ~BDKHALID~ 74
END

IF ~~ THEN BEGIN 92 // from:
  SAY #47204 /* ~Ты единственный стонущий здесь, маленький Гоблин.~ [BD47204] */
  IF ~~ THEN DO ~SetGlobal("BD_POINT2","BD0114",1)
~ EXIT
  IF ~  IsValidForPartyDialogue("MKHIIN")
~ THEN EXTERN ~BDMKHIIJ~ 15
END

IF ~  Dead("BDYMORI")
AreaCheck("BD2000")
Global("KNOW_VELSHAROON","GLOBAL",0)
NearLocation(Myself,4089,408,10)
~ THEN BEGIN 93 // from:
  SAY #50060 /* ~Из всех невыразимых... это возмутительно. Возмутительно!~ [BD50060] */
  IF ~~ THEN REPLY #50061 /* ~Что такое, Динахейр?~ */ GOTO 94
  IF ~~ THEN REPLY #50062 /* ~Это всего лишь нежить. Они мертвы... снова... сейчас.~ */ GOTO 94
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN REPLY #50063 /* ~Ты выглядишь расстроенной.~ */ EXTERN ~BDMINSCJ~ 60
  IF ~  !IsValidForPartyDialogue("MINSC")
~ THEN REPLY #50063 /* ~Ты выглядишь расстроенной.~ */ GOTO 94
END

IF ~~ THEN BEGIN 94 // from: 93.0 93.1 93.3
  SAY #50064 /* ~Эти знамения Лорда Забытых, божества, воскресшего из рядов Красных Волшебников. Его имя Велшарун, и тебе стоит следить за одним из верующих в его: призывающего мертвых, некромантом.~ [BD50064] */
  IF ~~ THEN DO ~SetGlobal("KNOW_VELSHAROON","GLOBAL",1)
~ UNSOLVED_JOURNAL #50534 /* ~Забота о мёртвых

Мне стоит вернуться в Бриджфорт и поговорить с Джунией.

В лесу мне посчастливилось найти тело Юмори, которое было изуродованно, как часть какого-то тёмного ритуала. Похоже на то, что священник Велшаруна, лорд покинутого склепа, устроил западню для меня и использовал тело Юмори в качестве приманки. Мне стоит снова поговорить с Джунией.~ */ EXIT
END

IF ~~ THEN BEGIN 95 // from:
  SAY #50091 /* ~Последовательница гнусного Архимага Некромантии! Твои грязные интриги будут раскрыты!~ [BD50091] */
  IF ~~ THEN EXTERN ~BDJUNIA~ 34
END

IF ~~ THEN BEGIN 96 // from:
  SAY #50813 /* ~Куриные перья используются в заклинании, чтобы сделать тебя лёгким, как пух. Ты никогда не падал со скалы за всё то время, что я тебя знаю, поэтому я не удосужилась вспомнить это.~ [BD50813] */
  IF ~~ THEN EXTERN ~BDDOGW01~ 3
END

IF ~~ THEN BEGIN 97 // from:
  SAY #47465 /* ~Я могу придумать другой способ. По правде говоря, несколько других способов. Твоя нехватка воображения меня огорчает.~ [BD47465] */
  IF ~~ THEN EXTERN ~BDLEOPAS~ 1
END

IF ~~ THEN BEGIN 98 // from:
  SAY #47609 /* ~Это следопыт, обвинивший другого следопыта в предательстве Освободительного похода. Безусловно ты это помнишь? Ты должен выяснить правду и сообщить об этом Леопасу.~ [BD47609] */
  IF ~~ THEN EXTERN ~BDVALIS~ 11
END

IF ~~ THEN BEGIN 99 // from:
  SAY #37175 /* ~Я ожидал от тебя лучшего, <CHARNAME>. Даже не знаю почему.~ [BD37175] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 100 // from:
  SAY #37257 /* ~Пешки? Ты думаешь, что мы играем в игру? Это были люди, которыми ты пожертвовал<PRO_HIMHER>!~ [BD37257] */
  IF ~~ THEN EXTERN ~BDKHALIJ~ 34
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN EXTERN ~BDMINSCJ~ 82
END

IF ~~ THEN BEGIN 101 // from:
  SAY #45046 /* ~Я думаю, это рой пчёл весной.~ [BD45046] */
  IF ~~ THEN EXTERN ~BDVIDYAD~ 10
END

IF ~~ THEN BEGIN 102 // from:
  SAY #37823 /* ~Наконец-то лучи солнца пробились через облака...~ [BD37823] */
  IF ~~ THEN EXTERN ~BDBELBEN~ 16
END

IF ~~ THEN BEGIN 103 // from:
  SAY #37843 /* ~Это время, Минска. Поступай, как хочешь.~ [BD37843] */
  IF ~  Gender(Player1,FEMALE)
~ THEN DO ~ActionOverride("bdhepher",Enemy())
ActionOverride("bdesseri",Enemy())
ActionOverride("bdolvena",Enemy())
ActionOverride("cutspy",DestroySelf())
DisplayStringHead("bdhepher",37838)
~ EXIT
  IF ~  Gender(Player1,MALE)
~ THEN DO ~ActionOverride("bdhepher",Enemy())
ActionOverride("bdesseri",Enemy())
ActionOverride("bdolvena",Enemy())
ActionOverride("cutspy",DestroySelf())
DisplayStringHead("bdhepher",46374)
~ EXIT
END

IF ~~ THEN BEGIN 104 // from:
  SAY #65123 /* ~Божественная кровь течёт по венам нашей подруги. Само её тело является источником силы.~ [BD65123] */
  IF ~~ THEN EXTERN ~BDCAELAR~ 42
END

IF ~~ THEN BEGIN 105 // from:
  SAY #41044 /* ~Божественная кровь течет в венах нашего друга. Его плоть сама по себе является источником огромной силы.~ [BD41044] */
  IF ~~ THEN EXTERN ~BDCAELAR~ 42
END

IF ~~ THEN BEGIN 106 // from:
  SAY #60458 /* ~Хотя ты и прав, провоцировать и без того разъярённого орога, заявляя, что ему слабо оторвать тебе голову, может быть не самой разумной идеей.~ [BD60458] */
  IF ~~ THEN EXTERN ~BDGRIMGO~ 3
END

IF ~~ THEN BEGIN 107 // from:
  SAY #38753 /* ~С тобой я всегда попадаю в такие интересные места, <CHARNAME>.~ [BD38753] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 108 // from:
  SAY #58090 /* ~Приятно знать, что ты так высоко ценишь нашу дружбу.~ [BD58090] */
  IF ~  RandomNum(4,1)
~ THEN EXTERN ~BDTHRIX~ 70
  IF ~  RandomNum(4,2)
~ THEN EXTERN ~BDTHRIX~ 71
  IF ~  RandomNum(4,3)
~ THEN EXTERN ~BDTHRIX~ 72
  IF ~  RandomNum(4,4)
~ THEN EXTERN ~BDTHRIX~ 73
  IF ~  !Global("BD_NumInParty","bd4500",1)
!Global("BD_NumInParty","bd4500",2)
!Global("BD_NumInParty","bd4500",3)
!Global("BD_NumInParty","bd4500",4)
~ THEN EXTERN ~BDTHRIX~ 114
END

IF ~~ THEN BEGIN 109 // from:
  SAY #41682 /* ~<CHARNAME>, нет! Ты не можешь допустить этого! Я не позволю.~ [BD41682] */
  IF ~  RandomNum(4,1)
~ THEN EXTERN ~BDTHRIX~ 82
  IF ~  RandomNum(4,2)
~ THEN EXTERN ~BDTHRIX~ 83
  IF ~  RandomNum(4,3)
~ THEN EXTERN ~BDTHRIX~ 84
  IF ~  RandomNum(4,4)
~ THEN EXTERN ~BDTHRIX~ 85
  IF ~  !Global("BD_NumInParty","bd4500",1)
!Global("BD_NumInParty","bd4500",2)
!Global("BD_NumInParty","bd4500",3)
!Global("BD_NumInParty","bd4500",4)
~ THEN EXTERN ~BDTHRIX~ 114
END

IF ~~ THEN BEGIN 110 // from:
  SAY #39001 /* ~Говори за себя.~ [BD39001] */
  IF ~~ THEN EXTERN ~BDEDWINJ~ 85
END

IF ~~ THEN BEGIN 111 // from:
  SAY #41702 /* ~Ты не заберешь меня, дьявол!~ [BD41702] */
  IF ~~ THEN DO ~SetGlobal("bd_thrix_won","global",1)
~ EXTERN ~BDTHRIX~ 140
END

IF ~  !Global("bd_thrix_mark_dynaheir","global",1)
Global("BD_Sacrifice_Dynaheir","bd4500",1)
GlobalLT("bd_plot","global",550)
~ THEN BEGIN 112 // from:
  SAY #41709 /* ~Я сама себе хозяйка, <CHARNAME>. Если ты еще раз распорядишься мною, как вещью, поставив на кон, то пожалеешь об этом.~ [BD41709] */
  IF ~~ THEN DO ~SetGlobal("BD_Sacrifice_Dynaheir","bd4500",3)
~ EXIT
END

IF ~  Global("bd_thrix_mark_dynaheir","global",1)
Global("BD_Sacrifice_Dynaheir","bd4500",1)
GlobalLT("bd_plot","global",550)
~ THEN BEGIN 113 // from:
  SAY #70001 /* ~Если бы мы не были в Девяти Адах, я бы наградил тебя крепким словцом за это, <CHARNAME>. Но сейчас у нас есть дела по важнее. Когда будет свободное время, мы должны обсудить это дьявольское обещание.~ */
  IF ~~ THEN DO ~SetGlobal("BD_Sacrifice_Dynaheir","bd4500",3)
~ EXIT
END

IF ~~ THEN BEGIN 114 // from:
  SAY #39232 /* ~За это время мы все многое узнали.~ [BD39232] */
  IF ~~ THEN EXTERN ~BDCAELAR~ 81
END

IF ~~ THEN BEGIN 115 // from:
  SAY #39333 /* ~Разлом между мирами закрыт.~ [BD39333] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 116 // from:
  SAY #39405 /* ~Мне до сих пор трудно в это поверить... но всё перед глазами. Или меня одурачили? Ты пролил<PRO_HIMHER> невинную кровь и впустил<PRO_HIMHER> зло в самое сердце.~ [BD39405] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 117 // from:
  SAY #39744 /* ~Я уже думала, что никогда тебя не увижу, <CHARNAME>. Учитывая то, что мне известно, я бы предпочла именно это. Тебе повезло иметь опору, такую упорную, как Имоен.~ [BD39744] */
  IF ~~ THEN EXIT
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN GOTO 118
END

IF ~~ THEN BEGIN 118 // from: 117.1
  SAY #39745 /* ~Если бы не она, ни я, ни Минск не пошли бы искать тебя, и уж точно бы не стали помогать избежать правосудия.~ [BD39745] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 119 // from:
  SAY #39757 /* ~Имоен? Это ты организовала освобождение?~ [BD39757] */
  IF ~~ THEN EXTERN ~BDIMOEN~ 123
END

IF ~~ THEN BEGIN 120 // from:
  SAY #39775 /* ~С ней бы ты не попал<PRO_HIMHER> в заключение, а невинная девочка осталась бы жива.~ [BD39775] */
  IF ~~ THEN EXTERN ~BDIMOEN~ 127
END

IF ~  GlobalGT("bd_plot","global",599)
GlobalLT("bd_plot","global",685)
~ THEN BEGIN 121 // from:
  SAY #39783 /* ~Ты на свободе. Что ты хочешь от нас теперь?~ [BD39783] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 122 // from:
  SAY #39791 /* ~Туман... это более, чем туман, он притупляет ум...~ [BD39791] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 123 // from:
  SAY #39792 /* ~Эти тени... Не могу разглядеть их...~ [BD39792] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 124 // from:
  SAY #39793 /* ~Мир исчезает...~ [BD39793] */
  IF ~~ THEN EXTERN ~BDMINSCJ~ 113
END

IF ~~ THEN BEGIN 125 // from:
  SAY #40196 /* ~Мы не можем убивать невинных друидов!~ */
  IF ~~ THEN EXTERN ~BDJAMVEN~ 30
END

IF ~~ THEN BEGIN 126 // from:
  SAY #40198 /* ~Не думала, что ты поступишь так эгоистично, <CHARNAME>. Мы ведь можем помочь этим землям.~ */
  IF ~~ THEN EXTERN ~BDCHORST~ 11
END

IF ~~ THEN BEGIN 127 // from:
  SAY #40905 /* ~Ты оказал<PRO_HIMHER> этим людям хорошую услугу, <CHARNAME>. Прими с уважением их благодарность.~ [BD40905] */
  IF ~~ THEN EXTERN ~BDJAMVEN~ 27
END

IF ~~ THEN BEGIN 128 // from:
  SAY #40686 /* ~Сахуагины ушли. Им должно быть надоело это место.~ */
  IF ~~ THEN DO ~Kill("bdgfguax")
~ EXIT
  IF ~  IsValidForPartyDialogue("mkhiin")
~ THEN EXTERN ~BDMKHIIJ~ 124
  IF ~  IsValidForPartyDialogue("safana")
~ THEN EXTERN ~BDSAFANJ~ 112
END

IF ~~ THEN BEGIN 129 // from:
  SAY #50315 /* ~У тебя слабое представление, полуорк. Мы должны знать врага, если мы хотим победить его.~ [BD50315] */
  IF ~~ THEN EXTERN ~BDDORNJ~ 149
END

IF ~~ THEN BEGIN 130 // from:
  SAY #48038 /* ~Этот молодой мужчина кажется более умным, чем другие. Позволь мне взглянуть на твою ауру, солдат... я вижу в твоих способностях большой потенциал. Возможно, тебе стоит тренироваться с магией вместо стали.~ [BD48038] */
  IF ~~ THEN DO ~IncrementGlobal("BD_FIGHTERS_SKILL","BD3000",1)
SetGlobal("bd_sdd301_garrold_skill","global",1)
~ EXTERN ~BDGARROL~ 3
END

IF ~  Global("bd_dynaheir_reputation_warning","GLOBAL",1)
~ THEN BEGIN 131 // from:
  SAY #60519 /* ~Я должна поговорить с тобой, <CHARNAME>. Я всё больше и больше... обеспокоен тем, что ты сделал, и тем, что ты позволил сделать другим. Между добром и злом пролегает незримая черта, и ты вот-вот пересечёшь её.~ [BD60519] */
  IF ~~ THEN REPLY #60520 /* ~Спасибо, что поделилась со мной своими страхами, Динахейр. Конечно, ты права. Я попробую измениться - только потерпи немного, прошу тебя.~ */ DO ~SetGlobal("bd_dynaheir_reputation_warning","GLOBAL",2)
~ GOTO 132
  IF ~~ THEN REPLY #60521 /* ~Иногда бывает так, что зло - самый эффективный способ для достижения благих целей.~ */ DO ~SetGlobal("bd_dynaheir_reputation_warning","GLOBAL",2)
~ GOTO 133
  IF ~~ THEN REPLY #60522 /* ~Мне кажется, я уже давно пересёк эту черту...~ */ DO ~SetGlobal("bd_dynaheir_reputation_warning","GLOBAL",2)
~ GOTO 134
  IF ~~ THEN REPLY #60523 /* ~То, что ты зовешь злым, я зову удобным. Если это проблема для тебя, смирись или проваливай.~ */ DO ~SetGlobal("bd_dynaheir_reputation_warning","GLOBAL",2)
~ GOTO 135
  IF ~~ THEN REPLY #60524 /* ~Считаешь, что можешь судить меня, ведьма? Нет, нет, я не позволю тебе. Убирайся.~ */ DO ~SetGlobal("bd_dynaheir_reputation_warning","GLOBAL",2)
~ GOTO 136
END

IF ~~ THEN BEGIN 132 // from: 131.0 133.0
  SAY #60525 /* ~В тебе живёт тьма. Ты должен быть крайне осторожен, иначе она неизбежно поглотит тебя. Я не хотел бы, чтобы это произошло, но, в конце концов, только ты можешь предотвратить это.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 133 // from: 131.1
  SAY #60526 /* ~Ха! Кто сейчас говорит со мной? Ты, <CHARNAME> или Каэлар? Уверен, она привела бы такие же доводы в своё оправдание.~ */
  IF ~~ THEN GOTO 132
END

IF ~~ THEN BEGIN 134 // from: 131.2
  SAY #60527 /* ~В этом нет ничего смешного. Помяни моё слово. В тебе живёт тьма. И если ты не будешь осторожен, она поглотит тебя. Я не хотел бы, чтобы это произошло, но только ты можешь предотвратить это. Если ты встанешь на её сторону, у меня не будет другого выбора, кроме как покинуть тебя. Не заставляй меня сомневаться. Я больше не стану предупреждать тебя.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 135 // from: 131.3
  SAY #60528 /* ~Если это твой выбор, я уважаю его. Прощай.~ */
  IF ~~ THEN DO ~ChangeAIScript("",DEFAULT)
DestroyAllFragileEquipment(ADAMANTINE)
LeaveParty()
EscapeArea()
~ EXIT
  IF ~  IsValidForPartyDialogue("Minsc")
~ THEN DO ~ChangeAIScript("",DEFAULT)
DestroyAllFragileEquipment(ADAMANTINE)
LeaveParty()
EscapeArea()
~ EXTERN ~BDMINSCJ~ 130
END

IF ~~ THEN BEGIN 136 // from: 131.4
  SAY #60530 /* ~Хочешь, чтобы я ушёл? Хорошо. Но помяни мои слова, дитя Баала - ты пожалеешь об этом.~ */
  IF ~~ THEN DO ~ChangeAIScript("",DEFAULT)
DestroyAllFragileEquipment(ADAMANTINE)
LeaveParty()
EscapeArea()
~ EXIT
  IF ~  IsValidForPartyDialogue("Minsc")
~ THEN DO ~ChangeAIScript("",DEFAULT)
DestroyAllFragileEquipment(ADAMANTINE)
LeaveParty()
EscapeArea()
~ EXTERN ~BDMINSCJ~ 130
END

IF ~~ THEN BEGIN 137 // from:
  SAY #60507 /* ~Ты ступаешь по тёмной дорожке, <CHARNAME>. Будь осторожнее, чтобы не сбиться с пути...~ */
  IF ~~ THEN DO ~ChangeAIScript("",DEFAULT)
DestroyAllFragileEquipment(ADAMANTINE)
LeaveParty()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 138 // from:
  SAY #60518 /* ~Придёт время, и ты пожалеешь об этом, <CHARNAME>, раньше, чем ты думаешь. Пойдём, Минск, оставим этого злодея на произвол <PRO_HISHER> судьбы.~ */
  IF ~~ THEN DO ~SetGlobal("bd_npc_camp","locals",1)
SetGlobal("bd_joined","locals",0)
ChangeAIScript("bdparty",DEFAULT)
JumpToObject("minsc")
DestroyAllFragileEquipment(ADAMANTINE)
LeaveParty()
~ EXIT
END

IF ~~ THEN BEGIN 139 // from:
  SAY #61031 /* ~А ты не можешь придумать нам занятие получше, чем сидеть всю ночь без дела в какой-нибудь таверне?~ [BD61031] */
  IF ~~ THEN EXTERN ~BDSCHAEL~ 198
END

IF ~~ THEN BEGIN 140 // from:
  SAY #61142 /* ~Здесь явно что-то происходит. Давай, Байзон, время отвести душу, рассказывай, что беспокоит тебя.~ [BD61142] */
  IF ~~ THEN EXTERN ~BDBYZON~ 6
END

IF ~~ THEN BEGIN 141 // from:
  SAY #39993 /* ~<CHARNAME>, нет. Ты не можешь доверять этому... ЭТОМУ.~ [BD39993] */
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN EXTERN ~BDMINSCJ~ 135
  IF ~  !IsValidForPartyDialogue("MINSC")
~ THEN EXTERN ~BDBAELOT~ 32
END

IF ~~ THEN BEGIN 142 // from:
  SAY #63826 /* ~Ты дашь этой мерзости то, что он хочет? Ты сошёл с ума!~ [BD63826] */
  IF ~~ THEN EXTERN ~BDCOLDH~ 24
  IF ~  IsValidForPartyDialogue("safana")
~ THEN EXTERN ~BDSAFANJ~ 248
END

IF ~~ THEN BEGIN 143 // from:
  SAY #63828 /* ~Я не это имела ввиду, и ты прекрасно это знаешь.~ [BD63828] */
  IF ~~ THEN EXTERN ~BDCOLDH~ 24
END

IF ~~ THEN BEGIN 144 // from:
  SAY #52624 /* ~Прошу тебя, Джуланн, доверься этому мужчине, как и я. Уверяю, он говорит правду.~ [BD52624] */
  IF ~~ THEN EXTERN ~BDJULANN~ 40
  IF ~  CheckStatLT(Player1,14,INT)
~ THEN EXTERN ~BDJULANN~ 45
END
