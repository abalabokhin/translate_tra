// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : OUBLEK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~OUBLEK~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 24 even though they appear after this state */
~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #658 /* ~Нет, не говори больше ни слова. Я не хотел задерживать заслуженную награду. Когда совет сообщил мне, что они наняли Грейвульфа, чтобы избавить леса от бандита Тонквина, я знал, что правосудие не за горами. Но кто мог предположить, что это дело завершится так быстро. Никто другой не заявился бы в город с таким... эм... видом. Пожалуйста, прими эту скромную сумму в 200 золотых и искреннюю благодарность от всего Нашкеля.~ */
  IF ~~ THEN REPLY #4590 /* ~Э-э-эм, ДА! Да, Грейвульф, так и есть. Точно. Ни кто иной, как Грейвульф. Я заберу эту награду, потому что... потому что задание выполнено! Я Грейвульф и я заслуживаю ее! Спасибо.~ */ DO ~SetGlobal("Greywolf","GLOBAL",1)
~ GOTO 2
  IF ~~ THEN REPLY #4592 /* ~Ты, должно быть, ошибся. Я не Грейвульф. Оставь эти деньги, они не мои.~ */ DO ~SetGlobal("Greywolf","GLOBAL",0)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #659 /* ~Охотн<MANWOMAN> за головами, но не Грейвульф? О, милосердный Хелм, я чуть было не отдал 200 золотых кому попало?! Капитану лучше не знать об этом, иначе он с меня шкуру сдерут. Спасибо за твою честность, незнаком<MALEFEMALE>, немногие бы поступили, как ты.~ */
  IF ~~ THEN DO ~ReputationInc(1)
~ SOLVED_JOURNAL #27344 /* ~Оублек — ответственный за выдачу наград
В Нашкеле некто по имени Оублек, похоже, обознался. Я не имею никакого отношения к охотнику за головами по имени Грейвульф, и мне пришлось ему в этом признаться. Это лишило меня легких денег, но зато я помешал ему совершить накладную ошибку. Это только к лучшему.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #660 /* ~С тобой приятно иметь дело, Грейвульф. Мы обязательно обратимся к тебе, если еще какие-нибудь подлые грабители дадут о себе знать.~ */
  IF ~~ THEN DO ~GivePartyGold(200)
~ SOLVED_JOURNAL #27345 /* ~Оублек — ответственный за выдачу наград
В Нашкеле один недоумок именуемый Оублеком, похоже, обознался, все время твердил про какого-то охотника за головами по имени Грейвульф, и в результате выдал мне круглую сумму денег. Эта глупая ошибка дорого обошлась, как ему, так и Грейвульфу, зато обернулась для меня неплохой прибылью.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #661 /* ~Отлично! Неуловимый Брейг наконец-то пойман! Думаю, тебе недолго осталось ждать наказания, да, убийца?! А ты, приведя его сюда, заслуживаешь награду в 1000 золотых за эту большую услугу. Возможно, в будущем мы снова обратимся к тебе за помощью, хотя не думаю, что это понравится Грейвульфу. Впрочем, главное результат. Идем, Брейг, ты знаешь дорогу.~ */
  IF ~~ THEN DO ~EraseJournalEntry(26830)
EraseJournalEntry(26831)
EraseJournalEntry(26832)
EraseJournalEntry(26833)
EraseJournalEntry(26834)
EraseJournalEntry(26838)
EraseJournalEntry(27105)
EraseJournalEntry(27292)
EraseJournalEntry(27303)
EraseJournalEntry(26887)
EraseJournalEntry(26888)
EraseJournalEntry(26830)
EraseJournalEntry(26831)
EraseJournalEntry(26832)
EraseJournalEntry(26833)
EraseJournalEntry(26834)
EraseJournalEntry(26838)
EraseJournalEntry(27105)
EraseJournalEntry(27292)
EraseJournalEntry(27303)
EraseJournalEntry(26887)
EraseJournalEntry(26888)
EraseJournalEntry(27507)
AddexperienceParty(200)
GiveGoldForce(1000)
SetGlobal("OublekBounty1","GLOBAL",1)
~ SOLVED_JOURNAL #27304 /* ~История капитана Брейга
Безусловно, дело о капитане стражи Нашкеля было весьма трагичной и запутанной историей. Как бы там ни было, с Брейгом разобрались.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 9.1
  SAY #662 /* ~300 золотых в награду за изумруды! Что ж, будешь продолжать в том же духе и очень скоро сделаешь себе имя среди охотников за головами. К лучшему это или к худшему, я не знаю.~ */
  IF ~~ THEN DO ~TakePartyItemNum("misc43",2)
AddexperienceParty(200)
GivePartyGold(300)
SetGlobal("OublekBounty2","GLOBAL",1)
SetGlobal("PrismQuest","GLOBAL",1)
EraseJournalEntry(27348)
EraseJournalEntry(27104)
EraseJournalEntry(27367)
EraseJournalEntry(27368)
EraseJournalEntry(27369)
EraseJournalEntry(27372)
~ SOLVED_JOURNAL #27346 /* ~Скульптор Призм
История Призма была действительно печальной. Жаль, что у нее не могло быть лучшего завершения. Ну а, мне досталась прибыль: золото за изумруды, которые он украл.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 10.0
  SAY #663 /* ~Ты не получишь здесь награды, ворюга! Капитан чуть было не отгрыз мне голову из-за тебя! И только благодаря услуге, оказанной тобой, я не брошу тебя за решетку! Убирайся с глаз моих!~ */
  IF ~~ THEN SOLVED_JOURNAL #27347 /* ~В оплате отказано!
Я не получил награду за свою работу в качестве охотника за головами. Те легкие 200 золотых, которые достались мне из-за ошибки Оублека, в итоге обошлись мне в приличную сумму.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 10.3 11.3
  SAY #664 /* ~Сегодня у меня нет ни времени, ни желания иметь с тобой дело.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #665 /* ~В Нашкеле не терпят тех, кто выманивает у других нажитое честным трудом.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 9.0
  SAY #666 /* ~А, неуловимый Брейг. Мертв, как положено. Не важно, это был бы короткий суд, и его бы в любом случае казнили. Теперь, в качестве последнего унижения, его похоронят в безымянной могиле, как простого разбойника. Большая потеря для стражи, это уж точно, но среди них нет места тем, кто пренебрегает законом. На этот раз, ты заслуживаешь свои 250 золотых.~ */
  IF ~~ THEN DO ~EraseJournalEntry(26830)
EraseJournalEntry(26830)
EraseJournalEntry(26831)
EraseJournalEntry(26832)
EraseJournalEntry(26833)
EraseJournalEntry(26834)
EraseJournalEntry(26838)
EraseJournalEntry(27105)
EraseJournalEntry(27292)
EraseJournalEntry(27303)
EraseJournalEntry(26887)
EraseJournalEntry(26888)
EraseJournalEntry(27507)
AddexperienceParty(500)
GivePartyGold(250)
TakePartyItem("MISC65")
SetGlobal("OublekBounty1","GLOBAL",1)
~ SOLVED_JOURNAL #27304 /* ~История капитана Брейга
Безусловно, дело о капитане стражи Нашкеля было весьма трагичной и запутанной историей. Как бы там ни было, с Брейгом разобрались.~ */ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 24 even though they appear after this state */
~  Global("Greywolf","GLOBAL",0)
~ THEN BEGIN 9 // from:
  SAY #4602 /* ~А вот и ты, <BROTHERSISTER>, воплощение честности и бескорыстности. Что я могу сделать для тебя сегодня?~ */
  IF ~  PartyHasItem("MISC65")
~ THEN REPLY #4611 /* ~Я здесь, чтобы забрать награду, которая является моей по праву.~ */ GOTO 8
  IF ~  !Global("OublekBounty2","GLOBAL",1)
!PartyHasItem("MISC65")
NumItemsPartyGT("misc43",1)
~ THEN REPLY #4627 /* ~Я здесь, чтобы забрать награду, которая является моей по праву.~ */ GOTO 4
  IF ~~ THEN REPLY #4626 /* ~Что именно ты здесь делаешь?~ */ GOTO 11
  IF ~  Global("OublekBounty1","GLOBAL",0)
Global("OublekBounty2","GLOBAL",1)
~ THEN REPLY #4645 /* ~Какие награды в настоящее время не востребованы?~ */ GOTO 26
  IF ~  !PartyHasItem("MISC65")
Global("OublekBounty2","GLOBAL",1)
~ THEN REPLY #4647 /* ~Я здесь, чтобы забрать награду, которая является моей по праву.~ */ GOTO 15
  IF ~  Global("OublekBounty1","GLOBAL",1)
Global("OublekBounty2","GLOBAL",0)
~ THEN REPLY #2007 /* ~Какие награды в настоящее время не востребованы?~ */ GOTO 27
  IF ~  Global("OublekBounty1","GLOBAL",0)
Global("OublekBounty2","GLOBAL",0)
~ THEN REPLY #8438 /* ~Какие награды в настоящее время не востребованы?~ */ GOTO 28
  IF ~  Global("OublekBounty1","GLOBAL",1)
Global("OublekBounty2","GLOBAL",1)
~ THEN REPLY #12737 /* ~Какие награды в настоящее время не востребованы?~ */ GOTO 29
END

IF WEIGHT #3 /* Triggers after states #: 24 even though they appear after this state */
~  Global("Greywolf","GLOBAL",1)
~ THEN BEGIN 10 // from:
  SAY #4604 /* ~Говори по делу, или проваливай!~ */
  IF ~  Global("BroughtBounty","GLOBAL",0)
~ THEN REPLY #4628 /* ~Я здесь, чтобы забрать награду, которая является моей по праву.~ */ DO ~SetGlobal("BroughtBounty","GLOBAL",1)
~ GOTO 5
  IF ~  PartyHasItem("MISC65")
Global("BroughtBounty","GLOBAL",1)
~ THEN REPLY #4649 /* ~Я здесь, чтобы забрать награду, которая является моей по праву.~ */ SOLVED_JOURNAL #27304 /* ~История капитана Брейга
Безусловно, дело о капитане стражи Нашкеля было весьма трагичной и запутанной историей. Как бы там ни было, с Брейгом разобрались.~ */ GOTO 30
  IF ~  ReactionGT(LastTalkedToBy(Myself),NEUTRAL_UPPER)
~ THEN REPLY #4651 /* ~Что именно ты здесь делаешь?~ */ GOTO 11
  IF ~  ReactionLT(LastTalkedToBy(Myself),FRIENDLY_LOWER)
~ THEN REPLY #4652 /* ~Что именно ты здесь делаешь?~ */ GOTO 6
  IF ~  Global("OublekBounty1","GLOBAL",0)
Global("OublekBounty2","GLOBAL",1)
~ THEN REPLY #4654 /* ~Какие награды в настоящее время не востребованы?~ */ GOTO 26
  IF ~  !PartyHasItem("MISC65")
Global("OublekBounty2","GLOBAL",1)
Global("BroughtBounty","GLOBAL",1)
~ THEN REPLY #4656 /* ~Я здесь, чтобы забрать награду, которая является моей по праву.~ */ GOTO 15
  IF ~  Global("OublekBounty1","GLOBAL",1)
Global("OublekBounty2","GLOBAL",0)
~ THEN REPLY #12738 /* ~Какие награды в настоящее время не востребованы?~ */ GOTO 27
  IF ~  Global("OublekBounty1","GLOBAL",0)
Global("OublekBounty2","GLOBAL",0)
~ THEN REPLY #12739 /* ~Какие награды в настоящее время не востребованы?~ */ GOTO 28
  IF ~  Global("OublekBounty1","GLOBAL",1)
Global("OublekBounty2","GLOBAL",1)
~ THEN REPLY #12740 /* ~Какие награды в настоящее время не востребованы?~ */ GOTO 29
  IF ~  !Global("OublekBounty2","GLOBAL",1)
!PartyHasItem("misc65")
NumItemsPartyGT("misc43",1)
Global("BroughtBounty","GLOBAL",1)
~ THEN REPLY #19717 /* ~Я здесь, чтобы забрать награду, которая является моей по праву.~ */ GOTO 14
END

IF ~~ THEN BEGIN 11 // from: 9.2 10.2
  SAY #4629 /* ~Я? Ну, я вроде как нахожусь между стражей и общественностью. У меня очень важная должность, да. Незаменимая.~ */
  IF ~~ THEN REPLY #4630 /* ~Понятно. А если я поговорю с твоим командиром, то получу такой же ответ?~ */ GOTO 13
  IF ~  ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #4631 /* ~Да КАК мне в голову могло прийти что-то другое? Конечно, я тебе ВЕРЮ.~ */ GOTO 18
  IF ~  ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN REPLY #4635 /* ~Да КАК мне в голову могло прийти что-то другое? Конечно, я тебе ВЕРЮ.~ */ GOTO 17
  IF ~  ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN REPLY #4637 /* ~Да КАК мне в голову могло прийти что-то другое? Конечно, я тебе ВЕРЮ.~ */ GOTO 6
  IF ~~ THEN REPLY #4640 /* ~Такого нереального дерьма мне в жизни еще не доводилось слышать!~ */ GOTO 12
  IF ~  False()
~ THEN REPLY #4659 /* ~Да КАК мне в голову могло прийти что-то другое? Конечно, я тебе ВЕРЮ.~ */ GOTO 19
END

IF ~~ THEN BEGIN 12 // from: 11.4
  SAY #4633 /* ~Что? Как смеешь ты сомневаться в моей должности среднего звена, заверенной властями?! Я... Я...~ */
  IF ~~ THEN REPLY #4641 /* ~Утопишь меня в своих бумагах? Отвали, посмешище. Ты не достоин даже моего презрения.~ */ GOTO 17
  IF ~  ReactionGT(LastTalkedToBy(Myself),NEUTRAL_UPPER)
~ THEN REPLY #4642 /* ~Не кипятись, я просто шучу.~ */ GOTO 21
  IF ~  ReactionLT(LastTalkedToBy(Myself),FRIENDLY_LOWER)
~ THEN REPLY #4643 /* ~Не кипятись, я просто шучу.~ */ GOTO 20
  IF ~~ THEN REPLY #4644 /* ~Искренне извиняюсь. Не знаю, что на меня нашло.~ */ GOTO 22
END

IF ~~ THEN BEGIN 13 // from: 11.0
  SAY #4648 /* ~Не понимаю, к чему всё это. Пожалуйста, возвращайся, когда у тебя будет что-то достойное моего внимания.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 14 // from: 10.9
  SAY #4650 /* ~Что ж, приятно видеть, что ты честно пытаешься заработать золото, даже если речь идет о таком сомнительном занятии, как охота за наградами. Я тебе заплачу, хотя и меньше, чем заявлено. Мы сохраним остаток на случай, если ты вздумаешь... искажать факты при последующих сделках.~ */
  IF ~~ THEN DO ~AddJournalEntry(27346,QUEST_DONE)
AddexperienceParty(200)
GivePartyGold(250)
TakePartyItemNum("misc43",2)
SetGlobal("OublekBounty2","GLOBAL",1)
SetGlobal("PrismQuest","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 9.4 10.5
  SAY #4653 /* ~Кажется, у тебя нет ничего из нашего списка разыскиваемых предметов. Пожалуйста, не трать зря мое время.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 16 // from:
  SAY #4655 /* ~Что ж, ты действительно заслуживаешь свою награду. Приятно иметь с тобой дело.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 17 // from: 11.2 12.0
  SAY #4657 /* ~Мда! Если собираешься препираться и дальше, то мне больше нечего сказать. Возвращайся, когда у тебя будет что-нибудь стоящее моего внимания.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 18 // from: 11.1
  SAY #4658 /* ~В самом деле. Хм, а что тут смешного? Впрочем, не важно. Это ТАК приятно поговорить с кем-то, кто понимает важность моего положения. Еще увидимся.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 19 // from: 11.5
  SAY #4660 /* ~Мне нравятся наши беседы, однако боюсь, что у меня снова нет лишних денег в награду. Всего хорошего.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 20 // from: 12.2
  SAY #4661 /* ~Твое обаяние не компенсирует такую непочтительность. Пожалуй, ты расплатишься частью заработка за свою дерзость. Думаю, доля от получаемых тобой наград как раз подойдет. Может быть, я занимаю и не самый важный пост, но не позволю недооценивать мою работу.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 21 // from: 12.1
  SAY #4662 /* ~У меня нет времени на подобные «шутки». Пожалуйста, уходи и не возвращайся, пока у меня плохое настроение.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 22 // from: 12.3
  SAY #4663 /* ~Не знаю, чем я заслужил твои насмешки. Я принимаю извинения, но в следующий раз, пожалуйста, постарайся придерживаться рамок приличия.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 23 // from:
  SAY #6357 /* ~Прошу прощения, но у меня куча дел.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 24 // from:
  SAY #6358 /* ~Привет, <GIRLBOY>! Я могу рассказать тебе немного о том, что происходит в этом регионе. Например, на Прибрежном Пути очень неспокойно. Бандиты нападают на караваны, но, как ни странно, они воруют железо, а не золото или другие драгоценности. По совершенно непонятному совпадению, в шахтах Нашкеля творятся не менее странные вещи. Кто-то или что-то убивает работающих там шахтеров. Все эти события подтверждают слухи, что Амн пытается встряхнуть этот регион перед вторжением во Врата Балдура. Я не могу с уверенностью сказать, правда это или нет.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 25 // from:
  SAY #9115 /* ~Мои двери отныне закрыты для таких, как ты!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 26 // from: 9.3 10.4
  SAY #1985 /* ~Наш сбившийся с пути капитан стражи всё еще на свободе. Его зовут Брейг, и я предложил бы тебе держать оружие наготове, если решишь заняться его поисками.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 27 // from: 9.5 10.6
  SAY #1998 /* ~Мелкая глупость местного скульптора Призма. Он сбежал с парой изумрудов. Есть награда за возврат драгоценных камней. Судьба Призма значения не имеет.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27348 /* ~Скульптор Призм
Местный скульптор по имени Призм похитил пару изумрудов. За возвращение этих изумрудов полагается неплохая награда.~ */ EXIT
END

IF ~~ THEN BEGIN 28 // from: 9.6 10.7
  SAY #12735 /* ~Наш капитан стражи всё еще на свободе. Держи свое оружие наготове, если окажешься рядом с ним. Он очень опасен. Еще местный скульптор по имени Призм совершил одну небольшую глупость. Он украл пару изумрудов. Нам необходимо их вернуть, однако судьба Призма особого значения не имеет.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27348 /* ~Скульптор Призм
Местный скульптор по имени Призм похитил пару изумрудов. За возвращение этих изумрудов полагается неплохая награда.~ */ EXIT
END

IF ~~ THEN BEGIN 29 // from: 9.7 10.8
  SAY #12736 /* ~Сейчас нет никаких новых наград. Проваливай.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 30 // from: 10.1
  SAY #4650 /* ~Что ж, приятно видеть, что ты честно пытаешься заработать золото, даже если речь идет о таком сомнительном занятии, как охота за наградами. Я тебе заплачу, хотя и меньше, чем заявлено. Мы сохраним остаток на случай, если ты вздумаешь... искажать факты при последующих сделках.~ */
  IF ~~ THEN DO ~AddexperienceParty(500)
GivePartyGold(200)
TakePartyItem("MISC65")
SetGlobal("OublekBounty1","GLOBAL",1)
~ EXIT
END
