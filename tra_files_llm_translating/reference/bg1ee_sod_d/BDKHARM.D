// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDKHARM.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDKHARM~

IF ~  Global("bd_kharm_plot","bd2000",0)
GlobalLT("bd_plot","global",240)
~ THEN BEGIN 0 // from:
  SAY #36228 /* ~Ты, кто ты?~ [BD36228] */
  IF ~  Global("bd_sdd201_missing_patrol","GLOBAL",3)
Global("bd_sdd201_missing_keherram","GLOBAL",2)
~ THEN REPLY #64171 /* ~Я тот, кто нашёл вашего племянника, сэр.~ */ DO ~SetGlobal("bd_kharm_plot","bd2000",1)
SetGlobal("bd_sdd201_missing_patrol","GLOBAL",4)
~ GOTO 1
  IF ~  Global("bd_sdd201_missing_patrol","GLOBAL",3)
GlobalGT("bd_sdd201_missing_keherram","GLOBAL",2)
~ THEN REPLY #64171 /* ~Я тот, кто нашёл вашего племянника, сэр.~ */ DO ~SetGlobal("bd_kharm_plot","bd2000",1)
SetGlobal("bd_sdd201_missing_patrol","GLOBAL",4)
~ GOTO 2
  IF ~  Gender(Player1,MALE)
~ THEN REPLY #36229 /* ~Лиам Энслер, сэр.~ */ DO ~SetGlobal("bd_kharm_plot","bd2000",1)
~ GOTO 6
  IF ~  Gender(Player1,FEMALE)
~ THEN REPLY #36230 /* ~Лиан Энслер, сэр.~ */ DO ~SetGlobal("bd_kharm_plot","bd2000",1)
~ GOTO 6
  IF ~~ THEN REPLY #36231 /* ~Я <CHARNAME>.~ */ DO ~SetGlobal("bd_kharm_plot","bd2000",1)
SetGlobal("bd_told_kharm_im_charname","bd2000",1)
~ GOTO 6
  IF ~~ THEN REPLY #36232 /* ~Проблема.~ */ DO ~SetGlobal("bd_kharm_plot","bd2000",1)
~ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0 20.1
  SAY #64172 /* ~Да, верно, он рассказал о тебе. Этому идиоту нужен постоянный телохранитель, чтобы за ним присматривать. Тем не менее, я благодарен. Вот, возьми это в знак моей признательности.~ [BD64172] */
  IF ~~ THEN REPLY #64173 /* ~Спасибо, сэр.~ */ DO ~GiveGoldForce(250)
~ GOTO 10
  IF ~  PartyHasItem("bdmisc51")
~ THEN REPLY #64174 /* ~Я также нашёл Охранный камень, когда освобождал вашего племянника. Этот камень может открыть доступ в Бриджфорт.~ */ GOTO 8
  IF ~  Global("bd_sdd271_kharms_orders","GLOBAL",0)
~ THEN REPLY #64175 /* ~Могу я ещё быть чем-то полезен, сэр?~ */ GOTO 9
  IF ~~ THEN REPLY #64176 /* ~Я пойду.~ */ GOTO 10
END

IF ~~ THEN BEGIN 2 // from: 0.1 20.2
  SAY #64177 /* ~Да, ты тот, кто обнаружил, что этот идиот пошёл и убил себя. Одной проблемой меньше. Спасибо за это.~ [BD64177] */
  IF ~~ THEN REPLY #64178 /* ~Спасибо, сэр.~ */ GOTO 10
  IF ~  PartyHasItem("bdmisc51")
~ THEN REPLY #64179 /* ~Я также нашёл Охранный камень, когда освобождал вашего племянника. Этот камень может открыть доступ в Бриджфорт.~ */ GOTO 8
  IF ~  Global("bd_sdd271_kharms_orders","GLOBAL",0)
~ THEN REPLY #64180 /* ~Могу я ещё быть чем-то полезен, сэр?~ */ GOTO 9
  IF ~~ THEN REPLY #64181 /* ~Я пойду.~ */ GOTO 10
END

IF ~~ THEN BEGIN 3 // from: 0.5 5.2 17.2
  SAY #36233 /* ~Не хами мне рекрут! Одно мое слово и все, кого ты здесь видишь, набросятся на тебя. Ты же не хочешь сражаться со всем лагерем?~ [BD36233] */
  IF ~~ THEN REPLY #36234 /* ~Я никак не привыкну к армейским порядкам, сэр. Простите меня.~ */ GOTO 5
  IF ~~ THEN REPLY #36235 /* ~Извините, сэр. Я просто всё еще под впечатлением от того, что буду сражаться за Каэлар.~ */ GOTO 5
  IF ~~ THEN REPLY #36236 /* ~Ну давай, грязная псина.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.2 13.2
  SAY #36237 /* ~Слуги Каэлар! Убейте эту невежу!~ [BD36237] */
  IF ~~ THEN DO ~SetGlobal("bd_enemy_gone_hostile","bd2000",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.0 3.1
  SAY #36238 /* ~Вот такое отношение я и хотел увидеть. Как давно ты с нами?~ [BD36238] */
  IF ~~ THEN REPLY #36239 /* ~Всего пару дней, сэр.~ */ GOTO 6
  IF ~  GlobalGT("bd_munsch_plot","global",1)
~ THEN REPLY #36240 /* ~Делгар Манч рекрутировал меня пару дней назад.~ */ GOTO 14
  IF ~~ THEN REPLY #36241 /* ~А я и не с вами. Не люблю быть на стороне проигравших.~ */ GOTO 3
END

IF ~~ THEN BEGIN 6 // from: 0.2 0.3 0.4 5.0
  SAY #36242 /* ~Я не узнаю тебя.~ [BD36242] */
  IF ~  GlobalGT("bd_munsch_plot","global",1)
~ THEN REPLY #36243 /* ~Меня рекрутировал Делгар Манч, сэр.~ */ GOTO 14
  IF ~~ THEN REPLY #36244 /* ~А должен?~ */ GOTO 17
  IF ~~ THEN REPLY #36245 /* ~И что с того?~ */ GOTO 17
END

IF ~~ THEN BEGIN 7 // from: 14.0 17.0
  SAY #36246 /* ~Манч ОБЯЗАН сначала представлять всех новых рекрутов мне, но он постоянно «забывает». Еще одна подобная оплошность и я отрублю ему ноги!~ [BD36246] */
  IF ~~ THEN REPLY #36247 /* ~Он показался мне... тугодумом, сэр.~ */ GOTO 18
  IF ~~ THEN REPLY #36248 /* ~Сложно найти хороших лидеров. Не понимаю, почему боги расставляют таких дураков, как он, на моем пути.~ */ GOTO 18
  IF ~  Global("bd_sdd271_kharms_orders","GLOBAL",0)
~ THEN REPLY #36249 /* ~Надеюсь, вы сделаете это, сэр. А сейчас мне следует приступить к моим обязанностям.~ */ GOTO 9
END

IF ~~ THEN BEGIN 8 // from: 1.1 2.1 20.3
  SAY #36255 /* ~Что?! Мы везде искали этот охранный камень. Ты хорошо зарекомендовал себя, солдат. У меня есть задание для тебя.~ [BD36255] */
  IF ~~ THEN DO ~SetGlobal("bd_sdd271_kharms_orders","GLOBAL",2)
~ GOTO 11
END

IF ~~ THEN BEGIN 9 // from: 1.2 2.2 7.2 18.0 19.0
  SAY #36256 /* ~Я отправил всех незанятых освободителей искать охранный камень. Они сказали, что его украли из форта и с его помощью мы сможем попасть внутрь. Если ты найдешь его, неси мне, и я дам тебе важное задание.~ [BD36256] */
  IF ~~ THEN DO ~SetGlobal("bd_bf_wardstone_plot","global",1)
SetGlobal("bd_sdd271_kharms_orders","GLOBAL",1)
AddJournalEntry(64182,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 1.0 1.3 2.0 2.3 20.4
  SAY #36257 /* ~Разойтись.~ [BD36257] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 8.0
  SAY #36268 /* ~Этот охранный камень активирует телепорт на восточной стороне форта. Мы не можем отправить в него все наши силы, но маленький отряд, вроде вашего, сможет проникнуть туда.~ [BD36268] */
  IF ~~ THEN REPLY #36269 /* ~А когда мы проникнем внутрь, мы должны будем опустить мост, чтобы остальные наши люди прорвались внутрь.~ */ GOTO 13
  IF ~~ THEN REPLY #36270 /* ~Звучит опасно. Вообще-то даже самоубийственно.~ */ GOTO 12
  IF ~~ THEN REPLY #36271 /* ~Очень рискованно.~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.1 11.2
  SAY #36272 /* ~Докажи свою верность Сияющей Леди. Проникни в Бриджфорт, опусти мост. Мы перебьем неверующих еще до того, как они поймут, что случилось.~ [BD36272] */
  IF ~~ THEN REPLY #36273 /* ~Не думаю, что я подойду для этой работы.~ */ GOTO 15
  IF ~~ THEN REPLY #36274 /* ~Ох, они узнают, что случилось. Поверь мне.~ */ GOTO 13
  IF ~~ THEN REPLY #36275 /* ~Быстро. Коварно. Мне нравится.~ */ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 11.0 12.1 12.2
  SAY #36276 /* ~Ты сделаешь это?~ [BD36276] */
  IF ~~ THEN REPLY #36277 /* ~Да, сэр.~ */ GOTO 16
  IF ~~ THEN REPLY #36278 /* ~Это... ну ладно, это действительно немного опасно. Я имею ввиду, опасно для тех, кто попадет туда.~ */ GOTO 15
  IF ~~ THEN REPLY #36279 /* ~Никогда! Если надо, я погибну, защищая Бриджфорт. Каждый, кто носит знак Каэлар погибнет от моей руки!~ */ GOTO 4
END

IF ~~ THEN BEGIN 14 // from: 5.1 6.0
  SAY #36282 /* ~Манч! Этот крысомордый, маленький... Я лейтенант Кхарм. Я отвечаю за всех потенциальных рекрутов Осепительно Белого батальона.~ [BD36282] */
  IF ~~ THEN DO ~SetGlobal("bd_pc_knows_kharm","global",1)
~ GOTO 7
END

IF ~~ THEN BEGIN 15 // from: 12.0 13.1
  SAY #36283 /* ~Это ОПАСНОЕ задание... но это ТВОЕ задание. Проникни в форт и опусти мост, или я насажу твою голову на пику! Разойтись!~ [BD36283] */
  IF ~~ THEN DO ~AddJournalEntry(58035,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 13.0
  SAY #36289 /* ~Хорошо. Выдвигайся!~ [BD36289] */
  IF ~~ THEN DO ~AddJournalEntry(58035,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 6.1 6.2
  SAY #36290 /* ~Я лейтенант Кхарм. Я отвечаю за новых рекрутов Ослепительно Белого батальона. О котором тебе УЖЕ следовало бы знать...~ [BD36290] */
  IF ~  GlobalGT("bd_munsch_plot","global",1)
~ THEN REPLY #36291 /* ~Меня рекрутировал Делгар Манч, сэр.~ */ DO ~SetGlobal("bd_pc_knows_kharm","global",1)
~ GOTO 7
  IF ~~ THEN REPLY #36292 /* ~Ты лейтенант Кхарм? Я везде тебя ищу. Мне сказали, что ты дашь мне задание.~ */ DO ~SetGlobal("bd_pc_knows_kharm","global",1)
~ GOTO 19
  IF ~~ THEN REPLY #36293 /* ~Ох, я знаю. Просто меня это не волнует.~ */ DO ~SetGlobal("bd_pc_knows_kharm","global",1)
~ GOTO 3
END

IF ~~ THEN BEGIN 18 // from: 7.0 7.1
  SAY #36294 /* ~Мне нравится твой настрой, рекрут. Как же ты проявишь себя передо мной... тем, кто заправляет здесь всем?~ [BD36294] */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 19 // from: 17.1
  SAY #36297 /* ~Задание, да. Есть тут одно дело...~ [BD36297] */
  IF ~~ THEN GOTO 9
END

IF ~  Global("bd_kharm_plot","bd2000",1)
GlobalLT("bd_plot","global",240)
~ THEN BEGIN 20 // from:
  SAY #64183 /* ~Что?~ [BD64183] */
  IF ~  Global("bd_sdd271_kharms_orders","GLOBAL",2)
~ THEN REPLY #64184 /* ~Я не уверен, что смогу опустить подъёмный мост Бриджфорта. Не думаю, что я подхожу для этой работы.~ */ GOTO 21
  IF ~  Global("bd_sdd201_missing_patrol","GLOBAL",3)
Global("bd_sdd201_missing_keherram","GLOBAL",2)
~ THEN REPLY #70597 /* ~Вы дядя Кехерема, или нет? Я нашёл его.~ */ DO ~SetGlobal("bd_sdd201_missing_patrol","GLOBAL",4)
~ GOTO 1
  IF ~  Global("bd_sdd201_missing_patrol","GLOBAL",3)
GlobalGT("bd_sdd201_missing_keherram","GLOBAL",2)
~ THEN REPLY #70597 /* ~Вы дядя Кехерема, или нет? Я нашёл его.~ */ DO ~SetGlobal("bd_sdd201_missing_patrol","GLOBAL",4)
~ GOTO 2
  IF ~  PartyHasItem("bdmisc51")
Global("bd_sdd271_kharms_orders","GLOBAL",1)
~ THEN REPLY #64185 /* ~Я нашёл Охранный камень.~ */ GOTO 8
  IF ~~ THEN REPLY #64186 /* ~Ничего, сэр.~ */ GOTO 10
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #58039 /* ~Обсуждаешь мои приказы? Это плохая идея, рекрут. Я хочу, чтобы мост был опущен. Тебе понятно?~ [BD58039] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 22 // from:
  SAY #37187 /* ~Ну, э-э... да, милорд. Это правда, я попросил <PRO_HIMHER> пробраться в форт и впустить нас.~ [BD37187] */
  IF ~~ THEN EXTERN ~BDBARGHE~ 59
END
