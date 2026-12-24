// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDSLUG.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDSLUG~

IF ~  AreaCheck("bd4000")
GlobalLT("bd_plot","global",440)
~ THEN BEGIN 0 // from:
  SAY #65721 /* ~Громи сияющих!~ [BD65721] */
  IF ~~ THEN EXIT
  IF ~  GlobalLT("BD_OgreReinforcements","global",2)
~ THEN DO ~SetGlobal("BD_OgreReinforcements","global",2)
AddJournalEntry(65730,INFO)
~ EXIT
END

IF ~  AreaCheck("bd4000")
!GlobalLT("bd_plot","global",440)
~ THEN BEGIN 1 // from:
  SAY #66679 /* ~Ха! Сияющие хорошо бегут!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("BD_DungeonSlug","GLOBAL",0)
~ THEN BEGIN 2 // from:
  SAY #51818 /* ~Уходи, <PRO_RACE>. Моя с тобой не говорить.~ */
  IF ~~ THEN REPLY #51819 /* ~Кто ты?~ */ GOTO 5
  IF ~~ THEN REPLY #51820 /* ~Что ты тут делаешь?~ */ GOTO 5
  IF ~~ THEN REPLY #51821 /* ~Я чувствую тоже самое к тебе, огр. Наслаждайся своим заключением.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.2 6.3 7.2 8.4 8.9
  SAY #51822 /* ~*БЕЛЛЛЧ*~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 4 // from:
  SAY #51823 /* ~Почему тебя это волнует? Ты за пределами клетки, мы в клетке.~ */
  IF ~~ THEN REPLY #51824 /* ~Шучу я. Кто ты?~ */ GOTO 5
  IF ~~ THEN REPLY #51825 /* ~Как ты попал в клетку?~ */ GOTO 5
  IF ~~ THEN REPLY #51826 /* ~Хороший аргумент. Я тогда пойду.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 2.0 2.1 4.0 4.1 4.2
  SAY #51827 /* ~Почему тебя это волнует? Ты за пределами клетки, мы в клетке. Эх. Неважно. Моя Слаг, лидер группы огров. Мы живём в пещерах. Выходим за пределы пещеры, берём то, что нам нужно, убиваем тех, кого хотим. Хорошая жизнь.~ [BD51827] */
  IF ~  Global("BD_MursAlly","GLOBAL",1)
~ THEN REPLY #51828 /* ~Ты Слаг? Супруг Мурс?~ */ GOTO 12
  IF ~  IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #51829 /* ~Как гадко. Ты заслужил быть в клетке.~ */ EXTERN ~BDSAFANJ~ 85
  IF ~  !IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #51829 /* ~Как гадко. Ты заслужил быть в клетке.~ */ GOTO 6
  IF ~~ THEN REPLY #51830 /* ~Похоже на то.~ */ GOTO 6
  IF ~~ THEN REPLY #51831 /* ~Ты можешь перестать болтать. Прощай, огр. Мы больше не встретимся.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.2 5.3 5.4
  SAY #51833 /* ~Слаг лучший бандит в лесу! Зарабатывает много золота, имеет сильную супругу. Затем приходят сияющие. Изгнали нас из туннелей. Убили некоторых. Захватили в плен.~ */
  IF ~  Global("BD_MursAlly","GLOBAL",1)
~ THEN REPLY #51834 /* ~Ты говоришь, что твоё имя Слаг? Случайно, твоя супруга не Мурс?~ */ GOTO 12
  IF ~~ THEN REPLY #51835 /* ~Трагическая и слишком распространённая история в наши дни. Возможно, мы можем помочь друг другу.~ */ GOTO 7
  IF ~~ THEN REPLY #51836 /* ~Ты жил в этих туннелях, да? Возможно, ты сможешь помочь мне.~ */ GOTO 7
  IF ~~ THEN REPLY #51837 /* ~Лучший бандит Высокой Топи, оказавшийся в клетке освободителей? Какая жалость. Удачи тебе, огр. Тебе она понадобится.~ */ GOTO 3
END

IF ~~ THEN BEGIN 7 // from: 6.1 6.2
  SAY #51838 /* ~Что ты имеешь в виду?~ */
  IF ~~ THEN REPLY #51839 /* ~Если бы я освободил тебя, мог бы ты оказать мне помощь в туннелях, которые когда-то ты называл своим домом?~ */ GOTO 8
  IF ~~ THEN REPLY #51840 /* ~Ты внутри клетки, я снаружи её. Я мог бы выпустить тебя за определённую сумму.~ */ GOTO 8
  IF ~~ THEN REPLY #51841 /* ~Должно быть, я сошёл с ума, подумав, что существо, как ты, может мне помочь. Прощай, огр.~ */ GOTO 3
END

IF ~~ THEN BEGIN 8 // from: 7.0 7.1
  SAY #51842 /* ~Зачем Слагу доверять <PRO_RACE>? Твои подобные посадили меня сюда. Маленькие расы подлые и хитрые.~ */
  IF ~  CheckStatGT(Player1,14,CHR)
~ THEN REPLY #51843 /* ~К сожалению, это чаще всего именно так. Но мы разделяем одно и тоже желание - уничтожение Освободительного похода. Безусловно, мы найдём общий язык против общего врага?~ */ GOTO 10
  IF ~  CheckStatLT(Player1,15,CHR)
~ THEN REPLY #51843 /* ~К сожалению, это чаще всего именно так. Но мы разделяем одно и тоже желание - уничтожение Освободительного похода. Безусловно, мы найдём общий язык против общего врага?~ */ GOTO 11
  IF ~  Class(Player1,THIEF_ALL)
~ THEN REPLY #51844 /* ~Ты же не хочешь вернуться обратно в Освободительный поход? Они убили твой народ и взяли то, что было вашим. Я могу помочь тебе отомстить.~ */ GOTO 10
  IF ~  OR(2)
Kit(Player1,BARBARIAN)
Race(Player1,HALFORC)
~ THEN REPLY #51845 /* ~Ты называешь меня маленьким? Посмотри, посмотри на мои мускулы! Я убью освободителей, которые заточили тебя здесь, можешь на это рассчитывать. Вопрос только в том, что будешь делать ты, когда это произойдёт.~ */ GOTO 10
  IF ~  Race(Player1,DWARF)
~ THEN REPLY #51846 /* ~Ты думаешь, что я маленький? Пошёл ты. Теперь ты сам по себе.~ */ GOTO 3
  IF ~  Class(Player1,MAGE_ALL)
~ THEN REPLY #51847 /* ~Возможно, заклинание, чтобы укрепить тебя и твоих союзников, докажет мои добрые намерения?~ */ GOTO 10
  IF ~  Class(Player1,CLERIC_ALL)
~ THEN REPLY #51848 /* ~Позволь мне продемонстрировать свои добрые намерения, исцелив тебя и твоих союзников.~ */ GOTO 10
  IF ~  CheckStatGT(Player1,16,CHR)
~ THEN REPLY #51850 /* ~Ты можешь остаться здесь и гнить или принять мою помощь. Так какое твоё решение?~ */ GOTO 10
  IF ~  CheckStatLT(Player1,17,CHR)
~ THEN REPLY #51850 /* ~Ты можешь остаться здесь и гнить или принять мою помощь. Так какое твоё решение?~ */ GOTO 11
  IF ~~ THEN REPLY #51851 /* ~Я протягиваю тебе свою руку, а ты по ней бьёшь. Быть по сему. Наслаждайся заточением, огр, как я буду наслаждаться свободой.~ */ GOTO 3
END

IF ~  False()
~ THEN BEGIN 9 // from:
  SAY #51852 /* ~Да, так и есть! Глупые люди.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 8.0 8.2 8.3 8.5 8.6 8.7 9.0
  SAY #51853 /* ~Сначала выпусти огров. ПОТОМ Слаг поможет тебе.~ */
  IF ~~ THEN DO ~AddJournalEntry(61518,QUEST)
SetGlobal("BD_SlugTrustsPC","GLOBAL",1)
SetGlobal("BD_DungeonSlug","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 8.1 8.8
  SAY #51854 /* ~Слаг поможет тебе... ПОСЛЕ того, как ты отпустишь огров.~ */
  IF ~~ THEN DO ~AddJournalEntry(61518,QUEST)
SetGlobal("BD_SlugTrustsPC","GLOBAL",0)
SetGlobal("BD_DungeonSlug","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 5.0 6.0
  SAY #51855 /* ~Ты знаешь Мурс?~ */
  IF ~~ THEN REPLY #51856 /* ~Да. Я встретил её в лагере возле входа в пещеру. Я смог ей помочь.~ */ GOTO 13
  IF ~~ THEN REPLY #51857 /* ~Она около двух с половиной метров в высоту, лысая, телосложение похоже на кирпичный сортир? О да, я её знаю.~ */ GOTO 13
  IF ~~ THEN REPLY #51858 /* ~Я встретил твою супругу. Она пыталась взять под контроль то, что осталось от твоей группы.~ */ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0 12.1 12.2
  SAY #51859 /* ~Как дела у Мурс? Она в порядке?~ */
  IF ~  Global("BD_MursChampion","GLOBAL",1)
~ THEN REPLY #51860 /* ~Она была на грани гибели. Я убил Арбинга и Чески, позволив ей взять под контроль твою группу бандитов - что осталось от неё, по крайней мере.~ */ GOTO 14
  IF ~  Global("BD_PCForChief","GLOBAL",1)
~ THEN REPLY #51861 /* ~Она была недовольна, когда я убил Арбинга и Чески и взял под контроль твою пёструю команду. Но мы разошлись на взаимоприемлемых условиях.~ */ GOTO 14
  IF ~~ THEN REPLY #51862 /* ~Скажем так, я помог ей выйти из сложной ситуации.~ */ GOTO 14
  IF ~  !Dead("BDMURS")
~ THEN REPLY #61517 /* ~С ней всё в порядке. Она никогда не чувствовала себя так хорошо. Правда, она по тебе скучает.~ */ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0 13.1 13.2 13.3
  SAY #51863 /* ~Если Мурс доверяет тебе, Слаг доверяет тебе. Выпусти нас, мы поможем!~ */
  IF ~~ THEN DO ~AddJournalEntry(61518,QUEST)
SetGlobal("BD_SlugTrustsPC","GLOBAL",1)
SetGlobal("BD_DungeonSlug","GLOBAL",1)
~ EXIT
END

IF ~  Global("BD_DungeonSlug","GLOBAL",1)
Global("BD_SlugCages","MYAREA",1)
~ THEN BEGIN 15 // from:
  SAY #51864 /* ~Слаг свободен!~ [BD51864] */
  IF ~  Global("BD_SlugTrustsPC","GLOBAL",1)
~ THEN REPLY #51865 /* ~Так и есть, друг огр.~ */ DO ~SetGlobal("bd_treasure_location","LOCALS",1)
~ GOTO 17
  IF ~  Global("BD_SlugTrustsPC","GLOBAL",0)
~ THEN REPLY #51865 /* ~Так и есть, друг огр.~ */ GOTO 19
  IF ~  Global("BD_SlugTrustsPC","GLOBAL",1)
~ THEN REPLY #51866 /* ~Теперь, когда ты на свободе, как ты можешь мне помочь?~ */ DO ~SetGlobal("bd_treasure_location","LOCALS",1)
~ GOTO 17
  IF ~  Global("BD_SlugTrustsPC","GLOBAL",0)
~ THEN REPLY #51866 /* ~Теперь, когда ты на свободе, как ты можешь мне помочь?~ */ GOTO 19
  IF ~  Global("BD_SlugTrustsPC","GLOBAL",1)
~ THEN REPLY #51867 /* ~Теперь выполняй своё обещание и помоги мне.~ */ DO ~SetGlobal("bd_treasure_location","LOCALS",1)
~ GOTO 17
  IF ~  Global("BD_SlugTrustsPC","GLOBAL",0)
~ THEN REPLY #51867 /* ~Теперь выполняй своё обещание и помоги мне.~ */ GOTO 19
END

IF ~  False()
~ THEN BEGIN 16 // from:
  SAY #51868 /* ~Мурс совсем одна в лагере бандитов. Слаг должен найти её. Но сначала Слаг поможет тебе.~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 15.0 15.2 15.4 16.0
  SAY #51869 /* ~Мурс совсем одна снаружи. Слаг должен её найти, но сначала поможет тебе. В северной части речных пещер есть пресная вода - годна для питья. На стене рядом с прудом есть скрытое углубление. В нём сокровище огров. Оно поможет тебе убить сияющих!~ [BD51869] */
  IF ~~ THEN REPLY #51870 /* ~Благодарю тебя, огр.~ */ GOTO 18
  IF ~~ THEN REPLY #65502 /* ~И мне не нужна помощь, чтобы убить тебя.~ */ GOTO 21
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #51873 /* ~Теперь Слаг использует секретный проход - пройдёт мимо сияющих стражей. Убьёт их, если они встанут на пути. Найдёт Мурс и затем мы убьём сияющих, всех, кого сможем. Они забрали Слаг у Мурс. Слаг заберёт головы с тел.~ */
  IF ~~ THEN DO ~AddJournalEntry(61519,QUEST)
SetGlobal("BD_DungeonSlug","GLOBAL",2)
SetGlobal("BD_SlugOgreCache","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 19 // from: 15.1 15.3 15.5
  SAY #51874 /* ~Ха-ха! Слаг обманул тебя! Нельзя доверять маленький расам. Ты останешься и будешь сражаться с сияющими. Мы уйдём.~ */
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN REPLY #51875 /* ~Будь я проклят за глупость... мне не следовало доверять существу, как ты.~ */ EXTERN ~BDMINSCJ~ 86
  IF ~  !IsValidForPartyDialogue("MINSC")
~ THEN REPLY #51875 /* ~Будь я проклят за глупость... мне не следовало доверять существу, как ты.~ */ GOTO 20
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN REPLY #51876 /* ~Полагаю, это то, что получу за то, что доверился огру бандиту...~ */ EXTERN ~BDMINSCJ~ 86
  IF ~  !IsValidForPartyDialogue("MINSC")
~ THEN REPLY #51876 /* ~Полагаю, это то, что получу за то, что доверился огру бандиту...~ */ GOTO 20
  IF ~~ THEN REPLY #51877 /* ~Ты, дорого заплатишь за своё предательство, огр - СЕЙЧАС ЖЕ.~ */ GOTO 21
END

IF ~~ THEN BEGIN 20 // from: 19.1 19.3
  SAY #51879 /* ~Огры следуют за Слаг! Мы идём искать Мурс!~ */
  IF ~~ THEN DO ~AddJournalEntry(61520,QUEST_DONE)
SetGlobal("BD_DungeonSlug","GLOBAL",2)
~ EXIT
END

IF ~~ THEN BEGIN 21 // from: 17.1 19.4
  SAY #51880 /* ~Слаг раздавит тебя!~ */
  IF ~~ THEN DO ~AddJournalEntry(61520,QUEST_DONE)
SetGlobal("BD_DungeonSlug","GLOBAL",3)
~ EXIT
  IF ~  Global("bd_treasure_location","LOCALS",1)
~ THEN DO ~AddJournalEntry(61519,QUEST_DONE)
SetGlobal("BD_DungeonSlug","GLOBAL",3)
SetGlobal("BD_SlugOgreCache","GLOBAL",1)
~ EXIT
END

IF ~  Global("BD_DungeonSlug","GLOBAL",1)
Global("BD_SlugCages","MYAREA",0)
~ THEN BEGIN 22 // from:
  SAY #61525 /* ~Освободи Слага, и Слаг поможет тебе.~ */
  IF ~~ THEN EXIT
END

IF ~  !Dead("bdmurs")
Global("BD_DungeonSlug","GLOBAL",2)
Global("BD_325ReturnedtoMurs","GLOBAL",0)
~ THEN BEGIN 23 // from:
  SAY #51624 /* ~Слаг снова вождь! Вскоре мы вернёмся в пещеры и будем делать то, что делаем лучше всего. Проламливать черепа и забирать золото!~ [BD51624] */
  IF ~~ THEN REPLY #51625 /* ~Это... это здорово, Слаг. Может быть, попытаться крушить только головы освободителей, а?~ */ GOTO 25
  IF ~  IsValidForPartyDialogue("dynaheir")
~ THEN REPLY #51626 /* ~Пожалуйста, не надо. Подумайте о жестоком обращении к вам со стороны Освободительного похода - вы правда хотите делать с другими жертвами то, что слуги Каэлар сделали с вами?~ */ EXTERN ~BDDYNAHJ~ 71
  IF ~  !IsValidForPartyDialogue("dynaheir")
~ THEN REPLY #51626 /* ~Пожалуйста, не надо. Подумайте о жестоком обращении к вам со стороны Освободительного похода - вы правда хотите делать с другими жертвами то, что слуги Каэлар сделали с вами?~ */ EXTERN ~BDMURS~ 56
  IF ~~ THEN REPLY #51627 /* ~Мы с тобой очень похожи, друг Слаг.~ */ GOTO 25
END

IF ~~ THEN BEGIN 24 // from:
  SAY #51630 /* ~Вздох. Да, Мурс.~ */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 23.0 23.3 24.0
  SAY #51631 /* ~Ты спас меня и могу снова видеть Мурс. Мурс сказала, чтобы я дал тебе награду в качестве благодарности. Принадлежало много лет моей семье. До сих пор ещё не знаю, как она работает. Что-то магическое. Возможно, ты сможешь разобраться.~ */
  IF ~~ THEN REPLY #51632 /* ~Спасибо, Слаг. Всего хорошего вам обоим.~ */ DO ~GiveItemCreate("BDRING12",LastTalkedToBy,0,0,0)
~ EXTERN ~BDMURS~ 57
  IF ~~ THEN REPLY #51633 /* ~Это трогательно. Я буду дорожить этим.~ */ DO ~GiveItemCreate("BDRING12",LastTalkedToBy,0,0,0)
~ EXTERN ~BDMURS~ 57
  IF ~~ THEN REPLY #51634 /* ~Сойдёт.~ */ DO ~GiveItemCreate("BDRING12",LastTalkedToBy,0,0,0)
~ EXTERN ~BDMURS~ 57
END

IF ~  Dead("bdmurs")
~ THEN BEGIN 26 // from:
  SAY #69593 /* ~Мурс МЕРТВА! Нет! Слаг разгромит ВСЕХ.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
