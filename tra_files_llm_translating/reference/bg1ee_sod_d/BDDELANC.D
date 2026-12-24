// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDDELANC.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDDELANC~

IF ~~ THEN BEGIN 0 // from:
  SAY #37502 /* ~Ты имеешь в виду своих пятьдесят солдат? Мое право отстаивают мои триста пятьдесят.~ [BD37502] */
  IF ~~ THEN EXTERN ~BDSTONEH~ 14
END

IF ~~ THEN BEGIN 1 // from:
  SAY #37504 /* ~И я ценю это. Но Врата Балдура и особенно Вотердип предоставили большую часть войск. Я не стану рисковать ими без необходимости.~ [BD37504] */
  IF ~~ THEN REPLY #37505 /* ~Чем я могу помочь здесь?~ */ GOTO 2
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN REPLY #37506 /* ~Бездействие несет свои собственные риски.~ */ EXTERN ~BDMINSCJ~ 88
  IF ~  !IsValidForPartyDialogue("MINSC")
~ THEN REPLY #37506 /* ~Бездействие несет свои собственные риски.~ */ GOTO 2
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN REPLY #37507 /* ~Молчать! Ваши голоса раздражают. Я больше не собираюсь их слушать.~ */ EXTERN ~BDCORWIJ~ 141
  IF ~  !IsValidForPartyDialogue("CORWIN")
~ THEN REPLY #37507 /* ~Молчать! Ваши голоса раздражают. Я больше не собираюсь их слушать.~ */ EXTERN ~BDSTONEH~ 15
END

IF ~  GlobalLT("bd_plot","global",305)
AreaCheck("bd3000")
~ THEN BEGIN 2 // from: 1.0 1.2
  SAY #37513 /* ~А ты кто, позволь узнать?~ [BD37513] */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",305)
~ EXTERN ~BDNEDERL~ 24
END

IF ~~ THEN BEGIN 3 // from:
  SAY #37515 /* ~Хейтер, пожалуйста, прояви ЧУТОЧКУ приличия...~ [BD37515] */
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN EXTERN ~BDDORNJ~ 40
  IF ~  !IsValidForPartyDialogue("DORN")
~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.1 7.0
  SAY #37521 /* ~Подкрепление, которое ты привел<PRO_HIMHER>, несомненно пригодится нам, <CHARNAME>. Но ТВОЕ присутствие довольно... проблематично. Многие... обеспокоены... историей с Мостом Боарескира. Лучше некоторое время держись подальше от лагеря.~ [BD37521] */
  IF ~~ THEN REPLY #37522 /* ~Я в твоем распоряжении. Что мне сделать?~ */ GOTO 8
  IF ~  IsValidForPartyDialogue("MKHIIN")
~ THEN REPLY #37523 /* ~Встреча в этом месте мне представлялась совсем иной, особенно учитывая то, что я пережил<PRO_HIMHER>, чтобы добраться сюда.~ */ EXTERN ~BDMKHIIJ~ 99
  IF ~  !IsValidForPartyDialogue("MKHIIN")
~ THEN REPLY #37523 /* ~Встреча в этом месте мне представлялась совсем иной, особенно учитывая то, что я пережил<PRO_HIMHER>, чтобы добраться сюда.~ */ EXTERN ~BDNEDERL~ 26
  IF ~~ THEN REPLY #37524 /* ~Ты вышлешь меня отсюда из-за нытья каких-то трусов? Что ты тогда за командир?~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.3
  SAY #37529 /* ~Весьма успешный.~ [BD37529] */
  IF ~~ THEN EXTERN ~BDNEDERL~ 26
  IF ~  IsValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~BDRASAAJ~ 34
END

IF ~~ THEN BEGIN 6 // from:
  SAY #37533 /* ~Если мы хотим победить крестовой поход, нужно поддерживать моральный дух войск. Твое присутствие не способствует этому.~ [BD37533] */
  IF ~~ THEN GOTO 8
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN EXTERN ~BDDORNJ~ 39
END

IF ~~ THEN BEGIN 7 // from:
  SAY #37536 /* ~Ты очень наблюдательный. И хотя я неохотно соглашусь с ней, генерал Стоунхенд права.~ [BD37536] */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 8 // from: 4.0 6.0
  SAY #37537 /* ~Дело в том, что чем-то нужно отвести внимание отсюда. Дошли слухи, что войска Каэлар снабжаются через пещеры под замком Драконье Копье. Мы примерно представляем, где находится вход... за Перевалом Покойника, как местные жители любят называть его.~ [BD37537] */
  IF ~~ THEN EXTERN ~BDNEDERL~ 27
END

IF ~~ THEN BEGIN 9 // from:
  SAY #60881 /* ~Я бы опустился и ниже, если это позволит спасти жизнь хоть одному солдату под моим командованием.~ [BD60881] */
  IF ~~ THEN REPLY #60882 /* ~Благородные слова, которыми ты прикрываешь непростительное преступление.~ */ GOTO 10
  IF ~~ THEN REPLY #60883 /* ~Эти разговоры ещё кому-нибудь доставляют дискомфорт? Ибо у меня уже мурашки бегут по коже.~ */ GOTO 10
  IF ~~ THEN REPLY #60884 /* ~Неискренние извинения никому не нужны. У тебя есть информация об освободителях. Расскажи, в чём она заключается и что я должен делать.~ */ EXTERN ~BDNEDERL~ 28
END

IF ~~ THEN BEGIN 10 // from: 9.0 9.1
  SAY #60885 /* ~Суди меня, если хочешь, <CHARNAME>, но ради Побережья Меча, делай это после того, как мы расправимся с Сияющей Леди.~ */
  IF ~~ THEN REPLY #60886 /* ~...Хорошо. А что я должен сделать?~ */ EXTERN ~BDNEDERL~ 28
  IF ~~ THEN REPLY #60887 /* ~Отлично. Давай сделаем вид, будто мы не отступали от высоких моральных идеалов, и перейдём к делу.~ */ EXTERN ~BDNEDERL~ 28
  IF ~~ THEN REPLY #60888 /* ~А ты мне нравишься, де Ленси. Ты... целеустремлённый. Так вот, Каэлар Аргент. Расскажи, как мы убьём её.~ */ EXTERN ~BDNEDERL~ 28
END

IF ~~ THEN BEGIN 11 // from:
  SAY #60892 /* ~Мы точно знаем, что под замком есть гроты. Мы полагаем, что через эти туннели Каэлар поставляет войскам провизию вместо того, чтобы пытаться прорвать нашу осаду по периметру. Поэтому в замок можно попасть «снизу».~ [BD60892] */
  IF ~~ THEN REPLY #60893 /* ~Ты хочешь, чтобы я отыскал эти гроты и пробрался в Драконье Копьё, чтобы подробнее изучить планы Хефернаана и Каэлар?~ */ GOTO 12
  IF ~~ THEN REPLY #60894 /* ~Хочешь, чтобы я воспользовался гротами под замком Драконьего Копья (оплот нашего врага) и пробрался в замок (опять же, оплот нашего врага), чтобы собрать информацию и Хефернаане?~ */ EXTERN ~BDNEDERL~ 29
  IF ~~ THEN REPLY #60895 /* ~У нашего врага есть слабое место. Я найду эти подземные гроты, проберусь в замок Драконьего Копья и посмотрю, что смогу узнать о Хефернаане и его гнусной госпоже.~ */ EXTERN ~BDNEDERL~ 29
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #60896 /* ~Или просто убей его. Это тоже приемлемый вариант.~ [BD60896] */
  IF ~~ THEN REPLY #60897 /* ~Я не нанимался к тебе в убийцы.~ */ GOTO 13
  IF ~~ THEN REPLY #60898 /* ~Да, без проблем.~ */ EXTERN ~BDNEDERL~ 29
  IF ~~ THEN REPLY #60899 /* ~Если Хефернаан встанет у меня на пути, то это будет последний раз, когда он сможет помешать кому-либо.~ */ EXTERN ~BDNEDERL~ 29
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #60900 /* ~Да. Отыщи их штаб-квартиру и узнай всё, что сможешь.~ [BD60900] */
  IF ~~ THEN EXTERN ~BDNEDERL~ 29
END

IF ~~ THEN BEGIN 14 // from:
  SAY #60906 /* ~Он говорит «да», Генерал Стоунхэнд.~ */
  IF ~~ THEN EXTERN ~BDSTONEH~ 20
END

IF ~~ THEN BEGIN 15 // from:
  SAY #65403 /* ~Говоря начисоту, <CHARNAME>, наши ресурсы ограничены, и мы должны сосредоточиться на сдерживании замка. Если у тебя возникнут проблемы за пределами этого лагеря, ты будешь сам по себе. Нам просто некого послать в спасательную группу, независимо от того, насколько ценным может быть захваченный.~ [BD65403] */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #37566 /* ~Прежде чем ты уйдешь, рядом со входом в лагерь есть шатер, который принадлежит дворфийке Фосси Дагдип. Иди повидайся с ней; она работает над чем-то, что может оказаться полезным для тебя, когда будешь исследовать подземную реку под Драконьем Копьем.~ [BD37566] */
  IF ~~ THEN DO ~SetGlobal("bd_explosives_plot","global",1)
AddJournalEntry(59780,QUEST)
AddJournalEntry(59781,QUEST)
~ EXIT
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN DO ~SetGlobal("bd_explosives_plot","global",1)
AddJournalEntry(59780,QUEST)
AddJournalEntry(59781,QUEST)
~ EXTERN ~BDCORWIJ~ 142
END

IF ~  See("bdphosse")
GlobalGT("bd_explosives_plot","global",0)
GlobalLT("bd_explosives_plot","global",5)
AreaCheck("bd3000")
~ THEN BEGIN 17 // from:
  SAY #60913 /* ~А, <CHARNAME>. Рады видеть тебя. Это Фосси Дагдип.~ [BD60913] */
  IF ~~ THEN DO ~SetGlobal("bd_explosives_plot","global",5)
~ EXTERN ~BDPHOSSE~ 2
END

IF ~~ THEN BEGIN 18 // from:
  SAY #60918 /* ~Того же, что и ты, я полагаю, - победить Сияющую Леди, при этом максимально снизив потери среди наших войск. И теперь, с твоим прибытием и скорым уходом в пещеры под Драконьим Копьём, у нас появились новые возможности. Фосси, расскажи ему о бочке со взрывчаткой.~ [BD60918] */
  IF ~~ THEN EXTERN ~BDPHOSSE~ 3
END

IF ~~ THEN BEGIN 19 // from:
  SAY #60919 /* ~Фосси, расскажи ему о бочке со взрывчаткой.~ [BD60919] */
  IF ~~ THEN EXTERN ~BDPHOSSE~ 3
END

IF ~~ THEN BEGIN 20 // from:
  SAY #52695 /* ~В пещерах используй этот амулет каждый раз, когда находишься на перекрёстке. Он поможет тебе найти лучшее место для бочонка. Теперь, Фосси, не мог бы ты нас оставить?~ [BD52695] */
  IF ~~ THEN DO ~GiveItemCreate("bdeye",LastTalkedToBy,1,0,0)
GiveItemCreate("bdbwoosh",LastTalkedToBy,1,0,0)
EraseJournalEntry(59781)
AddJournalEntry(59784,QUEST)
~ EXTERN ~BDPHOSSE~ 6
END

IF ~  Global("bd_explosives_plot","global",5)
~ THEN BEGIN 21 // from:
  SAY #60924 /* ~Взрывчатка - это только одна из стратегий, которую я разработал, чтобы ослабить врага. У меня есть ещё кое-какие идеи. Эти фляги наполнены снадобьем, которое удалось получить от жрицы Талоны, когда мы захватили и допросили её. Теперь её зло можно обернуть во благо.~ [BD60924] */
  IF ~~ THEN DO ~SetGlobal("bd_explosives_plot","global",6)
~ GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #60925 /* ~Мы знаем, что снабжение в Драконьего Копья поступает через гроты, куда ты вскоре отправишься, если всё пойдёт, как мы задумали. И если ты добавишь пару капель в воду и пищу нашего врага, то у нас будет преимущество перед Сияющей Леди.~ [BD60925] */
  IF ~~ THEN REPLY #60926 /* ~Отравить армию врага? Ты вызываешь у меня отвращение, де Ленси. Неужели это и есть благородство стража Вотердхэвиана?~ */ GOTO 23
  IF ~~ THEN REPLY #60929 /* ~Что? Одно дело взрывчатка, но снадобье - это чересчур. Я больше не хочу об этом слышать.~ */ DO ~SetGlobal("bd_MDD1001_morale","global",1)
~ GOTO 25
  IF ~~ THEN REPLY #60927 /* ~Конечно, это даст значительное преимущество, но и повлечёт за собой серьёзные риски. А это значит, что мне нужна будет щедрая награда.~ */ DO ~SetGlobal("bd_MDD1001_morale","global",-1)
~ GOTO 28
  IF ~~ THEN REPLY #60928 /* ~Я отплачу приспешникам Сияющей Леди тем же милосердием, что и они преподнесли мне. Давай снадобье.~ */ DO ~SetGlobal("bd_MDD1001_morale","global",-1)
~ GOTO 24
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #60930 /* ~Если бы мне пришлось выбирать между победой и благородством, я знаю, что бы я выбрал. Вижу, мои доводы тебя не до конца тебя убедили, что ж, это неудивительно, учитывая твою репутацию. Возможно, ты согласишься на компромисс? Ты изменил бы своё мнение, если бы я сказал тебе, что яд во фляге не смертельный?~ */
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN REPLY #60931 /* ~Краденая победа не стоит и ломаного гроша. Если бы на твоём месте был бы кто-то другой, я бы убил его за такое гнусное предложение.~ */ DO ~SetGlobal("bd_MDD1001_morale","global",1)
~ EXTERN ~BDDORNJ~ 42
  IF ~  !IsValidForPartyDialogue("DORN")
~ THEN REPLY #60931 /* ~Краденая победа не стоит и ломаного гроша. Если бы на твоём месте был бы кто-то другой, я бы убил его за такое гнусное предложение.~ */ DO ~SetGlobal("bd_MDD1001_morale","global",1)
~ GOTO 25
  IF ~  IsValidForPartyDialogue("voghiln")
~ THEN REPLY #60932 /* ~Вывести врага из строя, не убивая его, - идеальный вариант.~ */ EXTERN ~BDVOGHIJ~ 24
  IF ~  !IsValidForPartyDialogue("voghiln")
~ THEN REPLY #60932 /* ~Вывести врага из строя, не убивая его, - идеальный вариант.~ */ GOTO 29
  IF ~  IsValidForPartyDialogue("voghiln")
~ THEN REPLY #60933 /* ~Мне всё равно это не нравится, но в своей жизни я делал столько всего, что было мне не по душе... Так что я смогу это пережить.~ */ DO ~SetGlobal("bd_MDD1001_morale","global",-1)
~ EXTERN ~BDVOGHIJ~ 25
  IF ~  !IsValidForPartyDialogue("voghiln")
~ THEN REPLY #60933 /* ~Мне всё равно это не нравится, но в своей жизни я делал столько всего, что было мне не по душе... Так что я смогу это пережить.~ */ DO ~SetGlobal("bd_MDD1001_morale","global",-1)
~ GOTO 29
  IF ~  Class(Player1,PALADIN_ALL)
!Kit(Player1,Blackguard)
IsValidForPartyDialogue("rasaad")
~ THEN REPLY #60934 /* ~Небольшой грех всё равно грех. Не говори со мной больше об этом.~ */ DO ~SetGlobal("bd_MDD1001_morale","global",1)
~ EXTERN ~BDRASAAJ~ 36
  IF ~  Class(Player1,PALADIN_ALL)
!Kit(Player1,Blackguard)
!IsValidForPartyDialogue("rasaad")
~ THEN REPLY #60934 /* ~Небольшой грех всё равно грех. Не говори со мной больше об этом.~ */ DO ~SetGlobal("bd_MDD1001_morale","global",1)
~ GOTO 25
  IF ~  Class(Player1,CLERIC_ALL)
OR(2)
Alignment(Player1,LAWFUL_GOOD)
Alignment(Player1,LAWFUL_NEUTRAL)
IsValidForPartyDialogue("rasaad")
~ THEN REPLY #60934 /* ~Небольшой грех всё равно грех. Не говори со мной больше об этом.~ */ DO ~SetGlobal("bd_MDD1001_morale","global",1)
~ EXTERN ~BDRASAAJ~ 36
  IF ~  Class(Player1,CLERIC_ALL)
OR(2)
Alignment(Player1,LAWFUL_GOOD)
Alignment(Player1,LAWFUL_NEUTRAL)
!IsValidForPartyDialogue("rasaad")
~ THEN REPLY #60934 /* ~Небольшой грех всё равно грех. Не говори со мной больше об этом.~ */ DO ~SetGlobal("bd_MDD1001_morale","global",1)
~ GOTO 25
END

IF ~~ THEN BEGIN 24 // from: 22.3
  SAY #60935 /* ~Ха! Ты мне нравишься, <CHARNAME>. Очень хорошо. Вот снадобье. Одна капля в бочку воды или три в ящик с картошкой. Этого хватит.~ [BD60935] */
  IF ~~ THEN DO ~GiveItemCreate("bdpotn01",Player1,1,0,0)
AddJournalEntry(63371,QUEST)
~ GOTO 27
END

IF ~~ THEN BEGIN 25 // from: 22.1 23.1 23.7 23.9
  SAY #60936 /* ~Чёрт тебя дери! Из-за твоих нынешних принципов погибнут люди. Добрые мужчины и женщины. Я сделаю всё, что в моих силах, чтобы покончить с Каэлар Аргент. А ты, похоже, нет. Кровь тех, кто падёт от меча освободителей, будет на твоих руках.~ [BD60936] */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #60937 /* ~Убирайся. Один твой вид вызывает во мне отвращение, я больше не желаю тебя видеть.~ [BD60937] */
  IF ~~ THEN DO ~SaveLocation("LOCALS","bd_default_loc",[845.1390])
SetGlobal("bd_retreat","locals",1)
AddJournalEntry(63369,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 27 // from: 24.0 28.0 29.0
  SAY #60938 /* ~Ты оказываешь Побережью Меча огромную услугу, <CHARNAME>. Пусть судьба улыбается тебе, пока ты выполняешь своё задание. Прощай.~ [BD60938] */
  IF ~~ THEN DO ~SaveLocation("LOCALS","bd_default_loc",[845.1390])
SetGlobal("bd_retreat","locals",1)
~ EXIT
END

IF ~~ THEN BEGIN 28 // from: 22.2
  SAY #60940 /* ~Сделай это, и ты получишь более чем щедрую награду, уверяю тебя.~ [BD60940] */
  IF ~~ THEN DO ~GiveItemCreate("bdpotn01",Player1,1,0,0)
AddJournalEntry(63371,QUEST)
~ GOTO 27
END

IF ~~ THEN BEGIN 29 // from: 23.3 23.5
  SAY #37565 /* ~Вот яд. Одну каплю в бочку с водой, три в ящики с картошкой, и все, кто испробует припасы, вскоре пожалеют об этом.~ [BD37565] */
  IF ~~ THEN DO ~GiveItemCreate("bdpotn01",Player1,1,0,0)
AddJournalEntry(63370,QUEST)
~ GOTO 27
END

IF ~  GlobalGT("bd_plot","global",304)
GlobalLT("bd_plot","global",350)
AreaCheck("bd3000")
~ THEN BEGIN 30 // from:
  SAY #43924 /* ~Что ты до сих пор здесь делаешь? Сделай что-нибудь полезное... займись пещерами под Драконьем Копьем.~ [BD43924] */
  IF ~~ THEN REPLY #43925 /* ~В планах. Но прежде чем я это сделаю, я хочу узнать всё возможное о Каэлар.~ */ GOTO 32
  IF ~~ THEN REPLY #43926 /* ~Мне хочется думать, что от меня есть и другая польза. И она не требует углубляться под землю.~ */ GOTO 39
  IF ~~ THEN REPLY #43927 /* ~Я делаю так, как считаю нужным, Торсин. Не перечь мне.~ */ GOTO 39
  IF ~~ THEN REPLY #61084 /* ~Конечно, Торсин де Ленси. Я уйду немедленно.~ */ GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 30.3
  SAY #61085 /* ~Хорошо. А теперь уходите.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 32 // from: 30.0 43.0
  SAY #43928 /* ~Сбор разведданных — постоянное усилие. Мы знаем, что она Аргент, и что о ее семье с уважением отзывались в Ордене Астер. Пришлось немного покопаться, но мы узнали, что Каэлар выросла в одном из комплексов Астер.~ [BD43928] */
  IF ~~ THEN REPLY #43929 /* ~Увлекательно. Спасибо.~ */ GOTO 40
  IF ~  !CheckStatGT(Player1,30,LORE)
~ THEN REPLY #43930 /* ~Орден Астер?~ */ GOTO 33
  IF ~  OR(3)
CheckStatGT(Player1,30,LORE)
Class(Player1,CLERIC_ALL)
Class(Player1,PALADIN_ALL)
~ THEN REPLY #61086 /* ~Я слышал об Ордене Астры. Они святые воины, служащие Латандеру. Вы говорите, Каэлар - одна из них?~ */ GOTO 34
  IF ~~ THEN REPLY #43931 /* ~Аргентов уважали? А теперь нет?~ */ GOTO 34
  IF ~~ THEN REPLY #43932 /* ~Учитывая то, чего она достигла, она, должно быть, хорошо усвоила их уроки.~ */ GOTO 34
END

IF ~~ THEN BEGIN 33 // from: 32.1
  SAY #43933 /* ~Святые воины, чьи жизни поклялись служить Латандеру, Владыке Утра.~ [BD43933] */
  IF ~~ THEN GOTO 34
END

IF ~~ THEN BEGIN 34 // from: 32.2 32.3 32.4 33.0
  SAY #43938 /* ~Она больше не имеет никакого отношения к ордену. Насколько мы можем судить, произошел какой-то инцидент. Каэлар была ещё совсем ребёнком, когда её имя вычеркнули из архивов Ордена и изгнали.~ [BD43938] */
  IF ~~ THEN REPLY #43939 /* ~Нужно будет спросить у неё, что случилось, когда встречусь с ней. Спасибо за информацию.~ */ GOTO 41
  IF ~~ THEN REPLY #43940 /* ~Мы что-нибудь знаем об этом инциденте?~ */ GOTO 36
  IF ~~ THEN REPLY #43941 /* ~Значит она не сотрудничает со своим бывшим орденом. Ты не знаешь, как у неё получилось развить систему убеждений, которую она сейчас исповедует?~ */ GOTO 38
  IF ~~ THEN REPLY #43942 /* ~Нам известно, чем она занималась после изгнания?~ */ GOTO 35
END

IF ~~ THEN BEGIN 35 // from: 34.3
  SAY #43943 /* ~Нет. После того, как она покинула Орден, она словно исчезла. То, чем она занималась в последующие годы — загадка.~ [BD43943] */
  IF ~~ THEN GOTO 38
END

IF ~~ THEN BEGIN 36 // from: 34.1
  SAY #43944 /* ~Немногие, похоже, знают, что произошло, и те, кто знает, разбросаны по всему Фаэруну, вне нашей досягаемости в прямом смысле этих слов. Мы считаем важным, что её дядя, Аун Аргент, исчез из официальных записей примерно в то же время, когда Каэлар изгнали. В отличие от его племянницы, орден высоко чтит Ауна.~ [BD43944] */
  IF ~~ THEN REPLY #43945 /* ~Спасибо. Ты очень помог.~ */ GOTO 41
  IF ~~ THEN REPLY #43946 /* ~Одна тайна скрывает другую. Ты не знаешь, что произошло между её уходом из Ордена Астер и её появлением?~ */ GOTO 38
  IF ~~ THEN REPLY #43947 /* ~Значит она убила своего дядю...~ */ GOTO 37
END

IF ~~ THEN BEGIN 37 // from: 36.2
  SAY #43948 /* ~Не спеши с выводами. Мы не знаем, почему её исключили из Ордена, и мы не знаем, что произошло в промежутке между изгнанием и началом освободительного похода.~ [BD43948] */
  IF ~~ THEN GOTO 38
END

IF ~~ THEN BEGIN 38 // from: 34.2 35.0 36.1 37.0
  SAY #43949 /* ~Я подозреваю, что это касается её советника, так называемого «Почтенного Брата» Хефернаана. Ты в курсе, что мы мало знаем о нём.~ [BD43949] */
  IF ~~ THEN REPLY #43950 /* ~Спасибо. Это было очень содержательно.~ */ GOTO 41
  IF ~~ THEN REPLY #43952 /* ~Ещё раз расскажи мне, что ты знаешь о Каэлар.~ */ GOTO 43
  IF ~~ THEN REPLY #43953 /* ~Я знаю достаточно. Его ждёт та же судьба, что и его госпожу.~ */ GOTO 42
END

IF ~~ THEN BEGIN 39 // from: 30.1 30.2
  SAY #43954 /* ~Прелестно. Полагаю, мне не стоило ждать лучшего от представителя Врат Балдура, города пиратов и остальных криминальных отбросов. Давай, вали отсюда. Выполняй свою проклятую работу!~ [BD43954] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 40 // from: 32.0
  SAY #43955 /* ~Меня ещё меньше интересует прошлое Каэлар, чем её будущее, которое, я надеюсь, будет как можно сильнее сокращенно самым эффективным способом. А теперь, возвращайся к своим делам.~ [BD43955] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 41 // from: 34.0 36.0 38.0
  SAY #43956 /* ~Ну, не стоит благодарности. Ты же не просишь меня осаждать замок или что-то подобное. А теперь ступай. Чем скорее ты уйдёшь из лагеря, тем счастливее я буду.~ [BD43956] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 42 // from: 38.2
  SAY #43957 /* ~Несомненно, но какая будет эта судьба, ещё предстоит выяснить. А теперь ступай и займись пещерой, прежде чем твоё присутствие здесь спровоцирует беспорядки.~ [BD43957] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 43 // from: 38.1
  SAY #43958 /* ~Думаешь мне больше нечем заняться? Проклятые Врата Балдура... Хорошо. В этот раз слушай внимательнее.~ [BD43958] */
  IF ~~ THEN GOTO 32
END

IF ~  Global("bd_plot","global",390)
AreaCheck("bd7300")
~ THEN BEGIN 44 // from:
  SAY #38635 /* ~Если я правильно тебя понял, ты со своими войсками хочешь капитулировать и покинуть Драконье Копье. Всё, что нам нужно, это выдать тебе потомка Баала.~ [BD38635] */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",391)
~ EXTERN ~BDSTONEH~ 33
END

IF ~~ THEN BEGIN 45 // from:
  SAY #38645 /* ~Я всего лишь хотел уточнить предложение, Стоунхэнд. Не нужно меня обвинять. А, <CHARNAME>, вот и ты. Мы как раз начали вести переговоры.~ [BD38645] */
  IF ~~ THEN REPLY #38646 /* ~Есть успехи?~ */ GOTO 46
  IF ~~ THEN REPLY #38647 /* ~В таком случае, продолжайте.~ */ EXTERN ~BDNEDERL~ 41
  IF ~  IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #38648 /* ~Без крови мы не разберемся с этим. Свет Каэлар угаснет навсегда.~ */ EXTERN ~BDVICONJ~ 45
  IF ~  !IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #38648 /* ~Без крови мы не разберемся с этим. Свет Каэлар угаснет навсегда.~ */ EXTERN ~BDNEDERL~ 41
  IF ~  OR(2)
!Class(Player1,PALADIN_ALL)
Kit(Player1,Blackguard)
~ THEN REPLY #70543 /* ~Отлично, тебе удалось выманить Каэлар наружу. Теперь мы с ней разберемся и с Освободительным походом будет покончено.~ */ EXTERN ~BDBENCE~ 54
END

IF ~~ THEN BEGIN 46 // from: 45.0
  SAY #38649 /* ~Думаю, у нас есть несколько многообещающих нюансов, которыми мы могли бы воспользоваться.~ [BD38649] */
  IF ~~ THEN EXTERN ~BDNEDERL~ 41
END

IF ~~ THEN BEGIN 47 // from:
  SAY #38660 /* ~Прошу! Нет нужды в таких подстрекательских речах. Все мы здесь собрались, чтобы найти разумный выход из положения.~ [BD38660] */
  IF ~~ THEN GOTO 49
END

IF ~~ THEN BEGIN 48 // from:
  SAY #65127 /* ~Пусть Тимора благословит нас.~ [BD65127] */
  IF ~~ THEN DO ~AddJournalEntry(59796,QUEST)
SetGlobal("bd_parley_retreat","bd7300",1)
SetGlobal("bd_plot","GLOBAL",392)
StartCutSceneMode()
StartCutSceneEx("bdcut38",FALSE)
~ EXIT
  IF ~  Global("bd_pc_willing_surrender","global",1)
~ THEN DO ~AddJournalEntry(59797,QUEST)
SetGlobal("bd_parley_retreat","bd7300",1)
SetGlobal("bd_plot","GLOBAL",392)
StartCutSceneMode()
StartCutSceneEx("bdcut38",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 49 // from: 47.0
  SAY #38664 /* ~Иногда неприятные компромиссы ведут к всеобщему благу.~ [BD38664] */
  IF ~~ THEN EXTERN ~BDSTONEH~ 34
END

IF ~~ THEN BEGIN 50 // from:
  SAY #38675 /* ~Мне больно признавать это, но Недерлок на сей раз прав. Несмотря на то, что я бы охотно пожертвовал жизнью отпрыска Баала, чтобы покончить с войной, мы не можем точно знать что мы получим, отпустив их с Каэлар.~ [BD38675] */
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN REPLY #38676 /* ~Я всё же считаю, что сдаться — это лучший выход. Я с готовностью отдам свою жизнь, чтобы защитить тех, кто рядом со мной.~ */ DO ~SetGlobal("bd_pc_willing_surrender","global",1)
~ EXTERN ~BDCORWIJ~ 165
  IF ~  !IsValidForPartyDialogue("CORWIN")
~ THEN REPLY #38676 /* ~Я всё же считаю, что сдаться — это лучший выход. Я с готовностью отдам свою жизнь, чтобы защитить тех, кто рядом со мной.~ */ DO ~SetGlobal("bd_pc_willing_surrender","global",1)
~ GOTO 51
  IF ~~ THEN REPLY #38677 /* ~Благодарю тебя за столь трогательное изображение поддержки, де Ленси.~ */ EXTERN ~BDCAELAR~ 40
  IF ~  IsValidForPartyDialogue("minsc")
~ THEN REPLY #65131 /* ~Капитуляция - это инструмент, которым я не буду пользоваться, пока полностью не удостоверюсь в её результате. Я остаюсь с коалицией.~ */ EXTERN ~BDMINSCJ~ 91
  IF ~  !IsValidForPartyDialogue("minsc")
~ THEN REPLY #65131 /* ~Капитуляция - это инструмент, которым я не буду пользоваться, пока полностью не удостоверюсь в её результате. Я остаюсь с коалицией.~ */ EXTERN ~BDCAELAR~ 40
END

IF ~~ THEN BEGIN 51 // from: 50.1
  SAY #70547 /* ~Я не сомневаюсь, что вы этого хотите, но не вам это решаеть. Я не пожертвую одним из наших величайших преимуществ столь легкомысленным способом.~ */
  IF ~~ THEN EXTERN ~BDCAELAR~ 40
END

IF ~  Global("bd_plot","global",392)
AreaCheck("bd7300")
~ THEN BEGIN 52 // from:
  SAY #37873 /* ~Хорошо. Надеюсь, ты стоишь того, во что оцениваешь нас, <CHARNAME>.~ [BD37873] */
  IF ~  False()
~ THEN REPLY #37874 /* ~Что ей от меня было нужно?~ */ DO ~SetGlobal("bd_plot","global",393)
~ EXTERN ~BDNEDERL~ 47
  IF ~  False()
!IsValidForPartyDialogue("GLINT")
~ THEN REPLY #37875 /* ~Я не понимаю. Каэлар пыталась убить меня в Вратах Балдура. Теперь она пытается завлечь меня? Это бессмыслица.~ */ DO ~SetGlobal("bd_plot","global",393)
~ EXTERN ~BDNEDERL~ 47
  IF ~  False()
IsValidForPartyDialogue("GLINT")
~ THEN REPLY #37875 /* ~Я не понимаю. Каэлар пыталась убить меня в Вратах Балдура. Теперь она пытается завлечь меня? Это бессмыслица.~ */ DO ~SetGlobal("bd_plot","global",393)
~ EXTERN ~BDGLINTJ~ 100
  IF ~  False()
~ THEN REPLY #37876 /* ~Я стою больше, чем любая жизнь, к которой ты прикасался своими жирными маленькими ручками, де Ленси.~ */ DO ~SetGlobal("bd_plot","global",393)
~ GOTO 55
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",393)
~ EXTERN ~BDSTONEH~ 37
END

IF ~~ THEN BEGIN 53 // from:
  SAY #37883 /* ~Победа требует жертв.~ [BD37883] */
  IF ~~ THEN REPLY #37884 /* ~Я готов<PRO_HIMHER> на всё, чтобы покончить с Каэлар.~ */ GOTO 57
  IF ~  !IsValidForPartyDialogue("CORWIN")
~ THEN REPLY #37885 /* ~Он прав. Но я постараюсь не стать причиной их возникновения.~ */ GOTO 54
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN REPLY #37885 /* ~Он прав. Но я постараюсь не стать причиной их возникновения.~ */ EXTERN ~BDCORWIJ~ 166
  IF ~~ THEN REPLY #37886 /* ~Забавно, что в этом виноваты солдаты, но не их офицеры.~ */ GOTO 56
END

IF ~~ THEN BEGIN 54 // from: 53.1
  SAY #37887 /* ~В итоге нам всем придется чем-то пожертвовать.~ [BD37887] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutSceneEx("bdcut39",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 55 // from: 52.3
  SAY #37895 /* ~Ты можешь позволить себе думать и действовать как личность, <CHARNAME>. Я должен шире глядеть на последствия моих поступков.~ [BD37895] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutSceneEx("bdcut39",FALSE)
~ EXIT
  IF ~  IsValidForPartyDialogue("EDWIN")
~ THEN REPLY #37875 /* ~Я не понимаю. Каэлар пыталась убить меня в Вратах Балдура. Теперь она пытается завлечь меня? Это бессмыслица.~ */ EXTERN ~BDEDWINJ~ 77
END

IF ~~ THEN BEGIN 56 // from: 53.3
  SAY #37899 /* ~Рад, что это забавляет тебя. Некоторые из нас не видят в этом ничего смешного.~ [BD37899] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutSceneEx("bdcut39",FALSE)
~ EXIT
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN EXTERN ~BDCORWIJ~ 166
END

IF ~~ THEN BEGIN 57 // from: 53.0
  SAY #37900 /* ~Приятно слышать. Я прослежу за твоим обещанием до конца.~ [BD37900] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutSceneEx("bdcut39",FALSE)
~ EXIT
END

IF ~  Global("chapter","global",11)
GlobalLT("bd_plot","global",410)
AreaCheck("bd4000")
~ THEN BEGIN 58 // from:
  SAY #50386 /* ~Держать позицию! Они здесь... стоять!~ [BD50386] */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",410)
ActionOverride("cutspy2",DestroySelf())
~ GOTO 59
END

IF ~~ THEN BEGIN 59 // from: 58.0
  SAY #50387 /* ~Мне приятно видеть, что ты всё ещё с нами, <CHARNAME>. У меня не было возможности спросить раньше: Как всё прошло в пещерах под Драконьем Копьём?~ [BD50387] */
  IF ~~ THEN REPLY #61314 /* ~Боюсь, мне удалось добыть мало информации о нашем враге, прежде чем меня вынудили покинуть замок.~ */ GOTO 60
  IF ~  Global("bd_hephernann_talk_belhifet","global",1)
~ THEN REPLY #61315 /* ~В свете Каэлар таится великая тьма. Освободительный поход не является тем, чем кажется на первый взгляд.~ */ GOTO 60
  IF ~  Global("bd_hephernann_talk_belhifet","global",1)
~ THEN REPLY #61316 /* ~Возможно, Каэлар и придерживается своих слов, но Хефернаан отнюдь не служитель света.~ */ GOTO 60
END

IF ~~ THEN BEGIN 60 // from: 59.0 59.1 59.2
  SAY #61317 /* ~Сейчас уже нет никакой разницы! Что из заданий тебе удалось выполнить?~ [BD61317] */
  IF ~  Global("bd_set_explosives","global",0)
Global("bd_poisoned_water","global",1)
Global("bd_poisoned_food","global",0)
~ THEN REPLY #50390 /* ~Я отравил воду, но не еду. И у меня не было возможности установить взрывчатку.~ */ GOTO 62
  IF ~  Global("bd_set_explosives","global",0)
Global("bd_poisoned_water","global",0)
Global("bd_poisoned_food","global",1)
~ THEN REPLY #50391 /* ~Я отравил еду, но у меня не было возможности добраться до воды. У меня также не было времени на установку взрывчатки.~ */ GOTO 62
  IF ~  Global("bd_set_explosives","global",0)
Global("bd_poisoned_water","global",1)
Global("bd_poisoned_food","global",1)
~ THEN REPLY #56592 /* ~Еда и вода отравлены, но мне не удалось поставить бочонок «ба-бах! от Фосси в нужном месте.~ */ GOTO 62
  IF ~  Global("bd_set_explosives","global",0)
Global("bd_poisoned_water","global",0)
Global("bd_poisoned_food","global",0)
~ THEN REPLY #56593 /* ~Плохо. Ничего не было отравлено, и я не смог разместить взрывчатку.~ */ GOTO 63
  IF ~  Global("bd_set_explosives","global",1)
Global("bd_poisoned_water","global",1)
Global("bd_poisoned_food","global",0)
~ THEN REPLY #50388 /* ~Я отравил воду, но не еду. И я разместил взрывчатку.~ */ GOTO 61
  IF ~  Global("bd_set_explosives","global",1)
Global("bd_poisoned_water","global",0)
Global("bd_poisoned_food","global",1)
~ THEN REPLY #50389 /* ~Мне удалось отравить еду, но не воду. Бочонок «ба-бах!» можно будет привести в действие, когда будешь готов<PRO_HIMHER>.~ */ GOTO 61
  IF ~  Global("bd_set_explosives","global",1)
Global("bd_poisoned_water","global",1)
Global("bd_poisoned_food","global",1)
~ THEN REPLY #56595 /* ~Еда и вода отравлены. Бочонок Фосси Дагдип «ба-бах!» можно взорвать, когда вы будете готовы.~ */ GOTO 61
  IF ~  Global("bd_set_explosives","global",1)
Global("bd_poisoned_water","global",0)
Global("bd_poisoned_food","global",0)
~ THEN REPLY #50392 /* ~Я не смог отравить их припасы, но я использовал Каменную Лозу, чтобы установить взрывчатку.~ */ GOTO 64
  IF ~~ THEN REPLY #50393 /* ~Ничего. Могло быть и лучше, могло быть и хуже.~ */ GOTO 67
  IF ~~ THEN REPLY #50394 /* ~Продолжай говорить со мной таким тоном, де Ленси. Посмотрим, как тебе понравится, что из этого выйдет. Что тут происходит?~ */ GOTO 67
END

IF ~~ THEN BEGIN 61 // from: 60.4 60.5 60.6
  SAY #50395 /* ~Это объясняет, почему противник выглядит таким заторможенным. Хорошая работа со взрывчаткой. Теперь смотри, как стены Драконьего Копья падут перед нами!~ [BD50395] */
  IF ~~ THEN EXTERN ~BDHENSLE~ 1
END

IF ~~ THEN BEGIN 62 // from: 60.0 60.1 60.2
  SAY #50397 /* ~Это объясняет, почему противник выглядит таким заторможенным. Досадно, что ты не смог установить взрывчатку, но придётся довольствоваться тем, что есть.~ [BD50397] */
  IF ~~ THEN GOTO 67
END

IF ~~ THEN BEGIN 63 // from: 60.3
  SAY #56594 /* ~О, боги, дьявол побери... Освободители могут удерживать главные ворота бесконечно долго. Нам нужно найти другой способ.~ [BD56594] */
  IF ~~ THEN EXTERN ~BDSTONEH~ 42
END

IF ~~ THEN BEGIN 64 // from: 60.7
  SAY #38094 /* ~Тогда смотри, как рушатся стены!~ */
  IF ~~ THEN EXTERN ~BDHENSLE~ 1
END

IF ~  Global("bd_plot","global",421)
AreaCheck("bd4000")
~ THEN BEGIN 65 // from:
  SAY #38099 /* ~Хм-м. Должен признать, у меня были сомнения, что это сработает. Хорошая работа, <CHARNAME>.~ */
  IF ~~ THEN EXTERN ~BDSTONEH~ 40
END

IF ~  Global("bd_plot","global",425)
AreaCheck("bd4000")
~ THEN BEGIN 66 // from:
  SAY #38101 /* ~Во внутреннем дворе сейчас творится история, <CHARNAME>. Неужели спасите<PRO_SONDAUGHTER> Врат Балдура не будет ее частью?..~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 67 // from: 60.8 60.9 62.0
  SAY #38114 /* ~Ворота защищены магическим непроницаемым барьером. Люди Каэлар разделяют нас. Мы должны попасть внутрь другим путем.~ [BD38114] */
  IF ~~ THEN REPLY #64954 /* ~Наши маги не могут ничего сделать, чтобы преодолеть барьер?~ */ EXTERN ~BDHENSLE~ 2
  IF ~~ THEN REPLY #64955 /* ~То, что нам нужно и то, что мы можем - совершенно разные вещи.~ */ EXTERN ~BDSTONEH~ 42
  IF ~~ THEN REPLY #64956 /* ~Иди и ищи другой путь, если хочешь. Я пойду напрямую.~ */ GOTO 68
END

IF ~~ THEN BEGIN 68 // from: 67.2
  SAY #64957 /* ~Ты так стремишься зря потратить время, энергию и свою жизнь? Барьер не преодолеть обычными средствами - по мнению наших магов, Красный Волшебник, поддерживающий заклинание - мастер своего дела.~ [BD64957] */
  IF ~~ THEN EXTERN ~BDSTONEH~ 41
  IF ~  IsValidForPartyDialogue("edwin")
~ THEN EXTERN ~BDEDWINJ~ 78
END

IF ~  Global("bd_plot","global",410)
GlobalLT("bd_wall_explosion","bd4000",3)
~ THEN BEGIN 69 // from:
  SAY #38116 /* ~Тебе было сказано идти на восток, <CHARNAME>. Почему ты еще здесь?~ [BD38116] */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_plot","global",410)
Global("bd_wall_explosion","bd4000",3)
~ THEN BEGIN 70 // from:
  SAY #64962 /* ~Я слышал взрыв - Дагдип пробила стену? Нам нужно избавиться от барьера, защищающего ворота. Иди во двор и нанеси как можно больше урона. Если ты будешь действовать, как отвлекающий фактор, ворота могут быть уязвимы для атаки.~ [BD64962] */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd4000")
GlobalLT("bd_plot","global",450)
~ THEN BEGIN 71 // from:
  SAY #44194 /* ~Это было впечатляюще, но не думайте, что все закончилось. Нам всё ещё нужно разобраться с Каэлар.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","global",494)
GlobalLT("bd_plot","global",560)
Global("bd_delancie_talk","bd4300",1)
~ THEN BEGIN 72 // from:
  SAY #38512 /* ~Кто это? Кто там?~ [BD38512] */
  IF ~~ THEN REPLY #38513 /* ~Де Ленси? Что ты здесь делаешь? Это я, <CHARNAME>.~ */ DO ~SetGlobal("bd_delancie_talk","bd4300",2)
~ GOTO 73
  IF ~~ THEN REPLY #38514 /* ~Великолепно. Теперь придется разбираться еще и с тобой.~ */ DO ~SetGlobal("bd_delancie_talk","bd4300",2)
~ GOTO 73
  IF ~  !IsValidForPartyDialogue("RASAAD")
OR(2)
CheckStatGT(Player1,50,LORE)
CheckStatGT(Player1,16,INT)
~ THEN REPLY #38515 /* ~Вельзевул, Эрцгерцог Маладомини, Падший.~ */ DO ~SetGlobal("bd_delancie_talk","bd4300",2)
~ GOTO 73
  IF ~  IsValidForPartyDialogue("RASAAD")
OR(2)
CheckStatGT(Player1,50,LORE)
CheckStatGT(Player1,16,INT)
~ THEN REPLY #38515 /* ~Вельзевул, Эрцгерцог Маладомини, Падший.~ */ DO ~SetGlobal("bd_delancie_talk","bd4300",2)
~ EXTERN ~BDRASAAJ~ 42
  IF ~~ THEN REPLY #38516 /* ~Открой эту проклятую дверь!~ */ DO ~SetGlobal("bd_delancie_talk","bd4300",2)
~ GOTO 74
END

IF ~~ THEN BEGIN 73 // from: 72.0 72.1 72.2 74.0 74.1 74.2
  SAY #38522 /* ~Когда портал открылся, капрал Дункан призвал командиров. Сейчас, мы должны удерживать дверь в подвал закрытой. Дьяволам не составит труда проникнуть в замок. Уверен, ты понимаешь, о чём я.~ [BD38522] */
  IF ~~ THEN REPLY #38523 /* ~Я не покину подвал, пока не увижу, как этот портал закрывается. Прощай, Торсин де Ленси. Мы еще увидимся, будь на то воля богов.~ */ GOTO 75
  IF ~  !IsValidForPartyDialogue("EDWIN")
~ THEN REPLY #38524 /* ~Портал? Он закрыт. Можете выпускать нас.~ */ GOTO 76
  IF ~  IsValidForPartyDialogue("EDWIN")
~ THEN REPLY #38524 /* ~Портал? Он закрыт. Можете выпускать нас.~ */ EXTERN ~BDEDWINJ~ 81
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN REPLY #38525 /* ~Мать вашу, выпустите меня отсюда!~ */ EXTERN ~BDCORWIJ~ 182
  IF ~  !IsValidForPartyDialogue("corwin")
~ THEN REPLY #38525 /* ~Мать вашу, выпустите меня отсюда!~ */ GOTO 76
END

IF ~~ THEN BEGIN 74 // from: 72.4
  SAY #38530 /* ~С кем имею честь беседовать?.. Боюсь, я не узнаю твоего голоса.~ [BD38530] */
  IF ~~ THEN REPLY #38531 /* ~Де Ленси? Что ты там делаешь? Это я, <CHARNAME>.~ */ GOTO 73
  IF ~~ THEN REPLY #38532 /* ~Знаешь, де Ленси, хоть ты и шут, но ты неплохо строишь из себя военного стратега.~ */ GOTO 73
  IF ~~ THEN REPLY #38533 /* ~Сейчас ты вспомнишь мое лицо, засранец! Это будет последним, что ты увидишь перед смертью!~ */ GOTO 73
END

IF ~~ THEN BEGIN 75 // from: 73.0 76.0
  SAY #38538 /* ~Судьба Торила в твоих руках. Пусть боги улыбнутся тебе.~ [BD38538] */
  IF ~~ THEN DO ~AddJournalEntry(59813,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 76 // from: 73.1 73.4
  SAY #38541 /* ~Мои маги сообщили, что портал открыт. И пока он остается открытым, дверь будет заперта. Тебе нужно найти способ запечатать этот разлом между планами.~ [BD38541] */
  IF ~~ THEN GOTO 75
END

IF ~  !GlobalLT("bd_plot","global",585)
GlobalLT("bd_plot","global",590)
~ THEN BEGIN 77 // from:
  SAY #39346 /* ~<CHARNAME>. Э-э... рад видеть тебя. Что случилось?~ [BD39346] */
  IF ~  Dead("bdcaelar")
~ THEN REPLY #39347 /* ~Каэлар мертва. Портал в Авернус закрыт.~ */ DO ~SetGlobal("bd_plot","global",590)
~ GOTO 78
  IF ~~ THEN REPLY #39348 /* ~Портал в Авернус закрыт.~ */ DO ~SetGlobal("bd_plot","global",590)
~ GOTO 80
  IF ~~ THEN REPLY #39349 /* ~Это очень длинная история.~ */ DO ~SetGlobal("bd_plot","global",590)
~ GOTO 82
END

IF ~~ THEN BEGIN 78 // from: 77.0
  SAY #39350 /* ~Полагаю, ты многое можешь рассказать.~ [BD39350] */
  IF ~  IsValidForPartyDialogue("VOGHILN")
~ THEN REPLY #39351 /* ~Очень. Любой бард составит из этого неплохой эпос и целую историю о махинациях Каэлар, Хефернаане и дьяволн Белхифете.~ */ EXTERN ~BDVOGHIJ~ 47
  IF ~  !IsValidForPartyDialogue("VOGHILN")
~ THEN REPLY #39351 /* ~Очень. Любой бард составит из этого неплохой эпос и целую историю о махинациях Каэлар, Хефернаане и дьяволн Белхифете.~ */ GOTO 79
  IF ~~ THEN REPLY #39352 /* ~Пусть это сделают другие. А я... ну, не хочу сейчас заострять внимание на том, что только что остановил<PRO_HIMHER> наступление войск Кругов Ада.~ */ GOTO 79
  IF ~~ THEN REPLY #39353 /* ~Это всё. Как продвигается осада?~ */ GOTO 79
END

IF ~~ THEN BEGIN 79 // from: 78.1 78.2 78.3 80.1 80.2 81.0 82.0
  SAY #39354 /* ~Сейчас наши войска прочесывают замок, обезвреживая ловушки и подавляя очаги сопротивления. Уцелевшие освободители или бежали или сдались. Осада закончилась, как и угроза Девяти Кругов Ада. Я считаю, что настало время праздновать.~ [BD39354] */
  IF ~~ THEN DO ~AddJournalEntry(66908,QUEST)
PlaySound("AMBDAVC")
~ GOTO 83
  IF ~  IsValidForPartyDialogue("VOGHILN")
~ THEN DO ~AddJournalEntry(66908,QUEST)
PlaySound("AMBDAVC")
~ EXTERN ~BDVOGHIJ~ 46
END

IF ~~ THEN BEGIN 80 // from: 77.1
  SAY #39360 /* ~А что насчет нашей Сияющей Леди?~ [BD39360] */
  IF ~  InMyArea("bdaun")
~ THEN REPLY #39361 /* ~Торсин де Ленси из Вотердипа, позволь мне представить тебе Аун Аргент, рыцаря Ордена Астер. Пусть он расскажет тебе, что произошло с Каэлар.~ */ GOTO 81
  IF ~~ THEN REPLY #39362 /* ~Помимо историй, которые несомненно будут рассказывать об ее взлете и падении, мы больше ничего не услышим о Сияющей Леди.~ */ GOTO 79
  IF ~~ THEN REPLY #39363 /* ~Госпожа освободительного похода пала от моей руки, как и любой, кто противостоял мне.~ */ GOTO 79
END

IF ~~ THEN BEGIN 81 // from: 80.0
  SAY #39364 /* ~Это честь познакомиться с тобой, Мастер Аргент. Хотел бы я, чтобы это произошло при иных обстоятельствах. Если я что-то могу сделать для тебя, пожалуйста, не стесняйся, спрашивай.~ [BD39364] */
  IF ~~ THEN GOTO 79
END

IF ~~ THEN BEGIN 82 // from: 77.2
  SAY #39366 /* ~Жду не дождусь, когда услышу её.~ [BD39366] */
  IF ~~ THEN GOTO 79
END

IF ~~ THEN BEGIN 83 // from: 79.0
  SAY #70530 /* ~Ночлег в замке будет предоставлен для тебя и других достойных, что проявили себя в бою. Когда ты закончишь праздновать, поговори с сержантом Даззо - ты найдёшь его на лестнице, ведущей на главный этаж - он позаботится о тебе.~ */
  IF ~~ THEN EXTERN ~BDBENCE~ 64
END

IF ~  AreaCheck("bd4000")
!GlobalLT("bd_plot","global",450)
~ THEN BEGIN 84 // from:
  SAY #65559 /* ~День ещё не окончен, пока Каэлар не в оковах.~ [BD65559] */
  IF ~~ THEN REPLY #65560 /* ~Где Сияющая Леди?~ */ GOTO 85
  IF ~~ THEN REPLY #65561 /* ~Тогда, я боюсь, нам предстоит длинный день. Что ещё нужно сделать?~ */ GOTO 85
  IF ~~ THEN REPLY #65562 /* ~Каэлар не будет в оковах, де Ленси. Она или победит, или умрёт.~ */ GOTO 88
END

IF ~~ THEN BEGIN 85 // from: 84.0 84.1 88.0
  SAY #65563 /* ~Капрал Дункан повёл группу солдат в крепость. Это единственный путь спасения для неё. К счастью, наши маги уже охраняют выход в подземные пещеры, которые ты обнаружил.~ [BD65563] */
  IF ~~ THEN REPLY #65564 /* ~Она не похожа на ту, кто попытается бежать.~ */ GOTO 86
  IF ~~ THEN REPLY #65565 /* ~Ты правда думаешь, что она попытается бежать? Кажется, она скорее «умрёт в последней битве во имя славы», не так ли?~ */ GOTO 86
  IF ~  OR(5)
Class(Player1,MAGE_ALL)
Class(Player1,SORCERER)
Class(Player1,CLERIC_ALL)
Class(Player1,DRUID_ALL)
Class(Player1,BARD)
~ THEN REPLY #65566 /* ~Я должен пойти добавить свою магию к их, если ты действительно веришь, что она попытается бежать через пещеры.~ */ GOTO 94
  IF ~~ THEN REPLY #65567 /* ~Тогда она в ловушке. Отлично. Я бы хотел увидеть конец всему этому.~ */ GOTO 87
END

IF ~~ THEN BEGIN 86 // from: 85.0 85.1
  SAY #65568 /* ~Ничто не превращает человека в труса быстрее, чем поражение.~ [BD65568] */
  IF ~~ THEN GOTO 87
END

IF ~~ THEN BEGIN 87 // from: 85.3 86.0 94.0
  SAY #65569 /* ~Если Каэлар не попытается бежать, тогда мы загнали её в угол. Мои войска охраняют двор, пока Пламенный Кулак движется в замок.~ [BD65569] */
  IF ~~ THEN GOTO 89
END

IF ~~ THEN BEGIN 88 // from: 84.2
  SAY #65570 /* ~У неё нет возможности одержать победу после поражения, которое мы ей нанесли сегодня. Освободительный поход подошёл к концу.~ [BD65570] */
  IF ~~ THEN GOTO 85
END

IF ~~ THEN BEGIN 89 // from: 87.0
  SAY #65571 /* ~Я думаю, капрал Дункан ищет Каэлар сам. Тебе лучше поторопиться, если ты хочешь его застать.~ [BD65571] */
  IF ~~ THEN REPLY #65572 /* ~Как мне попасть в замок?~ */ GOTO 91
  IF ~~ THEN REPLY #65573 /* ~Что ты можешь рассказать мне об обороне замка?~ */ GOTO 93
  IF ~~ THEN REPLY #65574 /* ~А ты пока отсиживаешься, как это делал во время осады. Твоя трусость мне противна.~ */ GOTO 90
END

IF ~~ THEN BEGIN 90 // from: 89.2
  SAY #65575 /* ~То, что ты называешь трусостью, я называю стратегией. Но если ты так стремишься попасть туда, где наши маги боятся наступать, не стесняйся, с моего благословения.~ [BD65575] */
  IF ~~ THEN GOTO 91
END

IF ~~ THEN BEGIN 91 // from: 89.0 90.0
  SAY #65576 /* ~Входная дверь завалена щебнем, но вход есть на крыше. Ты найдёшь там силы Даггерфорда.~ [BD65576] */
  IF ~~ THEN GOTO 92
END

IF ~~ THEN BEGIN 92 // from: 91.0 93.0
  SAY #65577 /* ~Найди Каэлар и сделай то, что должно быть сделано. Я позабочусь о том, чтобы остальная часть замка была защищена, а освободителей окружили. Теперь иди!~ [BD65577] */
  IF ~~ THEN DO ~AddJournalEntry(65580,QUEST)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 93 // from: 89.1
  SAY #65578 /* ~Я знаю, что наружная дверь завалена обломками, но наши силы, кажется, нашли проход внутрь через крышу.~ [BD65578] */
  IF ~~ THEN GOTO 92
END

IF ~~ THEN BEGIN 94 // from: 85.2
  SAY #65579 /* ~Маги смогут удержать вход. Перед тобой стоит более важная задача.~ */
  IF ~~ THEN GOTO 87
END

IF ~  Global("bd_plot","global",590)
Global("bd_delancie_talk","locals",0)
~ THEN BEGIN 95 // from:
  SAY #65679 /* ~Хорошо, что ты всё ещё здесь. Я надеялся поговорить с тобой наедине.~ [BD65679] */
  IF ~~ THEN REPLY #65680 /* ~Что я могу сделать для тебя, Торсин де Ленси?~ */ DO ~SetGlobal("bd_delancie_talk","locals",1)
~ GOTO 96
  IF ~~ THEN REPLY #65681 /* ~Правда? Прости, что говорю это, Торсин де Ленси, но у меня сложилось впечатление, что я тебе не нравлюсь.~ */ DO ~SetGlobal("bd_delancie_talk","locals",1)
~ GOTO 101
  IF ~~ THEN REPLY #65682 /* ~Мне нечего тебе сказать, Вотердхэвиан.~ */ DO ~SetGlobal("bd_delancie_talk","locals",1)
~ GOTO 100
END

IF ~~ THEN BEGIN 96 // from: 95.0
  SAY #65683 /* ~В действительности вопрос больше в том, что я могу сделать для тебя, <CHARNAME>.~ [BD65683] */
  IF ~~ THEN GOTO 97
END

IF ~~ THEN BEGIN 97 // from: 96.0 102.0
  SAY #65684 /* ~Я знаю, что во Вратах Балдура тебя хорошо принимают, но ты когда-нибудь думал о том, чтобы поселиться в другом месте? У владык Вотердипа карманы полны золота. Они могут сделать твою жизнь очень комфортной.~ [BD65684] */
  IF ~~ THEN REPLY #65685 /* ~Я благодарю за это предложение, но, по правде говоря, моё сердце навсегда принадлежит Вратам Балдура.~ */ GOTO 98
  IF ~~ THEN REPLY #65686 /* ~Ты меня заинтриговал. Кажется, нам есть что обсудить.~ */ GOTO 99
  IF ~~ THEN REPLY #65687 /* ~Насколько комфортна эта «очень комфортная жизнь»?~ */ GOTO 103
END

IF ~~ THEN BEGIN 98 // from: 97.0
  SAY #65688 /* ~Не спеши упускать эту возможность. У нас есть как минимум день до того, как Пламенный Кулак начнёт обратный поход во Врата Балдура. Потрать немного времени - подумай над тем, что я сказал.~ [BD65688] */
  IF ~~ THEN GOTO 99
END

IF ~~ THEN BEGIN 99 // from: 97.1 98.0 100.0 103.0
  SAY #65689 /* ~Скоро мы снова поговорим, я уверен. А пока расслабься. Боги знают, что ты заработал отдых.~ [BD65689] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 100 // from: 95.2
  SAY #65690 /* ~Я не буду тратить время на то, чтобы убедить тебя в обратном: мне ещё многое предстоит здесь сделать.~ [BD65690] */
  IF ~~ THEN GOTO 99
END

IF ~~ THEN BEGIN 101 // from: 95.1
  SAY #65691 /* ~Я принимал неоднократно трудные решения здесь, <CHARNAME>. Не думай, что я делал это легко или по личным причинам. Я поклялся защищать Вотердип, и сделаю всё, что должен, чтобы выполнить эту клятву.~ [BD65691] */
  IF ~~ THEN GOTO 102
END

IF ~~ THEN BEGIN 102 // from: 101.0
  SAY #65692 /* ~На самом деле, я хотел бы поговорить с тобой о городе, который я люблю.~ [BD65692] */
  IF ~~ THEN GOTO 97
END

IF ~~ THEN BEGIN 103 // from: 97.2
  SAY #65693 /* ~Честно? Если бы ты прибыл в Вотердип, я бы не видел причин, по которым ты бы захотел куда-то ещё. Весь мир твой, стоит только захотеть.~ [BD65693] */
  IF ~~ THEN GOTO 99
END

IF ~  Global("bd_plot","global",590)
Global("bd_delancie_talk","locals",1)
~ THEN BEGIN 104 // from:
  SAY #65694 /* ~Боюсь, я не могу сейчас говорить, <CHARNAME>. Нет покоя для грешников. К счастью, я родом из города, который никогда не спит. Мы скоро поговорим, ты и я.~ */
  IF ~~ THEN EXIT
END
