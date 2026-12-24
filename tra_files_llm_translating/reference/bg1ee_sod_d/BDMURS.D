// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDMURS.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDMURS~

IF ~  AreaCheck("bd4000")
GlobalLT("bd_plot","global",440)
~ THEN BEGIN 0 // from:
  SAY #65720 /* ~Скрежет и драка! Бей сияющих!~ [BD65720] */
  IF ~~ THEN EXIT
  IF ~  GlobalLT("BD_OgreReinforcements","global",2)
~ THEN DO ~SetGlobal("BD_OgreReinforcements","global",2)
AddJournalEntry(65730,INFO)
~ EXIT
END

IF ~  AreaCheck("bd4000")
!GlobalLT("bd_plot","global",440)
~ THEN BEGIN 1 // from:
  SAY #66678 /* ~Возвращайтесь, сияющие! Дайте мне врезать вам ещё раз!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #41084 /* ~Вы оба заткнитесь СЕЙЧАС ЖЕ!~ [BD41084] */
  IF ~~ THEN GOTO 3
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN EXTERN ~BDDORNJ~ 31
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #41086 /* ~Я приятель вождя! Я буду командовать.~ [BD41086] */
  IF ~~ THEN EXTERN ~BDARBING~ 1
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN EXTERN ~BDDORNJ~ 32
END

IF ~~ THEN BEGIN 4 // from:
  SAY #41091 /* ~Слаг НЕ умер. Мы должны спланировать спасательную операцию!~ */
  IF ~~ THEN EXTERN ~BDCHESKI~ 1
END

IF ~~ THEN BEGIN 5 // from:
  SAY #41095 /* ~Я тоже участвую! Чемпион может сражаться за меня.~ */
  IF ~~ THEN EXTERN ~BDCHESKI~ 3
END

IF ~  Global("BD_SDD323b","MYAREA",1)
!AreaCheck("bd4000")
~ THEN BEGIN 6 // from:
  SAY #41099 /* ~Сияющие пришли, чтобы забрать остальных из нас! УБИТЬ ИХ!~ [BD41099] */
  IF ~~ THEN REPLY #41100 /* ~Сияющие? Нет, нет... я не с крестовым походом!~ */ GOTO 9
  IF ~  IsValidForPartyDialogue("EDWIN")
CheckStatGT(Player1,17,STR)
~ THEN REPLY #42835 /* ~Максимум я могу поднять одного из вас, но не забрать вас всех.~ */ EXTERN ~BDEDWINJ~ 109
  IF ~  !IsValidForPartyDialogue("EDWIN")
CheckStatGT(Player1,17,STR)
~ THEN REPLY #42835 /* ~Максимум я могу поднять одного из вас, но не забрать вас всех.~ */ GOTO 9
  IF ~  IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #41102 /* ~Убери свое оружие, если не хочешь, чтобы тебя убили. Я здесь не для того, чтобы похитить тебя.~ */ EXTERN ~BDSAFANJ~ 81
  IF ~  !IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #41102 /* ~Убери свое оружие, если не хочешь, чтобы тебя убили. Я здесь не для того, чтобы похитить тебя.~ */ GOTO 9
  IF ~  IsValidForPartyDialogue("GLINT")
~ THEN REPLY #41103 /* ~Я тот, кто убьет ТЕБЯ, огр!~ */ EXTERN ~BDGLINTJ~ 83
  IF ~  !IsValidForPartyDialogue("GLINT")
~ THEN REPLY #41103 /* ~Я тот, кто убьет ТЕБЯ, огр!~ */ GOTO 8
END

IF ~~ THEN BEGIN 7 // from:
  SAY #60120 /* ~СТЕРЕТЬ ИХ В ПЫЛЬ!~ */
  IF ~~ THEN EXTERN ~BDGLINTJ~ 84
END

IF ~~ THEN BEGIN 8 // from: 6.6
  SAY #41104 /* ~УБЕЙТЕ ИХ ВСЕХ!~ */
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN EXTERN ~BDDORNJ~ 33
  IF ~  !IsValidForPartyDialogue("DORN")
~ THEN DO ~SetGlobal("BD_AllOgresHostile","MYAREA",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 6.0 6.2 6.4
  SAY #41105 /* ~Ты не с сияющими? Зачем ты тут?~ */
  IF ~~ THEN REPLY #41106 /* ~Я услышал<PRO_HIMHER> ваш разговор, когда проходил<PRO_HIMHER> мимо. Вы обсуждаете новое руководство?~ */ GOTO 11
  IF ~~ THEN REPLY #41107 /* ~Я каждый день задаюсь этим вопросом. Пока я размышляю над ответом, почему бы не рассказать мне о вашей проблеме?~ */ GOTO 11
  IF ~~ THEN REPLY #41108 /* ~Я услышал<PRO_HIMHER> вас. Пол леса услышало. Ваш рев приведет каждого крестоносца в этот район. Расскажи мне, что происходит.~ */ GOTO 11
  IF ~~ THEN REPLY #41109 /* ~Без причин. Я продолжу свой путь.~ */ GOTO 22
END

IF ~~ THEN BEGIN 10 // from:
  SAY #41124 /* ~Эти два шута так или иначе правы. Битва — единственный способ решить, кто будет руководить после Слага.~ */
  IF ~~ THEN REPLY #41125 /* ~Что случилось с твоим приятелем?~ */ EXTERN ~BDCHESKI~ 8
  IF ~~ THEN REPLY #41127 /* ~Так или иначе, что это за место?~ */ GOTO 17
  IF ~~ THEN REPLY #41126 /* ~Значит, победитель в бою станет управлять лагерем?~ */ GOTO 18
END

IF ~~ THEN BEGIN 11 // from: 9.0 9.1 9.2
  SAY #41128 /* ~Сияющие забрали моего приятеля, вождя Слага. Теперь мы решаем, кто будет править.~ */
  IF ~~ THEN EXTERN ~BDARBING~ 7
END

IF ~~ THEN BEGIN 12 // from: 13.2 15.1 16.0
  SAY #41133 /* ~Спрашивай быстро.~ */
  IF ~~ THEN REPLY #41125 /* ~Что случилось с твоим приятелем?~ */ GOTO 13
  IF ~~ THEN REPLY #42838 /* ~Так или иначе, что это за место?~ */ GOTO 17
  IF ~~ THEN REPLY #41126 /* ~Значит, победитель в бою станет управлять лагерем?~ */ GOTO 18
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #41137 /* ~Мы жили под землей до того, как пришли сияющие. Они захватили туннели, вытеснили нас. Они взяли Слага... моего приятеля, вождя группы.~ */
  IF ~~ THEN REPLY #41138 /* ~Зачем им похищать Слага? Да и вообще огра?~ */ DO ~SetGlobal("BD_KnowSlugKidnapped","GLOBAL",1)
~ GOTO 14
  IF ~~ THEN REPLY #41139 /* ~Освободители захватили туннели?~ */ GOTO 16
  IF ~~ THEN REPLY #41140 /* ~Понятно. У меня еще вопрос.~ */ GOTO 12
END

IF ~~ THEN BEGIN 14 // from: 13.0 17.0
  SAY #41141 /* ~Слаг сильный... сильнее всех. Возможно, сияющим нужен раб или... их женщинам для другого рода рабства.~ */
  IF ~~ THEN EXTERN ~BDARBING~ 8
  IF ~  IsValidForPartyDialogue("SAFANA")
~ THEN EXTERN ~BDSAFANJ~ 83
END

IF ~~ THEN BEGIN 15 // from:
  SAY #41144 /* ~Не могу думать о том, что они делают со Слагом. Нашему лагерю нужен сильный руководитель!~ */
  IF ~~ THEN REPLY #41145 /* ~Ты сказал, что освободители захватили туннели?~ */ GOTO 16
  IF ~~ THEN REPLY #41146 /* ~Возможно, а возможно и нет. Позволь задать еще вопрос.~ */ GOTO 12
END

IF ~~ THEN BEGIN 16 // from: 13.1 15.0
  SAY #41147 /* ~Мы видели, как сияющие таскали бочки и ящики в пещеры, а выходили уже налегке.~ */
  IF ~~ THEN REPLY #41148 /* ~Понятно. У меня еще вопрос.~ */ GOTO 12
END

IF ~~ THEN BEGIN 17 // from: 10.1 12.1
  SAY #41149 /* ~Это наш лагерь, мы контролируем холмы. Собираем дань с путников или просто убиваем их, забирая вещи. Слаг вел нас, вел, пока его не схватили сияющие.~ */
  IF ~  Global("BD_KnowSlugKidnapped","GLOBAL",0)
~ THEN REPLY #42839 /* ~Что именно произошло со Слагом?~ */ GOTO 14
  IF ~~ THEN REPLY #42840 /* ~Победивший в этом бою будет управлять твоей шайкой, верно?~ */ GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 10.2 12.2 17.1
  SAY #41162 /* ~Вождь должен быть сильнейшим. И существует только один способ это узнать. Я повредила руку в бою и недостаточно сильна, чтобы возглавлять.~ */
  IF ~~ THEN REPLY #41165 /* ~А что, если два остальных огра уже мертвы?~ */ GOTO 21
  IF ~~ THEN REPLY #41164 /* ~Способность превращать врагов в кровавое месиво — это основополагающая черта лидера. Думаю, я смогу стать таким лидером.~ */ EXTERN ~BDCHESKI~ 9
  IF ~~ THEN REPLY #41166 /* ~Тогда не буду мешать вашим битвам.~ */ GOTO 22
END

IF ~~ THEN BEGIN 19 // from:
  SAY #41191 /* ~Победи для меня, и я помогу тебе. Так ты поможешь мне вытащить Слага.~ */
  IF ~~ THEN REPLY #41192 /* ~Если я сделаю это, ты с твоими ограми поддержишь меня в битве против освободительного похода?~ */ GOTO 20
  IF ~~ THEN REPLY #41194 /* ~Я буду сражаться за тебя и сделаю всё возможное, чтобы спасти твоего приятеля.~ */ DO ~SetGlobal("BD_MursChampion","GLOBAL",1)
~ EXTERN ~BDARBING~ 9
  IF ~~ THEN REPLY #41195 /* ~А если Арбинг и Чески уже мертвы?~ */ GOTO 21
  IF ~~ THEN REPLY #41196 /* ~Я могу, но лучше позволю сделать это другим.~ */ GOTO 22
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #41197 /* ~Да, да! Приведи Слага и мы поможем тебе!~ */
  IF ~~ THEN REPLY #41198 /* ~Тогда я буду твоим чемпионом и сделаю всё возможное, чтобы вытащить Слага у освоб... «сияющих».~ */ DO ~SetGlobal("BD_MursChampion","GLOBAL",1)
~ EXTERN ~BDARBING~ 9
  IF ~~ THEN REPLY #41199 /* ~На самом деле, лучше я позволю другим бороться за это.~ */ GOTO 22
END

IF ~~ THEN BEGIN 21 // from: 18.0 19.2
  SAY #41203 /* ~Если бы ты убил<PRO_HIMHER> их в одиночку, то стал<PRO_HIMHER> бы вождем. Такие правила.~ */
  IF ~~ THEN REPLY #41204 /* ~А если кто-то помог мне?~ */ EXTERN ~BDCHESKI~ 10
  IF ~~ THEN REPLY #41205 /* ~Тогда я сражусь за лидерство в лагере.~ */ DO ~SetGlobal("BD_PCForChief","GLOBAL",1)
~ EXTERN ~BDCHESKI~ 12
  IF ~~ THEN REPLY #41206 /* ~В настоящем бою нет правил. Я не буду ограничиваться каким-то дурацким чувством чести огров.~ */ GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 9.3 18.2 19.3 20.1 21.2
  SAY #41217 /* ~Тогда от тебя нет пользы. Уходи.~ */
  IF ~~ THEN EXTERN ~BDARBING~ 10
END

IF ~  Global("BD_NewOgreChief","GLOBAL",1)
!Global("BD_DungeonSlug","GLOBAL",2)
!AreaCheck("bd4000")
~ THEN BEGIN 23 // from:
  SAY #42867 /* ~Иди. Я должна подчиниться вождю.~ */
  IF ~~ THEN EXIT
END

IF ~  Dead("bdarbing")
Dead("bdcheski")
Global("BD_PCForChief","GLOBAL",1)
Global("BD_PartyInterfered","MYAREA",0)
Global("BD_MursAlly","GLOBAL",0)
!AreaCheck("bd4000")
~ THEN BEGIN 24 // from:
  SAY #41222 /* ~Они мертвы. Ты теперь вождь.~ */
  IF ~~ THEN REPLY #41223 /* ~Лишь на словах. Мне не интересно руководить вашим народом, и у меня есть важные дела в другом месте.~ */ DO ~AddJournalEntry(61885,QUEST_DONE)
AddexperienceParty(12000)
~ GOTO 31
  IF ~~ THEN REPLY #41224 /* ~Наконец-то мечта всей моей жизни сбылась.~ */ DO ~AddJournalEntry(61885,QUEST_DONE)
AddexperienceParty(12000)
~ GOTO 28
  IF ~~ THEN REPLY #41225 /* ~Наступает новая эра для вашей жалкой банды.~ */ DO ~AddJournalEntry(61885,QUEST_DONE)
AddexperienceParty(12000)
~ GOTO 28
END

IF ~  Dead("bdarbing")
Dead("bdcheski")
Global("BD_PartyInterfered","MYAREA",1)
Global("BD_MursAlly","GLOBAL",0)
!AreaCheck("bd4000")
~ THEN BEGIN 25 // from:
  SAY #41226 /* ~Решил<PRO_HIMHER> закончить начатое?~ */
  IF ~~ THEN REPLY #41227 /* ~Я хочу убедиться, что больше не будет кровопролития.~ */ DO ~AddJournalEntry(61887,QUEST_DONE)
AddexperienceParty(12000)
~ GOTO 41
  IF ~~ THEN REPLY #41228 /* ~Неа. Мой лимит на убийство огров на этой неделе исчерпан. Спроси меня снова через пару дней.~ */ DO ~AddJournalEntry(61887,QUEST_DONE)
AddexperienceParty(12000)
~ GOTO 41
  IF ~~ THEN REPLY #41229 /* ~Только если тебе хватит глупости атаковать меня.~ */ DO ~AddJournalEntry(61887,QUEST_DONE)
AddexperienceParty(12000)
~ GOTO 41
END

IF ~  Dead("bdarbing")
Dead("bdcheski")
Global("BD_MursChampion","GLOBAL",1)
Global("BD_PartyInterfered","MYAREA",0)
Global("BD_MursAlly","GLOBAL",0)
!AreaCheck("bd4000")
~ THEN BEGIN 26 // from:
  SAY #41230 /* ~Ты сделал<PRO_HIMHER> это! Теперь остальным ПРИДЕТСЯ слушать меня... возможно, придется дать им по голове, но я быстро с этим разберусь.~ */
  IF ~~ THEN REPLY #42843 /* ~Я рад<PRO_HIMHER> помочь тебе, Мурс. Думаю, ты станешь прекрасным вождем. Теперь мне нужно идти.~ */ DO ~AddJournalEntry(61886,QUEST_DONE)
AddexperienceParty(12000)
~ GOTO 27
  IF ~~ THEN REPLY #41231 /* ~Теперь, когда ты у власти, ты сможешь мне чем-нибудь помочь?~ */ DO ~AddJournalEntry(61886,QUEST_DONE)
AddexperienceParty(12000)
~ GOTO 32
  IF ~~ THEN REPLY #41233 /* ~Чтобы удержать этот сброд в строю потребуется сильный и жестокий лидер. Теперь ты можешь мне помочь?~ */ DO ~AddJournalEntry(61886,QUEST_DONE)
AddexperienceParty(12000)
~ GOTO 32
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #42844 /* ~Постой! Может... я тоже смогу помочь тебе в ответ. Слушай: освободители расположились прямо у входа в туннель. Пещеры за ними принадлежат нам.~ */
  IF ~~ THEN GOTO 33
END

IF ~~ THEN BEGIN 28 // from: 24.1 24.2
  SAY #41234 /* ~Теперь ты вождь, но огры недолго последуют за тобой. Ты по-прежнему <PRO_RACE>.~ */
  IF ~~ THEN REPLY #41235 /* ~А я и не собираюсь здесь задерживаться. Мне нужно пройти мимо крест... сияющих... в туннели под замком Драконьего Копья.~ */ GOTO 31
  IF ~~ THEN REPLY #41236 /* ~Я не смогу потратить следующие несколько лет, маринуясь в воне моих подчиненных огров? Какая жалость.~ */ GOTO 29
  IF ~~ THEN REPLY #41237 /* ~Если они не примут меня, как своего лидера, то я выступлю в роли палача.~ */ GOTO 30
END

IF ~~ THEN BEGIN 29 // from: 28.1
  SAY #41238 /* ~Что тебе нужно?  Чем дольше ты тут, тем меньше огров будет слушаться меня.~ */
  IF ~  IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #41239 /* ~Мне нужно пройти мимо освободителей и попасть в туннели под замком Драконьего Копья.~ */ EXTERN ~BDVICONJ~ 27
  IF ~  !IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #41239 /* ~Мне нужно пройти мимо освободителей и попасть в туннели под замком Драконьего Копья.~ */ GOTO 32
  IF ~  IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #41241 /* ~Расскажи мне всё, что нужно знать о пещерах под замком, и живо. Я и так уже потратил<PRO_HIMHER> много времени здесь.~ */ EXTERN ~BDVICONJ~ 27
  IF ~  !IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #41241 /* ~Расскажи мне всё, что нужно знать о пещерах под замком, и живо. Я и так уже потратил<PRO_HIMHER> много времени здесь.~ */ GOTO 32
END

IF ~~ THEN BEGIN 30 // from: 28.2
  SAY #41242 /* ~Никто не сразится с тобой после Арбинг и Чески. Но тебе лучше идти. Чем раньше, тем лучше.~ */
  IF ~  IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #41239 /* ~Мне нужно пройти мимо освободителей и попасть в туннели под замком Драконьего Копья.~ */ EXTERN ~BDVICONJ~ 27
  IF ~  !IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #41239 /* ~Мне нужно пройти мимо освободителей и попасть в туннели под замком Драконьего Копья.~ */ GOTO 32
  IF ~  IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #41241 /* ~Расскажи мне всё, что нужно знать о пещерах под замком, и живо. Я и так уже потратил<PRO_HIMHER> много времени здесь.~ */ EXTERN ~BDVICONJ~ 27
  IF ~  !IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #41241 /* ~Расскажи мне всё, что нужно знать о пещерах под замком, и живо. Я и так уже потратил<PRO_HIMHER> много времени здесь.~ */ GOTO 32
END

IF ~~ THEN BEGIN 31 // from: 24.0 28.0
  SAY #41243 /* ~Хорошо. Когда ты уйдешь, Мурс станет вождем. До тех пор, ты вождь. Мы сделаем всё, как ты скажешь.~ */
  IF ~  IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #41239 /* ~Мне нужно пройти мимо освободителей и попасть в туннели под замком Драконьего Копья.~ */ EXTERN ~BDVICONJ~ 27
  IF ~  !IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #41239 /* ~Мне нужно пройти мимо освободителей и попасть в туннели под замком Драконьего Копья.~ */ GOTO 32
  IF ~  IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #41241 /* ~Расскажи мне всё, что нужно знать о пещерах под замком, и живо. Я и так уже потратил<PRO_HIMHER> много времени здесь.~ */ EXTERN ~BDVICONJ~ 27
  IF ~  !IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #41241 /* ~Расскажи мне всё, что нужно знать о пещерах под замком, и живо. Я и так уже потратил<PRO_HIMHER> много времени здесь.~ */ GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 26.1 26.2 29.1 29.3 30.1 30.3 31.1 31.3 35.1
  SAY #42845 /* ~Чтобы добраться до туннелей, тебе нужно пройти через лагерь сияющих, который находится прямо перед нашими старыми пещерами.~ */
  IF ~~ THEN GOTO 33
END

IF ~~ THEN BEGIN 33 // from: 27.0 32.0
  SAY #42847 /* ~Иди на север, затем на запад. Придерживайся основного туннеля. Там есть призраки. Иногда слышны их крики ВНУТРИ стен.~ */
  IF ~~ THEN DO ~AddJournalEntry(43892,QUEST)
AddJournalEntry(43891,QUEST)
~ GOTO 34
END

IF ~~ THEN BEGIN 34 // from: 33.0
  SAY #42848 /* ~К юге через реку — место темных друидов. Никогда не ходи туда. Иди на запад и север, и найдешь туннели под замком. Сияющая стража там стоит. Нелегко пройти.~ */
  IF ~~ THEN DO ~AddJournalEntry(43893,INFO)
AddJournalEntry(43894,QUEST)
~ GOTO 35
END

IF ~~ THEN BEGIN 35 // from: 34.0
  SAY #42849 /* ~Ясно?~ */
  IF ~~ THEN REPLY #42850 /* ~Думаю, да.~ */ GOTO 36
  IF ~~ THEN REPLY #42851 /* ~Можешь снова перечислить направления?~ */ GOTO 32
END

IF ~~ THEN BEGIN 36 // from: 35.0
  SAY #42852 /* ~Не забудь освободить Слага и остальных, если увидишь их. Отныне мы друзья навеки. По ограм сразу не скажешь, но мы хорошие друзья.~ */
  IF ~~ THEN REPLY #42853 /* ~Я найду твоего товарища и спасу всех заключенных, клянусь.~ */ GOTO 37
  IF ~~ THEN REPLY #42854 /* ~Никогда не бывает слишком много огров в должниках.~ */ GOTO 37
  IF ~  Global("BD_PCForChief","GLOBAL",1)
~ THEN REPLY #42855 /* ~Сам ищи своего товарища. У меня есть дела поважнее, чем тратить время на поиски огра-бандита, достаточно глупого, чтобы попасть в плен.~ */ GOTO 38
  IF ~  !Global("BD_PCForChief","GLOBAL",1)
~ THEN REPLY #42855 /* ~Сам ищи своего товарища. У меня есть дела поважнее, чем тратить время на поиски огра-бандита, достаточно глупого, чтобы попасть в плен.~ */ GOTO 39
END

IF ~~ THEN BEGIN 37 // from: 36.0 36.1
  SAY #41248 /* ~Спасибо, вождь.~ */
  IF ~~ THEN REPLY #62246 /* ~Когда я столкнусь с Освободительным походом, мне может понадобиться помощь твоего племени.~ */ GOTO 40
  IF ~~ THEN REPLY #62247 /* ~Что ещё ты можешь мне предложить?~ */ GOTO 40
  IF ~~ THEN REPLY #62248 /* ~Ещё мне нужно подкрепление.~ */ GOTO 40
END

IF ~~ THEN BEGIN 38 // from: 36.2
  SAY #42856 /* ~Ты испытываешь судьбу, «вождь».~ */
  IF ~~ THEN REPLY #41249 /* ~Прости меня, Мурс. Я не хотел<PRO_HIMHER> обидеть. Когда я столкнусь с крестоносцами, мне может понадобиться помощь. Сможешь ли ты и твой народ помочь мне?~ */ GOTO 40
  IF ~~ THEN REPLY #41250 /* ~Нет смысла в судьбе, если ты не собираешься ее испытывать. Что еще ты можешь сделать для меня?~ */ GOTO 40
  IF ~~ THEN REPLY #41251 /* ~Не испытывай свою. Мне понадобится подкрепление, когда я окажусь перед Каэлар. Это проблема?~ */ GOTO 40
END

IF ~~ THEN BEGIN 39 // from: 36.3
  SAY #42861 /* ~Ты оскорбляешь Слага? Это чересчур! Мурс врежет тебе... раздавит, как блоху!~ */
  IF ~~ THEN DO ~SetGlobal("BD_AllOgresHostile","MYAREA",1)
~ EXIT
END

IF ~~ THEN BEGIN 40 // from: 37.0 37.1 37.2 38.0 38.1 38.2
  SAY #41252 /* ~Потребуется время, чтобы привлечь других. Но в нужный час мы примем бой рядом с тобой.~ */
  IF ~~ THEN REPLY #41253 /* ~Тогда победа гарантирована.~ */ DO ~SetGlobal("BD_OgreReinforcements","GLOBAL",1)
~ GOTO 48
  IF ~~ THEN REPLY #41254 /* ~Внезапное появление подкрепления огров никогда не помешает в битве.~ */ DO ~SetGlobal("BD_OgreReinforcements","GLOBAL",1)
~ GOTO 48
  IF ~~ THEN REPLY #41255 /* ~Посмотрим, на что вы годны.~ */ DO ~SetGlobal("BD_OgreReinforcements","GLOBAL",1)
~ GOTO 48
END

IF ~~ THEN BEGIN 41 // from: 25.0 25.1 25.2
  SAY #41256 /* ~Что ты еще хочешь?~ */
  IF ~~ THEN REPLY #41257 /* ~Мне кажется, мы можем помочь друг другу. Мне не нужен контроль над твоим лагерем. Я просто хочу пройти через эти подземные туннели.~ */ GOTO 43
  IF ~~ THEN REPLY #41259 /* ~Ты наверняка знаешь, как пройти через подземные туннели. Расскажи мне.~ */ GOTO 43
END

IF ~~ THEN BEGIN 42 // from:
  SAY #41260 /* ~Большинство наших припасов осталось позади, когда освободители напали, но ты можешь взять это.~ */
  IF ~  RandomNum(6,1)
~ THEN DO ~GiveItemCreate("bow18",LastTalkedToBy,0,0,0)
~ GOTO 43
  IF ~  RandomNum(6,2)
~ THEN DO ~GiveItemCreate("sw1h41",LastTalkedToBy,0,0,0)
~ GOTO 43
  IF ~  RandomNum(6,3)
~ THEN DO ~GiveItemCreate("blun15",LastTalkedToBy,0,0,0)
~ GOTO 43
  IF ~  RandomNum(6,4)
~ THEN DO ~GiveItemCreate("staf07",LastTalkedToBy,0,0,0)
~ GOTO 43
  IF ~  RandomNum(6,5)
~ THEN DO ~GiveItemCreate("shld29",LastTalkedToBy,0,0,0)
~ GOTO 43
  IF ~  RandomNum(6,6)
~ THEN DO ~GiveItemCreate("staf06",LastTalkedToBy,0,0,0)
~ GOTO 43
END

IF ~~ THEN BEGIN 43 // from: 41.0 41.1 42.0 42.1 42.2 42.3 42.4 42.5 46.1
  SAY #42845 /* ~Чтобы добраться до туннелей, тебе нужно пройти через лагерь сияющих, который находится прямо перед нашими старыми пещерами.~ */
  IF ~~ THEN GOTO 44
END

IF ~~ THEN BEGIN 44 // from: 43.0
  SAY #42862 /* ~После лагеря поверни на запад и не сходи с тропы. На юго-западе место темных друидов. Туда не ходи.~ */
  IF ~~ THEN GOTO 45
END

IF ~~ THEN BEGIN 45 // from: 44.0
  SAY #42863 /* ~Когда увидишь тропу, следуй по ней на север. Она приведет тебя к туннелям, которые проходят под замком.~ */
  IF ~~ THEN GOTO 46
END

IF ~~ THEN BEGIN 46 // from: 45.0
  SAY #42864 /* ~Ясно?~ */
  IF ~~ THEN REPLY #42865 /* ~Ясно.~ */ DO ~AddJournalEntry(43893,INFO)
AddJournalEntry(43894,QUEST)
~ GOTO 47
  IF ~~ THEN REPLY #42851 /* ~Можешь снова перечислить направления?~ */ DO ~AddJournalEntry(43893,INFO)
AddJournalEntry(43894,QUEST)
~ GOTO 43
END

IF ~~ THEN BEGIN 47 // from: 46.0
  SAY #41261 /* ~Если ты найдешь Слага, пожалуйста отпусти его. Я дам тебе всё, что у меня есть.~ */
  IF ~~ THEN REPLY #42853 /* ~Я найду твоего товарища и спасу всех заключенных, клянусь.~ */ GOTO 48
  IF ~~ THEN REPLY #42854 /* ~Никогда не бывает слишком много огров в должниках.~ */ GOTO 48
  IF ~~ THEN REPLY #42855 /* ~Сам ищи своего товарища. У меня есть дела поважнее, чем тратить время на поиски огра-бандита, достаточно глупого, чтобы попасть в плен.~ */ GOTO 49
END

IF ~~ THEN BEGIN 48 // from: 40.0 40.1 40.2 47.0 47.1
  SAY #41265 /* ~Эй, Вапрак, помоги <PRO_RACE>у найти моего Слага. Приведи его ко мне... пожалуйста.~ */
  IF ~~ THEN DO ~SetGlobal("BD_MursAlly","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 49 // from: 47.2
  SAY #41266 /* ~Теперь иди.~ */
  IF ~~ THEN DO ~SetGlobal("BD_MursAlly","GLOBAL",1)
~ EXIT
END

IF ~  Dead("bdslug")
Global("BD_325ReturnedtoMurs","GLOBAL",0)
!AreaCheck("bd4000")
~ THEN BEGIN 50 // from:
  SAY #51609 /* ~Ты нашёл вождя? Ты вернул моего Слуга обратно?~ */
  IF ~~ THEN REPLY #51610 /* ~Ещё нет. Я продолжу поиски.~ */ GOTO 51
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #51611 /* ~Я нашёл его. Мне жаль, Мурс. Сияющие убили Слуга и остальных огров.~ */ GOTO 52
  IF ~  !CheckStatGT(Player1,13,CHR)
~ THEN REPLY #51611 /* ~Я нашёл его. Мне жаль, Мурс. Сияющие убили Слуга и остальных огров.~ */ GOTO 54
  IF ~~ THEN REPLY #51612 /* ~Твой супруг совершил роковую ошибку, что пересёк мне дорого. Я убил его.~ */ GOTO 54
END

IF ~~ THEN BEGIN 51 // from: 50.0
  SAY #51613 /* ~Иди найди его сейчас. Сейчас же! Пожалуйста?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 52 // from: 50.1
  SAY #51614 /* ~Слаг! НЕТ! Как такое возможно? Как я буду дальше без его волосатых рук, которые обнимают меня?~ */
  IF ~~ THEN REPLY #51615 /* ~Он умер достойно, сражаясь со своим врагом всем, что у него было под рукой.~ */ GOTO 53
  IF ~~ THEN REPLY #51616 /* ~Он был чрезвычайно волосатым, даже для огра.~ */ GOTO 53
  IF ~~ THEN REPLY #51617 /* ~Утри слёзы, женщина. Они его не вернут.~ */ GOTO 53
END

IF ~~ THEN BEGIN 53 // from: 52.0 52.1 52.2
  SAY #51618 /* ~По крайне мере, я знаю, что с ним случилось. Вот, возьми это. Раньше это принадлежало Слугу. Теперь тебе.~ */
  IF ~~ THEN DO ~SetGlobal("BD_325ReturnedtoMurs","GLOBAL",1)
GiveItemCreate("BDAMUL24",LastTalkedToBy,0,0,0)
~ EXIT
END

IF ~~ THEN BEGIN 54 // from: 50.2 50.3
  SAY #51619 /* ~Но ты должен был найти Слуга - вернуть его мне! Бестолочь! Я УБЬЮ ТЕБЯ!~ */
  IF ~~ THEN DO ~SetGlobal("BD_325ReturnedtoMurs","GLOBAL",1)
SetGlobal("BD_AllOgresHostile","MYAREA",1)
~ EXIT
END

IF ~  Global("BD_DungeonSlug","GLOBAL",2)
Global("BD_325ReturnedtoMurs","GLOBAL",0)
!AreaCheck("bd4000")
~ THEN BEGIN 55 // from:
  SAY #51620 /* ~Герой вернулся!~ */
  IF ~~ THEN REPLY #51621 /* ~Рад встрече, Слаг и Мурс.~ */ EXTERN ~BDSLUG~ 23
  IF ~~ THEN REPLY #51622 /* ~Так и есть. Судя по вашему приветствию, всё хорошо?~ */ EXTERN ~BDSLUG~ 23
  IF ~~ THEN REPLY #51623 /* ~Я пришёл за своей платой.~ */ EXTERN ~BDSLUG~ 25
END

IF ~~ THEN BEGIN 56 // from:
  SAY #51629 /* ~Я не пускать Слага никуда. Для нас больше нет сражений с сияющими, Слаг!~ */
  IF ~~ THEN EXTERN ~BDSLUG~ 24
END

IF ~~ THEN BEGIN 57 // from:
  SAY #51635 /* ~Теперь у тебя есть друг, <PRO_RACE>. Вапрак принимает тебя, как огра. Это хорошо.~ */
  IF ~~ THEN DO ~SetGlobal("BD_325ReturnedtoMurs","GLOBAL",1)
AddJournalEntry(61893,QUEST_DONE)
AddexperienceParty(6000)
~ EXIT
END

IF ~  Global("BD_MursAlly","GLOBAL",1)
!AreaCheck("bd4000")
~ THEN BEGIN 58 // from:
  SAY #41267 /* ~Теперь иди. Я больше ничем не могу тебе помочь.~ */
  IF ~~ THEN EXIT
END
