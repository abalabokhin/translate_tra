// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDBELT.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDBELT~

IF ~  AreaCheck("bd0035")
Global("bd_mdd1697_plot","global",0)
!Gender(Player1,FEMALE)
~ THEN BEGIN 0 // from:
  SAY #69759 /* ~...Мы слышали показания тех, кто ходил с Пламенным Кулаком к замку Драконьего Копья. Первого похода к замку Драконьего Копья. Многие рассказывали о том, как обвиняемого нашли в главном зале Драконьего Копья, а Ски Сильвершилд мертвой у его ног.~ [BD69759] */
  IF ~~ THEN DO ~StartCutSceneMode()
SetCutSceneLite(TRUE)
SetGlobal("bd_mdd1697_plot","global",5)
SmallWait(5)
ApplySpellRES("bdslow","bence_guard")
ApplySpellRES("bdslow","bdbence")
ActionOverride("bence_guard",MoveToPoint([746.729]))
SmallWait(5)
ActionOverride("bdbence",MoveToPoint([621.720]))
SmallWait(55)
ActionOverride("bence_guard",Face(SSW))
Face(E)
SmallWait(25)
Face(SSW)
ActionOverride("bdbence",Face(SW))
SmallWait(6)
StartDialogNoSet("Commoner_talk1")
~ EXIT
END

IF ~  AreaCheck("bd0035")
Global("bd_mdd1697_plot","global",0)
~ THEN BEGIN 1 // from:
  SAY #70367 /* ~...Мы выслушали показания тех, кто путешествовал с экспедицией Пламенного Кулака к Замку Драконьего Копья. Много было сказано о том, как обвиняемый был найден в главном зале Замка Драконьего Копья возле бездыханной Ски Сильвершилд.~ [BD70367] */
  IF ~~ THEN DO ~StartCutSceneMode()
SetCutSceneLite(TRUE)
SetGlobal("bd_mdd1697_plot","global",5)
SmallWait(5)
ApplySpellRES("bdslow","bence_guard")
ApplySpellRES("bdslow","bdbence")
ActionOverride("bence_guard",MoveToPoint([746.729]))
SmallWait(5)
ActionOverride("bdbence",MoveToPoint([621.720]))
SmallWait(55)
ActionOverride("bence_guard",Face(SSW))
Face(E)
SmallWait(25)
Face(SSW)
ActionOverride("bdbence",Face(SW))
SmallWait(6)
StartDialogNoSet("Commoner_talk1")
~ EXIT
END

IF ~  AreaCheck("bd0035")
Global("bd_mdd1697_plot","global",5)
~ THEN BEGIN 2 // from:
  SAY #69760 /* ~Капрал Бенс Дункан свидетельствовал о тревожном инциденте с участием обвиняемого на Боарескирском Мосту. Он здесь, чтобы поделиться своими воспоминаниями.~ [BD69760] */
  IF ~~ THEN DO ~SetGlobal("bd_mdd1697_plot","global",10)
~ EXTERN ~BDBENCE~ 4
  IF ~  Gender(Player1,FEMALE)
~ THEN DO ~SetGlobal("bd_mdd1697_plot","global",10)
~ EXTERN ~BDBENCE~ 5
  IF ~  Global("bd_bridgefort_sabotaged","GLOBAL",1)
~ THEN DO ~SetGlobal("bd_mdd1697_plot","global",10)
~ EXTERN ~BDBENCE~ 1
  IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
~ THEN DO ~SetGlobal("bd_mdd1697_plot","global",10)
~ EXTERN ~BDBENCE~ 0
END

IF ~~ THEN BEGIN 3 // from:
  SAY #69765 /* ~Обвиняемый открыто признаёт своё испорченное происхождение. Его кровь не является доказательством вины. Но мы не можем забывать, что Саревок, человек, который имеет ту же наследственность, почти погрузил наш город в войну.~ [BD69765] */
  IF ~~ THEN DO ~IncrementGlobal("bd_trial_hero","bd0035",-1)
IncrementGlobal("bd_trial_evil","bd0035",1)
~ GOTO 6
END

IF ~~ THEN BEGIN 4 // from:
  SAY #70369 /* ~Обвиняемый открыто признаёт свое испорченное происхождение. Его кровь не является доказательством вины. Но мы не должны забывать, что Саревок, который был его роднёй, чуть не вверг наш город в войну.~ [BD70369] */
  IF ~~ THEN DO ~IncrementGlobal("bd_trial_hero","bd0035",-1)
IncrementGlobal("bd_trial_evil","bd0035",1)
~ GOTO 6
END

IF ~~ THEN BEGIN 5 // from:
  SAY #69766 /* ~Знак Баала сам по себе не доказывает его вины. Но он бросает тень подозрения на обвиняемого. Мы не должны забывать, что Саревок, другой, порождённый Баалом, привёл наш город на грань войны.~ [BD69766] */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 3.0 4.0 5.0
  SAY #70370 /* ~Спасибо за помощь, Капрал. Вы можете идти.~ [BD70370] */
  IF ~~ THEN DO ~SetCutSceneLite(TRUE)
ApplySpellRES("bdslow","bence_guard")
ApplySpellRES("bdslow","bdbence")
ActionOverride("bdbence",MoveToPoint([743.762]))
SmallWait(30)
ActionOverride("bence_guard",FaceObject("bdbence"))
ActionOverride("bdbence",Face(N))
SmallWait(15)
ActionOverride("bence_guard",MoveToPoint([1074.639]))
SmallWait(6)
ActionOverride("bdbence",MoveToPoint([1074.639]))
Face(SSW)
Wait(3)
FaceObject(Player1)
Wait(1)
StartDialogNoSet(Player1)
~ EXIT
END

IF ~  AreaCheck("bd0035")
Global("bd_mdd1697_plot","global",10)
~ THEN BEGIN 7 // from:
  SAY #70371 /* ~Что до тебя, <CHARNAME>...~ [BD70371] */
  IF ~~ THEN DO ~SetGlobal("bd_mdd1697_plot","global",15)
~ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #69767 /* ~Наши прорицатели предоставили доказательства твоих дел, начиная с тех пор, как ты покинул Врата Балдура, дела, которые свидетельствуют о твоём характере.~ [BD69767] */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #69768 /* ~ Есть ли что-нибудь, что ты хочешь сказать в свою защиту? ~ [BD69768] */
  IF ~~ THEN REPLY #69769 /* ~Я бы никогда не убил Ски. Все доказательства свидетельствуют о том, что я не убийца.~ */ GOTO 10
  IF ~~ THEN REPLY #69770 /* ~Я не помню, что произошло в замке, но я уверен, что я не убийца. Моя репутация - моя защита.~ */ GOTO 10
  IF ~~ THEN REPLY #69771 /* ~Я не герой. Я сделал много ужасных вещей в своей жизни... и сделал их с гордостью. Если бы я убил Ски Сильвершилд, я бы свободно признал это.~ */ GOTO 10
  IF ~  OR(7)
Global("bd_madele","bd0035",1)
Global("bd_poison","bd0035",1)
Global("bd_illness","bd0035",1)
Global("bd_traitor","bd0035",1)
Global("bd_thrix","bd0035",1)
Global("bd_paladin","bd0035",1)
Global("bd_reputation","bd0035",1)
~ THEN REPLY #69772 /* ~Я не знаю, убил ли я эту девушку. Всё как в тумане. Но кое о чём я хотел бы поведать.~ */ GOTO 10
  IF ~~ THEN REPLY #69773 /* ~Мне нечего сказать. Я жду решения суда.~ */ GOTO 13
END

IF ~~ THEN BEGIN 10 // from: 9.0 9.1 9.2 9.3 12.1
  SAY #69774 /* ~Уточни.~ */
  IF ~  Global("bd_madele","bd0035",1)
Global("bd_mdd420_morale","global",1)
~ THEN REPLY #69775 /* ~Когда я встретил бывшую жрицу Баала, я наставлял её искупить свои преступления и приумножить доброту в мире.~ */ DO ~IncrementGlobal("bd_trial_hero","bd0035",1)
IncrementGlobal("bd_trial_evil","bd0035",-1)
IncrementGlobal("bd_trial_case","bd0035",1)
SetGlobal("bd_madele","bd0035",2)
~ GOTO 11
  IF ~  Global("bd_madele","bd0035",1)
Global("bd_mdd420_morale","global",-1)
~ THEN REPLY #69776 /* ~У меня не было сомнений по поводу освобождения бывшей жрицы Баала и выпуска её в окружающий мир. Я признался бы немедленно, если бы отпустил убийцу.~ */ DO ~IncrementGlobal("bd_trial_hero","bd0035",-1)
IncrementGlobal("bd_trial_evil","bd0035",1)
IncrementGlobal("bd_trial_case","bd0035",1)
SetGlobal("bd_madele","bd0035",2)
~ GOTO 11
  IF ~  Global("bd_poison","bd0035",1)
Global("bd_MDD1001_morale","global",1)
~ THEN REPLY #69777 /* ~Меня попросили отравить припасы освободителей в замке Драконьего Копья, но я наотрез отказался. Яд и наёмные убийцы - инструменты трусов.~ */ DO ~IncrementGlobal("bd_trial_hero","bd0035",1)
IncrementGlobal("bd_trial_evil","bd0035",-1)
IncrementGlobal("bd_trial_case","bd0035",1)
SetGlobal("bd_poison","bd0035",2)
~ GOTO 11
  IF ~  Global("bd_poison","bd0035",1)
Global("bd_MDD1001_morale","global",-1)
~ THEN REPLY #69778 /* ~Мне поручили специальную миссию в замке Драконьего Копья: отравить припасы освободителей. На войне все средства хороши. Я согласился выполнить эту задачу. Я не скрываю, что это дело моих рук.~ */ DO ~IncrementGlobal("bd_trial_hero","bd0035",-1)
IncrementGlobal("bd_trial_evil","bd0035",1)
IncrementGlobal("bd_trial_case","bd0035",1)
SetGlobal("bd_poison","bd0035",2)
~ GOTO 11
  IF ~  Global("bd_illness","bd0035",1)
Global("bd_sdd302_uncommon_cold","global",3)
~ THEN REPLY #69779 /* ~Когда солдаты в лагере заболели, я мог бы порекомендовать убить их, чтобы предотвратить распространение инфекции. Вместо этого я сделал всё, что мог, чтобы найти лекарство. Я спрашиваю Вас, сделал бы так убийца?~ */ DO ~IncrementGlobal("bd_trial_hero","bd0035",1)
IncrementGlobal("bd_trial_evil","bd0035",-1)
IncrementGlobal("bd_trial_case","bd0035",1)
SetGlobal("bd_illness","bd0035",2)
~ GOTO 11
  IF ~  Global("bd_traitor","bd0035",1)
Global("SDD303_executed","global",1)
~ THEN REPLY #69780 /* ~Когда я нашёл предателя в лагере, я немедленно казнил его. Я бы сознался вам, если бы задумал жестокую смерть для Ски.~ */ DO ~IncrementGlobal("bd_trial_hero","bd0035",-1)
IncrementGlobal("bd_trial_evil","bd0035",1)
IncrementGlobal("bd_trial_case","bd0035",1)
SetGlobal("bd_traitor","bd0035",2)
~ GOTO 11
  IF ~  Global("bd_thrix","bd0035",1)
Global("bd_thrix_sacrifice_self","global",1)
~ THEN REPLY #69781 /* ~Преследование Каэлар привело меня к пустошам Авернуса. Демон предложил мне сделку - свободный проход в обмен на жизнь одного из моих товарищей. Я предложил себя.~ */ DO ~IncrementGlobal("bd_trial_hero","bd0035",1)
IncrementGlobal("bd_trial_evil","bd0035",-1)
IncrementGlobal("bd_trial_case","bd0035",1)
SetGlobal("bd_thrix","bd0035",2)
~ GOTO 11
  IF ~  Global("bd_thrix","bd0035",1)
Global("bd_thrix_sacrifice_companion","global",1)
~ THEN REPLY #69782 /* ~В глубинах Девяти Адов я с готовностью пожертвовал одним из моих спутников, не имея других способов пройти. Я охотно признаю это. Теперь спросите себя: почему я, взяв на себя ответственность за этот грех - за все мои грехи - всё же отрицаю, что я убил девочку?~ */ DO ~IncrementGlobal("bd_trial_hero","bd0035",-1)
IncrementGlobal("bd_trial_evil","bd0035",1)
IncrementGlobal("bd_trial_case","bd0035",1)
SetGlobal("bd_thrix","bd0035",2)
~ GOTO 11
  IF ~  Global("bd_paladin","bd0035",1)
Class(Player1,PALADIN_ALL)
!Kit(Player1,Blackguard)
~ THEN REPLY #69783 /* ~Я паладин, священный воин. Мой бог по-прежнему благословляет меня божественной силой. Если бы я был виновен в этом преступлении, это было бы не так.~ */ DO ~IncrementGlobal("bd_trial_hero","bd0035",1)
IncrementGlobal("bd_trial_evil","bd0035",-1)
IncrementGlobal("bd_trial_case","bd0035",1)
SetGlobal("bd_paladin","bd0035",2)
~ GOTO 11
  IF ~  Global("bd_paladin","bd0035",1)
Class(Player1,PALADIN_ALL)
Kit(Player1,Blackguard)
~ THEN REPLY #69784 /* ~Я служу силам тьмы. Я охотно заявляю об этом вам всем. Если бы я совершил это преступление, я бы признался в этом, и даже наслаждался бы этим.~ */ DO ~IncrementGlobal("bd_trial_hero","bd0035",-1)
IncrementGlobal("bd_trial_evil","bd0035",1)
IncrementGlobal("bd_trial_case","bd0035",1)
SetGlobal("bd_paladin","bd0035",2)
~ GOTO 11
  IF ~  Global("bd_reputation","bd0035",1)
ReputationGT(Player1,16)
~ THEN REPLY #69785 /* ~Мои деяния хорошо известны повсеместно. Многие называют меня «спасите<PRO_SONDAUGHTER>». Конечно, это многое говорит о моём характере.~ */ DO ~IncrementGlobal("bd_trial_hero","bd0035",1)
IncrementGlobal("bd_trial_evil","bd0035",-1)
IncrementGlobal("bd_trial_case","bd0035",1)
SetGlobal("bd_reputation","bd0035",2)
~ GOTO 11
  IF ~  Global("bd_reputation","bd0035",1)
ReputationLT(Player1,6)
~ THEN REPLY #69786 /* ~Мои дела известны во всей стране. Моя репутация говорит сама за себя - почему тогда я отрицаю это убийство?~ */ DO ~IncrementGlobal("bd_trial_hero","bd0035",-1)
IncrementGlobal("bd_trial_evil","bd0035",1)
IncrementGlobal("bd_trial_case","bd0035",1)
SetGlobal("bd_reputation","bd0035",2)
~ GOTO 11
  IF ~~ THEN REPLY #69787 /* ~Мне больше нечего сказать.~ */ GOTO 13
END

IF ~~ THEN BEGIN 11 // from: 10.0 10.1 10.2 10.3 10.4 10.5 10.6 10.7 10.8 10.9 10.10 10.11
  SAY #69788 /* ~Так, отмечено.~ [BD69788] */
  IF ~~ THEN GOTO 13
  IF ~  GlobalLT("bd_trial_case","bd0035",3)
~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.1
  SAY #69789 /* ~Есть ли что-нибудь ещё, что ты мог бы сказать в своё оправдание?~ [BD69789] */
  IF ~~ THEN REPLY #69790 /* ~Нет. Я готов к вашему решению.~ */ GOTO 13
  IF ~  OR(7)
Global("bd_madele","bd0035",1)
Global("bd_poison","bd0035",1)
Global("bd_illness","bd0035",1)
Global("bd_traitor","bd0035",1)
Global("bd_thrix","bd0035",1)
Global("bd_paladin","bd0035",1)
Global("bd_reputation","bd0035",1)
~ THEN REPLY #69791 /* ~Да, есть.~ */ GOTO 10
END

IF ~~ THEN BEGIN 13 // from: 9.4 10.12 11.0 12.0
  SAY #69792 /* ~Сегодня мы слышали много доказательств, как в твою пользу, так и против неё. Теперь мы... что это за шум?~ [BD69792] */
  IF ~~ THEN DO ~StartCutSceneMode()
Face(E)
ActionOverride("bdentar",JumpToPoint([1045.704]))
SmallWait(10)
ActionOverride("bdentar",MoveToPoint([810.757]))
SmallWait(6)
ActionOverride("Entar Guard 1",MoveToPoint([860.722]))
ActionOverride("Entar Guard 2",MoveToPoint([872.767]))
SmallWait(5)
ActionOverride("bdff1697",MoveToPoint([748.761]))
SmallWait(15)
ActionOverride("bdff1697",FaceObject("bdentar"))
DisplayStringWait("bdentar",70372)
ActionOverride("bdff1697",StartDialogNoSet("bdentar"))
~ EXIT
END

IF ~~ THEN BEGIN 14 // from:
  SAY #70374 /* ~Ты не должен этого делать, Энтар...~ [BD70374] */
  IF ~~ THEN EXTERN ~BDENTAR~ 1
END

IF ~~ THEN BEGIN 15 // from:
  SAY #69798 /* ~Эх, как не вовремя...~ [BD69798] */
  IF ~~ THEN EXTERN ~BDENTAR~ 3
END

IF ~  AreaCheck("bd0035")
Global("bd_mdd1697_plot","global",20)
~ THEN BEGIN 16 // from:
  SAY #69805 /* ~Горе отца - иррациональная вещь. Давайте возвратимся к фактам. <CHARNAME>, мы заслушали показания и твою защиту. Хочешь ли ты сказать что-нибудь ещё?~ [BD69805] */
  IF ~~ THEN REPLY #69806 /* ~Если у Вас есть волшебники, способные к прорицанию, возможно они смогут прояснить, кто убил Ски?~ */ DO ~SetGlobal("bd_mdd1697_plot","global",30)
ActionOverride("bdentar",DestroySelf())
~ GOTO 17
  IF ~~ THEN REPLY #69807 /* ~Что это за «кинжал», о котором говорил Герцог Сильвершилд? Что произошло с душой Ски?~ */ DO ~SetGlobal("bd_mdd1697_plot","global",30)
ActionOverride("bdentar",DestroySelf())
~ GOTO 18
  IF ~~ THEN REPLY #69808 /* ~Я уже не знаю, что ещё надо сделать, чтобы убедить Вас в моей невиновности. Боюсь, ваше мнение изменить невозможно.~ */ DO ~SetGlobal("bd_mdd1697_plot","global",30)
ActionOverride("bdentar",DestroySelf())
~ GOTO 18
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #69809 /* ~Могучая сила затеняет прорицание в период совершения убийства. Это само по себе очень подозрительно и указывает на преднамеренность. Однако мы изучили один важный факт.~ [BD69809] */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 16.1 16.2 17.0
  SAY #69810 /* ~Всматриваясь в магическую стихию, наши предсказатели увидели, что душа Ски Сильвершилд в данный момент томится в артефакте - кинжале, называемом Собиратель Душ. Все наши усилия определить местонахождение кинжала потерпели неудачу.~ [BD69810] */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #69811 /* ~Пока её сущность заключена в тюрьму, Ски никогда не сможет вернуться к жизни. Если бы мы смогли заполучить Собиратель Душ, она могла бы воскреснуть и подтвердить твою невиновность - если ты действительно невиновен.~ [BD69811] */
  IF ~~ THEN EXTERN ~BDNOBL90~ 0
END

IF ~~ THEN BEGIN 20 // from:
  SAY #69813 /* ~Пламенный Кулак возьмет под стражу заключённого до тех пор, пока не будет вынесен приговор. Уведите его.~ [BD69813] */
  IF ~~ THEN DO ~AddJournalEntry(69816,QUEST)
AddJournalEntry(69817,INFO)
StartCutSceneMode()
StartCutSceneEx("bdcut62",FALSE)
~ EXIT
  IF ~  !GlobalLT("bd_trial_evil","bd0035",3)
~ THEN DO ~SetGlobal("bd_trial_Innocent","GLOBAL",1)
SetGlobal("bd_player_exiled","global",1)
AddJournalEntry(69815,QUEST)
AddJournalEntry(69817,INFO)
StartCutSceneMode()
StartCutSceneEx("bdcut62",FALSE)
~ EXIT
  IF ~  !GlobalLT("bd_trial_hero","bd0035",3)
~ THEN DO ~SetGlobal("bd_trial_Innocent","GLOBAL",1)
SetGlobal("bd_player_exiled","global",1)
AddJournalEntry(69814,QUEST)
AddJournalEntry(69817,INFO)
StartCutSceneMode()
StartCutSceneEx("bdcut62",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 21 // from:
  SAY #70377 /* ~Пламенный Кулак позаботится о заключённом, пока приговор не будет вынесен. Уведите его.~ [BD70377] */
  IF ~~ THEN DO ~AddJournalEntry(69816,QUEST)
AddJournalEntry(69817,INFO)
StartCutSceneMode()
StartCutSceneEx("bdcut62",FALSE)
~ EXIT
  IF ~  !GlobalLT("bd_trial_evil","bd0035",3)
~ THEN DO ~SetGlobal("bd_trial_Innocent","GLOBAL",1)
SetGlobal("bd_player_exiled","global",1)
AddJournalEntry(69815,QUEST)
AddJournalEntry(69817,INFO)
StartCutSceneMode()
StartCutSceneEx("bdcut62",FALSE)
~ EXIT
  IF ~  !GlobalLT("bd_trial_hero","bd0035",3)
~ THEN DO ~SetGlobal("bd_trial_Innocent","GLOBAL",1)
SetGlobal("bd_player_exiled","global",1)
AddJournalEntry(69814,QUEST)
AddJournalEntry(69817,INFO)
StartCutSceneMode()
StartCutSceneEx("bdcut62",FALSE)
~ EXIT
END

IF ~  AreaCheck("bd0104")
GlobalLT("bd_plot","global",620)
~ THEN BEGIN 22 // from:
  SAY #69820 /* ~С тобой все в порядке, <CHARNAME>?~ [BD69820] */
  IF ~~ THEN REPLY #69821 /* ~Герцог Белт, рад вас видеть. У меня есть новости. Я знаю, кто убил Ски.~ */ DO ~SetGlobal("bd_plot","global",620)
~ GOTO 30
  IF ~~ THEN REPLY #69822 /* ~Будь я проклят, если я буду выглядеть так же плохо после освобождения из камеры.~ */ DO ~SetGlobal("bd_plot","global",620)
~ GOTO 24
  IF ~~ THEN REPLY #69823 /* ~Хватит тратить время на пустые разговоры, Белт. У меня заканчивается терпение.~ */ DO ~SetGlobal("bd_plot","global",620)
~ GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 22.2 30.2
  SAY #69824 /* ~Как пожелаешь.~ [BD69824] */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 24 // from: 22.1 30.1 31.0
  SAY #69825 /* ~Если бы на твоём месте был кто-то другой, это было бы просто. Что касается Энтара, то это ОЧЕНЬ просто - он хочет твою голову. И это желание не пропадет в ближайшее время, пока его дочь остаётся в её нынешнем состоянии.~ [BD69825] */
  IF ~~ THEN DO ~SetGlobal("bd_sodep3","locals",1)
~ GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #69826 /* ~Но ты убийца Саревока. Герой Врат Балдура. Спаситель Драконьего Копья. Твои заслуги перед Побережьем Меча не подлежат сомнению.~ [BD69826] */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #69827 /* ~К несчастью, твоя наследственность также не подлежит сомнению. Для дитя Баала не может быть покоя. Те, что рядом с тобой, неизбежно пострадают, как пострадала Ски — это твоя натура.~ [BD69827] */
  IF ~~ THEN GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #69828 /* ~В городе много людей, готовых сражаться и умереть за тебя, но немало и таких, кто только и ждёт, чтобы опорочить твою кровь. У людей во Вратах Балдура разные мнения.~ [BD69828] */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 23.0 27.0
  SAY #69829 /* ~После долгих совещаний Эльтан, Лийе Джаннат и я решили, что было бы лучше всего, если бы ты — и твоя тьма — покинули Врата Балдура так тихо, как это вообще возможно.~ [BD69829] */
  IF ~~ THEN GOTO 32
  IF ~  Global("bd_sodep3","locals",0)
~ THEN GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 28.1
  SAY #69830 /* ~Великий Герцог Сильвершилд не согласен с этим. Абсолютно. Когда он узнает, что ты сбежал, он не успокоится, пока ты не умрёшь или пока Собиратель Душ не окажется у него.~ [BD69830] */
  IF ~~ THEN GOTO 32
END

IF ~~ THEN BEGIN 30 // from: 22.0
  SAY #69831 /* ~Ты знаешь имя убийцы? У тебя есть доказательства?~ [BD69831] */
  IF ~~ THEN REPLY #69832 /* ~У меня нет ни имени, ни доказательств его преступления, но, тем не менее, вы должны найти его, если хотите свершить справедливость.~ */ GOTO 31
  IF ~~ THEN REPLY #69833 /* ~Отпустите меня, и у вас будет и то, и другое.~ */ GOTO 24
  IF ~~ THEN REPLY #69834 /* ~Я могу предложить вам не более, чем моё слово, что я говорю правду. Если этого недостаточно, пусть будет так. Говорите, что хотели сказать и уходите.~ */ GOTO 23
END

IF ~~ THEN BEGIN 31 // from: 30.0
  SAY #69835 /* ~Справедливость — это идеал, к которому мы все должны стремиться. Но жизнь не терпит идеалов. Совет Четверых отдаёт предпочтение практике.~ [BD69835] */
  IF ~~ THEN GOTO 24
END

IF ~~ THEN BEGIN 32 // from: 28.0 29.0
  SAY #69836 /* ~Охрана выведет тебя из города. Это скудная награда за всё то, что ты сделал для нас, я знаю, но это лучшее, что мы можем для тебя сделать. Уходи куда-нибудь подальше отсюда и не возвращайся.~ [BD69836] */
  IF ~~ THEN GOTO 33
END

IF ~~ THEN BEGIN 33 // from: 32.0
  SAY #69837 /* ~Прощай, <CHARNAME>.~ [BD69837] */
  IF ~~ THEN DO ~AddMapNoteColor([1189.812],67511,RED)
AddJournalEntry(69838,QUEST)
StartCutSceneMode()
StartCutSceneEx("bdcut64a",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 34 // from:
  SAY #64716 /* ~Они там были. Но всё меняется.~ [BD64716] */
  IF ~~ THEN GOTO 35
END

IF ~~ THEN BEGIN 35 // from: 34.0
  SAY #64718 /* ~Освободительный поход нарушил торговлю на всём Побережье Меча. Сотни, тысячи жителей выгнаны из своих домов, разграблены поля и склады.~ [BD64718] */
  IF ~~ THEN GOTO 36
END

IF ~~ THEN BEGIN 36 // from: 35.0
  SAY #66716 /* ~Несколько недель назад мы отправили сотню воинов Пламенного Кулака, чтобы они вместе с солдатами Вотердипа и Даггерфорда выступили на крепость Каэлар — замок Драконье Копьё.~ [BD66716] */
  IF ~~ THEN EXTERN ~BDELTAN~ 2
END

IF ~~ THEN BEGIN 37 // from:
  SAY #64724 /* ~Возможно, тебе было бы и в радость оставить Каэлар Аргент в покое. Только вот она такой любезности тебе не окажет.~ [BD64724] */
  IF ~~ THEN EXTERN ~BDELTAN~ 5
END

IF ~~ THEN BEGIN 38 // from:
  SAY #64733 /* ~Отлично. Я знал, что мы не зря в тебя верим, <CHARNAME>.~ [BD64733] */
  IF ~~ THEN EXTERN ~BDELTAN~ 9
END

IF ~~ THEN BEGIN 39 // from:
  SAY #64739 /* ~Тебе не нужно идти в одиночку. Тебя поддержит Пламенный Кулак - и даже больше, если ты пожелаешь.~ [BD64739] */
  IF ~~ THEN GOTO 40
END

IF ~~ THEN BEGIN 40 // from: 39.0
  SAY #34317 /* ~Я знаю местонахождение твоих старых союзников, во всяком случае, некоторых из них. Капитан может сопроводить тебя к ним.~ [BD34317] */
  IF ~~ THEN REPLY #34318 /* ~Капитан Корвин? Я и мечтать не могу о лучшем компаньоне.~ */ EXTERN ~BDSCHAEL~ 22
  IF ~~ THEN REPLY #34319 /* ~Значит мы направляемся к ближайшей таверне, я полагаю?~ */ EXTERN ~BDSCHAEL~ 20
  IF ~~ THEN REPLY #57853 /* ~Раз уж сегодня было покушение на мою жизнь, я согласен.~ */ EXTERN ~BDSCHAEL~ 21
END

IF ~~ THEN BEGIN 41 // from:
  SAY #64741 /* ~Ты оказываешь неоценимую услугу для Врат Балдура, <CHARNAME>. Мы этого не забудем.~ [BD64741] */
  IF ~~ THEN DO ~SetGlobal("bd_plot_003","bd0102",2)
AddJournalEntry(56387,INFO)
AddJournalEntry(59617,QUEST)
AddJournalEntry(66701,QUEST_DONE)
ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("bdcut04",FALSE)
~ EXIT
END

IF ~  GlobalLT("BD_plot","global",55)
AreaCheck("bd0100")
~ THEN BEGIN 42 // from:
  SAY #55930 /* ~Прими мои извинения, <CHARNAME>. Я должен был обеспечить безопасность тебе и Имоен. Убийцы Каэлар - да что уж там, ЛЮБЫЕ убийцы - не должны были никогда проникнуть во дворец.~ [BD55930] */
  IF ~  Global("SOD_fromimport","global",1)
~ THEN REPLY #55932 /* ~Иногда случается всякое. Но что, дьявол побери, случилось с вашим голосом?~ */ GOTO 47
  IF ~~ THEN REPLY #55931 /* ~Где есть желание, там есть и возможности.~ */ GOTO 45
  IF ~~ THEN REPLY #55933 /* ~Что мы знаем о заказчице убийц?~ */ GOTO 51
  IF ~  CheckStatGT(Player1,14,INT)
~ THEN REPLY #55934 /* ~Важно понять их намерения. Ведь в этих стенах были правители Врат Балдура, а они целились на меня.~ */ GOTO 44
  IF ~~ THEN REPLY #55935 /* ~Этот город расслабился после моих побед. Первой жертвой пала бдительность.~ */ GOTO 43
END

IF ~~ THEN BEGIN 43 // from: 42.4
  SAY #55936 /* ~То, что случилось с Имоен, легло бременем мне на плечи. Это грубое напоминание, но необходимое. Сейчас это мало утешает, но даю тебе слово: я удвою свои усилия по обеспечению безопасности в городе.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 44 // from: 42.3
  SAY #55937 /* ~Та же мысль приходила мне в голову. Возможно, они надеялись, что смогут убить всех во дворце, а ты был лишь одним из многих, кого Каэлар пыталась уничтожить.~ */
  IF ~~ THEN GOTO 45
END

IF ~~ THEN BEGIN 45 // from: 42.1 44.0
  SAY #55938 /* ~По общему мнению, воля у Сияющей Леди железная, как и у её последователей. Однако она слишком доверяет наёмникам - определённая сумма денег может обернуться нашим преимуществом.~ */
  IF ~~ THEN REPLY #55939 /* ~Если змее отрезать голову, то её тело умрёт. Что мы знаем о Каэлар Аргент?~ */ GOTO 51
  IF ~~ THEN REPLY #55940 /* ~Я не уверен, что люди, которые полагаются на Пламенный Кулак, должны расплачиваться из свего кошелька ещё и за перекуп наёмников...~ */ GOTO 56
  IF ~~ THEN REPLY #55941 /* ~Я - единственное преимущество, которое вам понадобится. Каэлар Аргент напала на меня, и она за это умрёт.~ */ GOTO 46
END

IF ~~ THEN BEGIN 46 // from: 45.2 51.2 52.2
  SAY #55942 /* ~Учитывая твой успех с Саревком, я не поставлю против тебя ни монетки. Нам повезло, что ты на нашей стороне.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 47 // from: 42.0
  SAY #66720 /* ~Ах, да, ты вероятно не знал... Старый «друг» из моих приключенческих дней догнал меня незадолго до начала железного кризиса.~ */
  IF ~~ THEN GOTO 48
END

IF ~~ THEN BEGIN 48 // from: 47.0
  SAY #55943 /* ~Пламенный Кулак справился с ней, но она успела проклясть меня. Это раздражает, но не опасно для жизни. Несмотря на это, я рад, что мой настоящий голос восстановлен.~ */
  IF ~~ THEN REPLY #55944 /* ~Могу представить. Что вы можете сказать мне об этой Каэлар Аргент?~ */ GOTO 51
  IF ~~ THEN REPLY #55945 /* ~Как и я. Мне всегда казалось любопытным, что голос у человека вашей репутации звучит так... раздражающе.~ */ GOTO 49
  IF ~~ THEN REPLY #55946 /* ~Я пойду. У меня много дел до начала похода.~ */ GOTO 55
END

IF ~~ THEN BEGIN 49 // from: 48.1
  SAY #55947 /* ~Меня это не слишком беспокоило, хотя, конечно, что-то изменилось. В любом случае, это решено, хвала богам.~ */
  IF ~~ THEN REPLY #55948 /* ~У меня много дел, и, я уверен, что у вас тоже. Я пойду.~ */ GOTO 55
  IF ~~ THEN REPLY #55949 /* ~Что вы можете сказать мне о Каэлар Аргент?~ */ GOTO 51
  IF ~~ THEN REPLY #55950 /* ~Хватит разговоров. Ни у одного из нас нет времени тратить его на мелочи.~ */ GOTO 55
END

IF ~~ THEN BEGIN 50 // from:
  SAY #55951 /* ~Согласен. Если ты будешь выходить из дворца, обязательно возьми с собой капитана Корвин. Я не хочу потерять героя Врат Балдура - особенно до разрешения ситуации с Каэлар.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 51 // from: 42.2 45.0 48.0 49.1 56.0
  SAY #55952 /* ~Хотел бы я, чтоб было больше, что сказать. Наши разведчики у Когтей Тролля и Высокого Топи достигли мало успеха, отслеживая её передвижения. Многие из наших людей пропали без вести, или, хуже того, дезертировали, чтобы примкнуть к ней.~ */
  IF ~~ THEN REPLY #55953 /* ~Что могло повернуть верных солдат против своего города?~ */ GOTO 52
  IF ~  OR(2)
Class(Player1,CLERIC_ALL)
Class(Player1,PALADIN_ALL)
~ THEN REPLY #55954 /* ~Освободительный поход приписывает действиям Каэлар божественное провидение.~ */ GOTO 52
  IF ~~ THEN REPLY #55955 /* ~Все они падут, как и их хозяйка.~ */ GOTO 46
END

IF ~~ THEN BEGIN 52 // from: 51.0 51.1
  SAY #55956 /* ~Приверженцы многих конфессий стекаются к ее знамёнам. То, чего она хочет достичь, довольно... расплывчато. Но это не уменьшает преданность её последователей.~ */
  IF ~~ THEN REPLY #55958 /* ~Это всё, что мы знаем о женщине, угрожающей нам и всему Побережью Меча?~ */ GOTO 53
  IF ~~ THEN REPLY #55957 /* ~Фанатичные последователи, непонятные цели, неизвестные планы и стратегия. Если она хочет вести с нами войну, мы пока проигрываем. Что ещё мы знаем?~ */ GOTO 53
  IF ~~ THEN REPLY #55959 /* ~Достаточно стали и магии, чтобы остановить любой Освободительный поход.~ */ GOTO 46
END

IF ~~ THEN BEGIN 53 // from: 52.0 52.1
  SAY #55960 /* ~Впервые она появилась на Высоком Топи с горсткой последователей. Их ряды быстро росли. Сначала их усилия были направлены на то, чтобы взять Замок Драконьего Копья. Как только это было сделано, к ней стали стекаться ещё больше. Её войска шли во всех направлениях - и вот теперь дошли до нас.~ */
  IF ~~ THEN GOTO 54
END

IF ~~ THEN BEGIN 54 // from: 53.0
  SAY #55961 /* ~Я надеюсь, ты сможешь положить конец этой угрозе. Мы собираем собственные войска и готовимся к атаке.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 55 // from: 48.2 49.0 49.2 56.3 57.0 58.0
  SAY #55962 /* ~Спасибо тебе. Если ты пойдёшь в город, возьми с собой капитана Корвин и будь бдительнее. Я надеялся на мир после окончания железного кризиса, но, похоже, пока это не реально.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 56 // from: 45.1
  SAY #55963 /* ~Я понимаю твои опасения, но пока мы не узнаем больше об этой угрозе, мы должны рассматривать все варианты.~ */
  IF ~~ THEN REPLY #55964 /* ~Что мы знаем о Каэлар?~ */ GOTO 51
  IF ~  OR(12)
Class(Player1,FIGHTER)
Kit(Player1,BARBARIAN)
Class(Player1,RANGER)
Class(Player1,PALADIN)
Class(Player1,THIEF)
Class(Player1,FIGHTER_MAGE)
Class(Player1,FIGHTER_CLERIC)
Class(Player1,FIGHTER_THIEF)
Class(Player1,FIGHTER_MAGE_THIEF)
Class(Player1,FIGHTER_DRUID)
Class(Player1,FIGHTER_MAGE_CLERIC)
Class(Player1,MONK)
~ THEN REPLY #55965 /* ~Это хорошо в теории - но не стоит всерьёз рассматривать. Их действия и вызывают все проблемы.~ */ GOTO 57
  IF ~  OR(9)
Class(Player1,CLERIC)
Class(Player1,DRUID)
Class(Player1,MAGE)
Class(Player1,BARD)
Class(Player1,SORCERER)
Class(Player1,MAGE_THIEF)
Class(Player1,CLERIC_MAGE)
Class(Player1,CLERIC_THIEF)
Class(Player1,CLERIC_RANGER)
~ THEN REPLY #55965 /* ~Это хорошо в теории - но не стоит всерьёз рассматривать. Их действия и вызывают все проблемы.~ */ GOTO 58
  IF ~~ THEN REPLY #55966 /* ~Я уже знаю, что надо делать. Мой путь был определён после покушения Каэлар на меня.~ */ GOTO 55
END

IF ~~ THEN BEGIN 57 // from: 56.1
  SAY #55967 /* ~Действительно, <CHARNAME>, твой ум может оказаться сильнее и острее любого вражеского клинка. Продолжай свой путь, и, возможно, однажды ты сможешь стать одним из членов Совета Четверых.~ */
  IF ~~ THEN REPLY #55968 /* ~Это честь - быть полезным, там, где я нужен.~ */ GOTO 55
  IF ~~ THEN REPLY #55969 /* ~Вы мне льстите, сэр. Если бы у меня действительно был стратегический ум, я бы сейчас был на полпути к Калимшану, а не собирался на север к Драконьему Копью.~ */ GOTO 60
  IF ~~ THEN REPLY #55970 /* ~Я нацелен выше стен Врат Балдура, Белт.~ */ GOTO 59
END

IF ~~ THEN BEGIN 58 // from: 56.2
  SAY #55971 /* ~<CHARNAME>, ты умеешь действовать с умом, и у тебя есть что предложить городу, кроме магии и случайных фокусов. Продолжай свой путь, и однажды ты сможешь стать одним из членов Совета Четверых.~ */
  IF ~~ THEN REPLY #55972 /* ~Это честь - быть полезным, там, где я нужен.~ */ GOTO 55
  IF ~~ THEN REPLY #55973 /* ~Вы мне льстите, сэр. Если бы у меня действительно был стратегический ум, я бы сейчас был на полпути к Калимшану, а не собирался на север к Драконьему Копью.~ */ GOTO 60
  IF ~~ THEN REPLY #55974 /* ~Я нацелен выше стен Врат Балдура, Белт.~ */ GOTO 59
END

IF ~~ THEN BEGIN 59 // from: 57.2 58.2
  SAY #55975 /* ~Ты амбициозен, как я вижу - возможно, Драконье Копье обретёт нового лорда, когда падёт Каэлар Аргент. Время покажет.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 60 // from: 57.1 58.1
  SAY #55976 /* ~Сияющее море прекрасно в это время года. Если бы события развивались по-другому, я мог бы просто отправиться с тобой на юг. Но сейчас моё место здесь, а твоё в Драконьем Копье. Пусть Тимора благословит твой путь.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("BD_plot","global",56)
Global("bd_final_speech","global",0)
~ THEN BEGIN 61 // from:
  SAY #64896 /* ~С тобой наши надежды и молитвы. С твоей помощью, я уверен, мы сможем остановить Освободительный поход, пока он не стал ещё сильнее.~ [BD64896] */
  IF ~~ THEN DO ~SetGlobal("bd_final_speech","global",1)
~ EXTERN ~BDENTAR~ 41
END

IF ~~ THEN BEGIN 62 // from:
  SAY #64901 /* ~Вам придётся передвигаться по основным дорогам... слишком много народу, чтобы идти по бездорожью. Вы пересечёте Извилистую Реку через мост Прибрежного Пути. Это прямой путь к замку Драконьего Копья.~ */
  IF ~~ THEN EXTERN ~BDENTAR~ 42
END

IF ~~ THEN BEGIN 63 // from:
  SAY #64908 /* ~Пусть Тимора тебе улыбается, <CHARNAME>. Если кто-то и может остановить эту угрозу городу, то это ты.~ */
  IF ~~ THEN EXTERN ~BDENTAR~ 43
END

IF ~  Global("BD_plot","global",56)
Global("bd_final_speech","global",1)
~ THEN BEGIN 64 // from:
  SAY #68874 /* ~Да прибудет с тобой Тимора. Если кто-то и может положить конец этой угрозе городу, так это ты. Выходи через главную дверь, когда будешь готов.~ */
  IF ~~ THEN EXIT
END
