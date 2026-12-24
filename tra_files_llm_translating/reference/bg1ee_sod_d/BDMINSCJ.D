// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDMINSCJ.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDMINSCJ~

IF ~~ THEN BEGIN 0 // from:
  SAY #66218 /* ~Ты хочешь выгнать Динахейр? Это дорого тебе обойдётся, мой друг, потому что туда, куда идёт Динахейр, туда следует Минск, а куда идёт Минск, туда идёт могучий Бу.~ */
  IF ~~ THEN EXTERN ~BDDYNAHE~ 7
END

IF ~~ THEN BEGIN 1 // from:
  SAY #56895 /* ~Бу не нравится твой тон, <CHARNAME>. И мне тоже.~ */
  IF ~~ THEN EXTERN ~BDDYNAHE~ 11
END

IF ~~ THEN BEGIN 2 // from:
  SAY #56899 /* ~Бу хочет сказать «пока-пока»? Я передам это ему.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #56900 /* ~<CHARNAME>. Бу сказал «пока-пока.»~ */
  IF ~~ THEN DO ~ActionOverride("dynaheir",SetGlobal("bd_joined","locals",0))
SetGlobal("bd_joined","locals",0)
ChangeAIScript("bdparty",DEFAULT)
JumpToObject("dynaheir")
DestroyAllFragileEquipment(ADAMANTINE)
LeaveParty()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #56901 /* ~Если ведьма уйдёт, то Минск не сможет остаться.~ */
  IF ~~ THEN EXTERN ~BDDYNAHE~ 14
END

IF ~~ THEN BEGIN 5 // from:
  SAY #45932 /* ~Мы надирём задницы - за справедливость! И за Великих Герцогов Врат Балдура. Но в основном за справедливость!~ */
  IF ~~ THEN EXTERN ~BDFF1000~ 15
  IF ~  IsValidForPartyDialogue("KHALID")
~ THEN EXTERN ~BDKHALIJ~ 5
END

IF ~~ THEN BEGIN 6 // from:
  SAY #46148 /* ~Бу говорит, что инфекция должна быть изгнана из тела, прежде чем она распространится. Я не знаю, как это понимать.~ */
  IF ~~ THEN EXTERN ~BDAJANTJ~ 4
END

IF ~~ THEN BEGIN 7 // from:
  SAY #46160 /* ~Есть честь, нет чести. Пустая болтовня.~ */
  IF ~~ THEN EXTERN ~BDDYNAHJ~ 8
END

IF ~~ THEN BEGIN 8 // from:
  SAY #46166 /* ~Это было жестоко, <CHARNAME>. Бу говорит, что ты ты идёшь по тропе тьмы, и он прав. Этому месту не помешало бы несколько факелов. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #52749 /* ~Знаешь ли ты какие-нибудь песни про хомяков? Я прошу для друга.~ [BD52749] */
  IF ~~ THEN EXTERN ~BDGARRIC~ 38
END

IF ~~ THEN BEGIN 10 // from:
  SAY #52758 /* ~Приходить в себя — одно из моих любимых занятий! Однажды после славной битвы я пришёл в себя и обнаружил Бу, который обгладывал мои припасы, с волнением ожидая, когда я проснусь. Это был хороший день.~ [BD52758] */
  IF ~~ THEN DO ~SetGlobal("BD_Garrick_Play","BD0109",4)
ClearActions(LastTalkedToBy("bdgarric"))
StartCutSceneMode()
ActionOverride("bdalyth",MoveToPoint([664.501]))
Wait(3)
ActionOverride("bdalyth",FaceObject(LastTalkedToBy("bdgarric")))
SmallWait(2)
EndCutSceneMode()
ActionOverride("bdalyth",StartDialogNoSet(LastTalkedToBy("bdgarric")))
~ EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #52759 /* ~Эль для меня. И чашу с водой для моего хомяка.~ [BD52759] */
  IF ~~ THEN EXTERN ~BDALYTH~ 4
END

IF ~~ THEN BEGIN 12 // from:
  SAY #52785 /* ~Ты уверен, маленький громкий гном? Она ПОХОЖА на камеру...~ [BD52785] */
  IF ~~ THEN EXTERN ~BDTIAX~ 24
END

IF ~~ THEN BEGIN 13 // from:
  SAY #52825 /* ~Бу говорит, что лучше иметь вторую руку, чем быть вообще без рук. Это мудрость космического хомяка.~ [BD52825] */
  IF ~~ THEN EXTERN ~BDRASAAD~ 63
  IF ~  IsValidForPartyDialogue("Dynaheir")
~ THEN EXTERN ~BDDYNAHJ~ 23
END

IF ~~ THEN BEGIN 14 // from:
  SAY #52831 /* ~Да! И Минск и Бу присоединятся к тебе.~ [BD52831] */
  IF ~~ THEN EXTERN ~BDSCHAEL~ 127
  IF ~  IsValidForPartyDialogue("Dynaheir")
~ THEN EXTERN ~BDDYNAHJ~ 24
END

IF ~~ THEN BEGIN 15 // from:
  SAY #52833 /* ~В моей голове крутятся изображения задниц... Злых задниц и пинков, которые мы им раздадим!~ [BD52833] */
  IF ~~ THEN EXTERN ~BDSCHAEL~ 136
END

IF ~~ THEN BEGIN 16 // from:
  SAY #52845 /* ~Бу недолюбливает негодяев. Я тоже недолюбливаю негодяев.~ [BD52845] */
  IF ~~ THEN EXTERN ~BDCORAN~ 11
END

IF ~~ THEN BEGIN 17 // from:
  SAY #52849 /* ~Бу говорит, чем больше деталей, тем лучше. Мой хомяк жаждет знаний.~ [BD52849] */
  IF ~~ THEN EXTERN ~BDSAFANA~ 28
END

IF ~~ THEN BEGIN 18 // from:
  SAY #52853 /* ~Думаю, она хочет, чтобы мы ушли. У кого-нибудь ещё есть такое чувство?~ [BD52853] */
  IF ~~ THEN EXTERN ~BDSAFANA~ 42
END

IF ~~ THEN BEGIN 19 // from:
  SAY #52855 /* ~У Минска есть огромный опыт уходить прочь. Все, делайте, как я. Замолчите и медленно идите... прочь...~ [BD52855] */
  IF ~~ THEN DO ~AddJournalEntry(59701,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 20 // from:
  SAY #52856 /* ~Иногда этого трудно избежать.~ [BD52856] */
  IF ~~ THEN EXTERN ~BDSAFANA~ 61
  IF ~  Gender(Player1,MALE)
~ THEN EXTERN ~BDSAFANA~ 62
END

IF ~~ THEN BEGIN 21 // from:
  SAY #52857 /* ~Чем больше, тем лучше! ~ [BD52857] */
  IF ~~ THEN EXTERN ~BDSAFANA~ 63
END

IF ~~ THEN BEGIN 22 // from:
  SAY #52858 /* ~Не бойся, <CHARNAME>. Бу говорит, что её сердце на самом деле не разбивается. У неё красивое лицо, но рот полон лжи.~ [BD52858] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 23 // from:
  SAY #52859 /* ~Мы увидим, кто кого накажет за убийство... прямо сейчас!~ [BD52859] */
  IF ~~ THEN DO ~AddJournalEntry(61626,QUEST)
SetGlobal("BD_SPAWN_KORLASZ","BD0116",2)
ActionOverride("bdkorlas",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 24 // from:
  SAY #52863 /* ~Мне бы пришло. Время, проведённое с Бу, сделало меня чутким наблюдателем за моим окружением.~ [BD52863] */
  IF ~~ THEN EXTERN ~BDFIST1A~ 4
END

IF ~~ THEN BEGIN 25 // from:
  SAY #52873 /* ~И что означает это слово «настоящее»?~ [BD52873] */
  IF ~~ THEN EXTERN ~BDFFDOPP~ 52
END

IF ~~ THEN BEGIN 26 // from:
  SAY #52873 /* ~И что означает это слово «настоящее»?~ [BD52873] */
  IF ~~ THEN EXTERN ~BDFFDOPP~ 15
END

IF ~~ THEN BEGIN 27 // from:
  SAY #52878 /* ~Дай Минску с этим разобраться, <CHARNAME>. У меня это хорошо получается. Скажи мне, наёмник: это животное, овощ или минерал?~ [BD52878] */
  IF ~~ THEN EXTERN ~BDFFDOPP~ 25
END

IF ~~ THEN BEGIN 28 // from:
  SAY #52907 /* ~Доппельгад обозвал нас сумасшедшими, Бу. Мы не потерпим такое оскорбление!~ [BD52907] */
  IF ~~ THEN EXTERN ~BDFFDOPP~ 49
END

IF ~~ THEN BEGIN 29 // from:
  SAY #57475 /* ~Мы в гневе! Бу не терпит несправедливости. Я тоже.~ [BD57475] */
  IF ~~ THEN EXTERN ~BDBERAHL~ 8
END

IF ~~ THEN BEGIN 30 // from:
  SAY #52913 /* ~Я не уверен, что это хорошая идея, <CHARNAME>...~ [BD52913] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 31 // from:
  SAY #52917 /* ~Ты понял, доппельгад? Не переходи мне дорогу!~ [BD52917] */
  IF ~~ THEN EXTERN ~BDFFDOPP~ 77
END

IF ~~ THEN BEGIN 32 // from:
  SAY #56300 /* ~У меня однажды были дети. Их родители были не слишком рады этому.~ */
  IF ~~ THEN EXTERN ~BDSCHAEL~ 255
END

IF ~~ THEN BEGIN 33 // from:
  SAY #56303 /* ~Позволь Минску позаботится об этом, малышка. В этом мире много задниц. Некоторые из них хорошие задницы - это те, которые мы оставим без пинка. Другие задницы, однако...~ [BD56303] */
  IF ~~ THEN EXTERN ~BDSCHAEL~ 251
  IF ~  IsValidForPartyDialogue("dynaheir")
~ THEN EXTERN ~BDDYNAHJ~ 35
END

IF ~~ THEN BEGIN 34 // from:
  SAY #56306 /* ~В бой лучше идти с мечом. Бить людей другими людьми - не лучшая стратегия в бою. Они слишком сильно извиваются.~ [BD56306] */
  IF ~~ THEN EXTERN ~BDAUDAM~ 0
END

IF ~~ THEN BEGIN 35 // from:
  SAY #56329 /* ~Не забудь «ксилофон»... подожди. Ты уже это сказал.~ [BD56329] */
  IF ~~ THEN EXTERN ~BDPFAUG~ 8
END

IF ~~ THEN BEGIN 36 // from:
  SAY #42115 /* ~Минск и Бу готовы идти, правда, Бу? Бу?~ [BD42115] */
  IF ~~ THEN GOTO 37
END

IF ~~ THEN BEGIN 37 // from: 36.0
  SAY #42116 /* ~Бу спит. Не важно! Минск готов идти!~ [BD42116] */
  IF ~~ THEN EXTERN ~BDCORWIN~ 10
END

IF ~~ THEN BEGIN 38 // from:
  SAY #42143 /* ~Ты говоришь, как мудрец. Мудрец, чья задница нуждается в пинке!~ [BD42143] */
  IF ~~ THEN EXTERN ~BDEDWIN~ 23
END

IF ~~ THEN BEGIN 39 // from:
  SAY #70481 /* ~Если уходит Динахейр, уходит и Минск. А ты, тэец... держи глаза открытыми. Однажды Бу выцарапает тебе их.~ */
  IF ~~ THEN DO ~SetGlobal("bd_edwin_talk_again","bd1000",1)
ActionOverride("dynaheir",SetGlobal("bd_joined","locals",0))
ActionOverride("dynaheir",SetGlobal("bd_npc_camp","locals",1))
ActionOverride("dynaheir",ChangeAIScript("bdparty",DEFAULT))
ActionOverride("dynaheir",LeaveParty())
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
ChangeAIScript("bdparty",DEFAULT)
LeaveParty()
~ EXIT
END

IF ~~ THEN BEGIN 40 // from:
  SAY #42155 /* ~Ага! Мы достигли моей любимой части! Иди сюда, тэйец. Твоя задница просит пинка, и Минск выполнит просьбу!~ [BD42155] */
  IF ~~ THEN EXTERN ~BDEDWIN~ 23
END

IF ~~ THEN BEGIN 41 // from:
  SAY #42222 /* ~Бу не нравится, как тэец улыбается. И пахнет. И выглядит. Фактически, Бу мало чего нравится в тэйце, кроме того факта, что он однажды умрет.~ [BD42222] */
  IF ~~ THEN EXTERN ~BDEDWIN~ 53
END

IF ~~ THEN BEGIN 42 // from:
  SAY #39916 /* ~Если тебе нужна мудрость, то Бу рядом с тобой. Он — одаренный советник всех смелых и лысых.~ [BD39916] */
  IF ~~ THEN DO ~ActionOverride("rasaad",JoinParty())
RemoveMapNote([2031.1510],34352)
~ EXIT
END

IF ~~ THEN BEGIN 43 // from:
  SAY #40040 /* ~*шмыгает носом*~ [BD40040] */
  IF ~~ THEN DO ~AddJournalEntry(61706,INFO)
~ EXIT
  IF ~  IsValidForPartyDialogue("DYNAHEIR")
~ THEN EXTERN ~BDDYNAHJ~ 52
END

IF ~~ THEN BEGIN 44 // from:
  SAY #40042 /* ~Минску попала грязь в глаз. Я не буду скучать по этому маленькому товарищу.~ [BD40042] */
  IF ~~ THEN GOTO 45
END

IF ~~ THEN BEGIN 45 // from: 44.0
  SAY #40043 /* ~Ни капельки.~ [BD40043] */
  IF ~~ THEN DO ~AddJournalEntry(61706,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 46 // from:
  SAY #60745 /* ~Зло зародилось в Замке Драконьего Копья. И чем скорее мы окажемся там, тем скорее мы вырвем его с корнем!~ [BD60745] */
  IF ~~ THEN EXTERN ~BDFSCOUT~ 2
END

IF ~~ THEN BEGIN 47 // from:
  SAY #35765 /* ~Не нам сомневаться в обязанностях...~ */
  IF ~~ THEN EXTERN ~BDCORWIJ~ 42
END

IF ~~ THEN BEGIN 48 // from:
  SAY #42277 /* ~Зачем ты пригласил<PRO_HIMHER> одного из тэйских шакалов в наш круг? Они кусают, когда повернешься к ним спиной, а после визжат и бегут, чтобы избежать поцелуя моего ботинка!~ [BD42277] */
  IF ~~ THEN EXTERN ~BDDYNAHJ~ 61
  IF ~  Global("chapter","global",8)
~ THEN DO ~AddJournalEntry(59651,INFO)
EraseJournalEntry(59652)
~ EXTERN ~BDDYNAHJ~ 61
END

IF ~  Global("bd_edwin_join","global",1)
IsValidForPartyDialogue("edwin")
~ THEN BEGIN 49 // from:
  SAY #42279 /* ~Тэйцы! Фу-у! Бу говорит, что те кто лежит с собаками, подхватывают блох.~ [BD42279] */
  IF ~~ THEN EXTERN ~BDEDWIN~ 60
  IF ~  InParty("edwin")
~ THEN EXTERN ~BDEDWINJ~ 11
END

IF ~~ THEN BEGIN 50 // from:
  SAY #42281 /* ~Мудрость! И несколько блох.~ [BD42281] */
  IF ~~ THEN EXTERN ~BDEDWIN~ 61
  IF ~  InParty("edwin")
~ THEN EXTERN ~BDEDWINJ~ 12
END

IF ~~ THEN BEGIN 51 // from:
  SAY #42286 /* ~Скорее лягушка доверится скорпиону, чем спасите<PRO_SONDAUGHTER> одному из сыновей Тэя. Но я сделаю, как скажешь, <CHARNAME>. Прощай.~ [BD42286] */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
ChangeAIScript("bdparty",DEFAULT)
DestroyAllFragileEquipment(ADAMANTINE)
LeaveParty()
~ EXIT
  IF ~  Global("chapter","global",8)
~ THEN DO ~EraseJournalEntry(59652)
AddJournalEntry(59651,INFO)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
ChangeAIScript("bdparty",DEFAULT)
DestroyAllFragileEquipment(ADAMANTINE)
LeaveParty()
~ EXIT
END

IF ~~ THEN BEGIN 52 // from:
  SAY #42294 /* ~Я вернусь в лагерь... но скажу (и Бу подтвердит), что ты совершаешь ошибку. Прощай.~ [BD42294] */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
ChangeAIScript("bdparty",DEFAULT)
DestroyAllFragileEquipment(ADAMANTINE)
LeaveParty()
~ EXIT
  IF ~  Global("chapter","global",8)
~ THEN DO ~EraseJournalEntry(59652)
AddJournalEntry(59651,INFO)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
ChangeAIScript("bdparty",DEFAULT)
DestroyAllFragileEquipment(ADAMANTINE)
LeaveParty()
~ EXIT
END

IF ~~ THEN BEGIN 53 // from:
  SAY #42530 /* ~Никто. Минск готов!~ [BD42530] */
  IF ~~ THEN EXTERN ~BDDORN~ 19
END

IF ~~ THEN BEGIN 54 // from:
  SAY #36480 /* ~А семь ног должно быть до того, как ты заберешь одну, или после?~ [BD36480] */
  IF ~~ THEN EXTERN ~BDNEERA~ 73
END

IF ~~ THEN BEGIN 55 // from:
  SAY #36670 /* ~А семь ног у него должно быть до или после того, как ты оторвешь одну?~ [BD36480] */
  IF ~~ THEN EXTERN ~BDNEERAJ~ 24
END

IF ~~ THEN BEGIN 56 // from:
  SAY #36670 /* ~А семь ног у него должно быть до или после того, как ты оторвешь одну?~ [BD36480] */
  IF ~~ THEN EXTERN ~BDNEERAJ~ 42
END

IF ~~ THEN BEGIN 57 // from:
  SAY #46704 /* ~Бояться нечего, кроме самого фэйра! И то, скоро его не будет!~ [BD46704] */
  IF ~~ THEN EXTERN ~BDELANDR~ 18
END

IF ~~ THEN BEGIN 58 // from:
  SAY #46730 /* ~Они не питаются Минском. Страх? Я не знаю значения этого слова. А? Что это такое, Бу?~ [BD46730] */
  IF ~~ THEN GOTO 59
END

IF ~~ THEN BEGIN 59 // from: 58.0
  SAY #46732 /* ~Минск теперь знает значение этого слова. Но ни Фэйры, ни другие не найдут его!~ [BD46732] */
  IF ~~ THEN EXTERN ~BDTHARAN~ 7
END

IF ~~ THEN BEGIN 60 // from:
  SAY #47287 /* ~Боюсь, вы правы, мой друг. Я видел ее расстроенной много раз. Вот как это выглядит.~ [BD47287] */
  IF ~~ THEN EXTERN ~BDDYNAHJ~ 94
END

IF ~~ THEN BEGIN 61 // from:
  SAY #50810 /* ~Что такое, щенок? Кто-то застрял в колодце? Но Бу говорит «нет», так только цыплёнок, и Минску не стоит слушать странных животных. Бу мудрый.~ [BD50810] */
  IF ~~ THEN EXTERN ~BDDOGW01~ 2
END

IF ~~ THEN BEGIN 62 // from:
  SAY #47554 /* ~Бу говорит, что кровь гуще воды. Прислушайтесь к мудрости хомяка!~ [BD47554] */
  IF ~~ THEN EXTERN ~BDCORINT~ 11
END

IF ~~ THEN BEGIN 63 // from:
  SAY #41004 /* ~Минск однажды съел немного испорченных грибов. Это были не лучшие десять дней. Цвета не хотели молчать.~ [BD41004] */
  IF ~~ THEN EXTERN ~BDDYINGM~ 1
END

IF ~~ THEN BEGIN 64 // from:
  SAY #41010 /* ~Знаешь, как говорят: «Не суй нос...»~ [BD41010] */
  IF ~  IsValidForPartyDialogue("DYNAHEIR")
~ THEN EXTERN ~BDDYNAHJ~ 70
  IF ~  !IsValidForPartyDialogue("DYNAHEIR")
~ THEN EXTERN ~BDDYINGM~ 1
END

IF ~~ THEN BEGIN 65 // from:
  SAY #69577 /* ~Знаешь, как говорят... тот, кто почувствовал...~ [BD69577] */
  IF ~  IsValidForPartyDialogue("DYNAHEIR")
~ THEN EXTERN ~BDDYNAHJ~ 70
  IF ~  !IsValidForPartyDialogue("DYNAHEIR")
~ THEN EXTERN ~BDDYINGM~ 1
END

IF ~~ THEN BEGIN 66 // from:
  SAY #41012 /* ~Что? Я услышал это, а не говорил. Не так ли, Бу?~ [BD41012] */
  IF ~~ THEN EXTERN ~BDDYINGM~ 1
END

IF ~~ THEN BEGIN 67 // from:
  SAY #58218 /* ~Я тоже охраняю свою ведьму, как будто она сделана из золота! Хотя золото менее хрупкое. Минск не стал бы так сильно беспокоиться, будь она золотой.~ [BD58218] */
  IF ~~ THEN EXTERN ~BDRIGAH~ 3
  IF ~  IsValidForPartyDialogue("Dynaheir")
~ THEN EXTERN ~BDDYNAHJ~ 73
END

IF ~~ THEN BEGIN 68 // from:
  SAY #52493 /* ~Но я здесь, да! Храбрый Минск и его не-настолько-храбрый, но точно более умный миниатюрный гигантский космический хомяк, Бу!~ [BD52493] */
  IF ~~ THEN GOTO 69
END

IF ~~ THEN BEGIN 69 // from: 68.0
  SAY #52494 /* ~Моя ведьма, Динахейр, она... она не с нами. На данный момент. Но Бу говорит не унывать и ждать её возвращения!~ [BD52494] */
  IF ~~ THEN EXTERN ~BDJULANN~ 11
END

IF ~~ THEN BEGIN 70 // from:
  SAY #52514 /* ~Бу и я очень рады познакомиться с тобой! Скажи рад встречи, Бу. Бу говорит: «Рад встречи, Бу!» Такой шутник, этот хомяк.~ [BD52514] */
  IF ~~ THEN EXTERN ~BDJULANN~ 19
END

IF ~~ THEN BEGIN 71 // from:
  SAY #52551 /* ~Приятно видеть собрата с востока! Минск уже давно в этой чужой стране, где зло кишит и народ крошечный.~ [BD52551] */
  IF ~~ THEN EXTERN ~BDRIGAH~ 11
END

IF ~~ THEN BEGIN 72 // from:
  SAY #52557 /* ~Я тоже знаю, что такое жить в одиночестве в странных, зловонных землях. К счастью, у меня есть Бу и моя ведьма.~ [BD52557] */
  IF ~~ THEN EXTERN ~BDRIGAH~ 13
END

IF ~~ THEN BEGIN 73 // from:
  SAY #52558 /* ~Я тоже знаю, что такое жить в одиночестве в странных, зловонных землях. Но у Минска есть Бу. И его ведьма... возможно, она вернётся однажды. Бу говорит, что такие вещи случаются.~ [BD52558] */
  IF ~~ THEN EXTERN ~BDRIGAH~ 13
END

IF ~~ THEN BEGIN 74 // from:
  SAY #52564 /* ~У Динахейр тоже есть ум, не такой как у других. Её гениальность заставляет чувствовать Минска так, будто у него мозг хомяка! Бу не нравится, когда Минск так говорит, поэтому я не произношу это слишком громко.~ [BD52564] */
  IF ~~ THEN EXTERN ~BDRIGAH~ 15
END

IF ~~ THEN BEGIN 75 // from:
  SAY #52565 /* ~У Динахейр тоже есть ум, не такой как у других. Её гениальность заставляет чувствовать Минска так, будто у него мозг хомяка! Однако, ни как мозг Бу. Минск считал бы себя удачником, если его мозг был таким.~ [BD52565] */
  IF ~~ THEN EXTERN ~BDRIGAH~ 15
END

IF ~~ THEN BEGIN 76 // from:
  SAY #52575 /* ~Минск будет следовать за Динахейр до края Торила, хотя его ноги, возможно, будут очень болеть. Если она поплывёт, он последует за ней! Желательно на лодке, но Минск умеет плавать.~ [BD52575] */
  IF ~~ THEN EXTERN ~BDRIGAH~ 20
END

IF ~~ THEN BEGIN 77 // from:
  SAY #52576 /* ~Минск будет следоватаь за Динахейр до края Торила и дальше. Я бы следовал за ней до смерти, но ей это не понравилось бы. Поэтому Минск ждёт и надеется, что она вернётся.~ [BD52576] */
  IF ~~ THEN EXTERN ~BDRIGAH~ 20
END

IF ~~ THEN BEGIN 78 // from:
  SAY #52623 /* ~Да, мы, рашеми, должны держаться вместе! Однако, не слишком близко к друг другу. У Минска широкий размах.~ [BD52623] */
  IF ~~ THEN EXTERN ~BDJULANN~ 40
END

IF ~~ THEN BEGIN 79 // from:
  SAY #52645 /* ~Я не могу поверить своим ушам! Разумеется, хороший друг Минска не сделает такие ужасные вещи!~ [BD52645] */
  IF ~~ THEN EXTERN ~BDJULANN~ 47
END

IF ~~ THEN BEGIN 80 // from:
  SAY #52653 /* ~Минск знает, какое наказание ОН выдаст, и оно будет больше, чем жёсткий удар под зад!~ [BD52653] */
  IF ~~ THEN EXTERN ~BDRIGAH~ 34
END

IF ~~ THEN BEGIN 81 // from:
  SAY #57984 /* ~Да! Настало время сражаться, а потом праздновать победу - после сражения!~ [BD57984] */
  IF ~~ THEN EXTERN ~BDKHALID~ 56
END

IF ~~ THEN BEGIN 82 // from:
  SAY #37258 /* ~Бу говорит, что это не тот путь по которому следует идти чемпиону.~ [BD37258] */
  IF ~~ THEN EXIT
  IF ~  IsValidForPartyDialogue("JAHEIRA")
~ THEN EXTERN ~BDJAHEIJ~ 31
END

IF ~~ THEN BEGIN 83 // from:
  SAY #44037 /* ~Есть время на то, чтобы наблюдать, и есть время на то, чтобы сражаться. Это как раз тот самый случай.~ [BD44037] */
  IF ~~ THEN EXTERN ~BDCORWIJ~ 153
END

IF ~~ THEN BEGIN 84 // from:
  SAY #40330 /* ~Что это? Сияющие рыцари выглядят зелеными и больными? Мы должны помочь им!~ [BD40330] */
  IF ~~ THEN EXTERN ~BDPCRUS~ 2
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN EXTERN ~BDDORNJ~ 34
END

IF ~  Global("BD_SDD317_WYRMS","BD5100",0)
~ THEN BEGIN 85 // from:
  SAY #41580 /* ~Бу не находит себе места. Что-то тут не так.~ [BD41580] */
  IF ~~ THEN DO ~SetGlobal("BD_SDD317_WYRMS","BD5100",1)
~ EXIT
END

IF ~~ THEN BEGIN 86 // from:
  SAY #51878 /* ~Минск верит на слово, но даже он подумает дважды, прежде чем доверять ограм. Трижды, если для этого будет время.~ [BD51878] */
  IF ~~ THEN EXTERN ~BDSLUG~ 20
END

IF ~~ THEN BEGIN 87 // from:
  SAY #37490 /* ~И Минск тоже рад! Бу, а ты?.. Да, Бу тоже рад, мы все рады, это здорово!~ [BD37490] */
  IF ~~ THEN EXTERN ~BDNEDERL~ 14
END

IF ~~ THEN BEGIN 88 // from:
  SAY #37511 /* ~Всегда лучше делать что-то, чем ничего. Да, Бу?~ [BD37511] */
  IF ~~ THEN EXTERN ~BDDELANC~ 2
  IF ~  IsValidForPartyDialogue("VOGHILN")
~ THEN EXTERN ~BDVOGHIJ~ 23
END

IF ~~ THEN BEGIN 89 // from:
  SAY #37840 /* ~Минск узнает зло, когда видит его... теперь зло увидит Минска, но не узнает, кто сразит его!~ [BD37840] */
  IF ~~ THEN DO ~ActionOverride("bdhepher",Enemy())
ActionOverride("bdesseri",Enemy())
ActionOverride("bdolvena",Enemy())
DisplayStringHead("bdhepher",37841)
AddJournalEntry(59795,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 90 // from:
  SAY #37842 /* ~Мы закончили с разговорами, не так ли? Настало время для пинков под зад?~ [BD37842] */
  IF ~~ THEN EXTERN ~BDVOICE~ 4
  IF ~  IsValidForPartyDialogue("DYNAHEIR")
~ THEN EXTERN ~BDDYNAHJ~ 103
END

IF ~~ THEN BEGIN 91 // from:
  SAY #38684 /* ~Не видать тебе пленников, Ваше Блестящее Злобное Преосвященство!~ [BD38684] */
  IF ~~ THEN EXTERN ~BDCAELAR~ 40
END

IF ~~ THEN BEGIN 92 // from:
  SAY #38072 /* ~Давайте перенесем ее не только к порогу, но и в сам замок!~ [BD38072] */
  IF ~~ THEN EXTERN ~BDNEDERL~ 51
END

IF ~~ THEN BEGIN 93 // from:
  SAY #38409 /* ~Минск пришел сражаться! Куда все подевались?~ */
  IF ~~ THEN EXIT
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN EXTERN ~BDCORWIJ~ 174
END

IF ~~ THEN BEGIN 94 // from:
  SAY #38759 /* ~Ад не место для героев! Вперед, Бу! Мы будем сражаться, пока от этого места не останется лишь пепел!~ [BD38759] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 95 // from:
  SAY #38773 /* ~Ты позволишь этим паршивым дьяволам сделать то, что они задумали? Бу говорит, что это не хорошо. А Минск ОЧЕНЬ хороший!~ [BD38773] */
  IF ~~ THEN EXTERN ~BDILLARU~ 3
END

IF ~~ THEN BEGIN 96 // from:
  SAY #58093 /* ~Да! Минск и Бу продолжат сражаться вместе с тобой!~ [BD58093] */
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

IF ~~ THEN BEGIN 97 // from:
  SAY #41658 /* ~Ты заберешь у Минска ведьму? Иди в пекло, дьявол, или я сам тебя туда отправлю!~ [BD41658] */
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

IF ~~ THEN BEGIN 98 // from:
  SAY #39011 /* ~Скажи, что это не так, <CHARNAME>! Ты ведь не отдашь твою забавную поджигательницу-эльфийку этому дьяволу?!~ [BD39011] */
  IF ~~ THEN EXTERN ~BDNEERAJ~ 63
END

IF ~~ THEN BEGIN 99 // from:
  SAY #41705 /* ~Нет! Минск не успокоится смиренно! За Бу! За СПРАВЕДЛИВОСТЬ!~ [BD41705] */
  IF ~~ THEN DO ~SetGlobal("bd_thrix_won","global",1)
~ EXTERN ~BDTHRIX~ 140
END

IF ~  !Global("bd_thrix_mark_minsc","global",1)
Global("BD_Sacrifice_Minsc","bd4500",1)
GlobalLT("bd_plot","global",550)
~ THEN BEGIN 100 // from:
  SAY #41707 /* ~Минск знал, что ты не пожертвуешь им, <CHARNAME>. Бу... Бу не был так уверен. Нужно дать ему время, чтобы остыть.~ */
  IF ~~ THEN DO ~SetGlobal("BD_Sacrifice_Minsc","bd4500",3)
~ EXIT
END

IF ~  Global("bd_thrix_mark_minsc","global",1)
Global("BD_Sacrifice_Minsc","bd4500",1)
GlobalLT("bd_plot","global",550)
~ THEN BEGIN 101 // from:
  SAY #69999 /* ~Я не понимаю, почему мы сразу не убили это коварное дьявольское отродье. Его душа более грязна и отвратительна, чем подмышки Минска после трёхдневного марша. И всё, что нам остаётся - это ждать. И когда он придёт за мной... ох, его будет ждать пинок под его демонический зад!~ */
  IF ~~ THEN DO ~SetGlobal("BD_Sacrifice_Minsc","bd4500",3)
~ EXIT
END

IF ~~ THEN BEGIN 102 // from:
  SAY #39279 /* ~Бу говорит, что путь, который мы выбираем, приведет нас туда, где нам суждено быть.~ [BD39279] */
  IF ~~ THEN EXTERN ~BDAUN~ 28
END

IF ~~ THEN BEGIN 103 // from:
  SAY #39282 /* ~И ребенок возомнил себя гигантским космическим хомяком.~ [BD39282] */
  IF ~~ THEN EXTERN ~BDAUN~ 24
END

IF ~~ THEN BEGIN 104 // from:
  SAY #39332 /* ~Мы дома, Бу!~ [BD39332] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 105 // from:
  SAY #39403 /* ~Не смотри, Бу! Нам не следует видеть это! Такая кошмарная сцена не для глаз космического хомяка. ~ [BD39403] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 106 // from:
  SAY #39742 /* ~Ликуй, Бу! Наши друзья вернулись к нам!~ [BD39742] */
  IF ~~ THEN GOTO 107
END

IF ~~ THEN BEGIN 107 // from: 106.0
  SAY #39743 /* ~Но кое кто был очень, очень непослушным...~ [BD39743] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 108 // from:
  SAY #39769 /* ~Банда преступников в бегах! Найди Минск богача, чтобы ограбить его и накормить бедных!~ [BD39769] */
  IF ~~ THEN EXTERN ~BDIMOEN~ 126
END

IF ~  GlobalGT("bd_plot","global",599)
GlobalLT("bd_plot","global",685)
~ THEN BEGIN 109 // from:
  SAY #39784 /* ~Ох, такие ночи наталкивают Минска на размышления о минувшем дне. Ну и денек был, да, Бу? Ха!~ [BD39784] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 110 // from:
  SAY #39788 /* ~Подходите к Минску, призраки! И тащите свои призрачные задницы, чтобы я смог их пнуть!~ [BD39788] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 111 // from:
  SAY #39789 /* ~Что такое я чувствую?.. Голова легкая... легче, чем обычно, даже...~ [BD39789] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 112 // from:
  SAY #39790 /* ~Всё становится темным... Беги, Бу... Беги...~ [BD39790] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 113 // from:
  SAY #39794 /* ~Динахейр! Я спасу тебя!~ [BD39794] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 114 // from:
  SAY #40689 /* ~Где земноводные?~ */
  IF ~~ THEN DO ~Kill("bdgfguax")
~ EXIT
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN EXTERN ~BDCORWIJ~ 209
  IF ~  IsValidForPartyDialogue("glint")
~ THEN EXTERN ~BDGLINTJ~ 124
END

IF ~~ THEN BEGIN 115 // from:
  SAY #50196 /* ~Что-то злое. Бу говорит, что здесь многим нужно надрать задниц. С кого начнём?~ [BD50196] */
  IF ~~ THEN EXTERN ~BDDM02~ 0
END

IF ~~ THEN BEGIN 116 // from:
  SAY #50344 /* ~Повезло миру. А вот им не очень повезло!~ [BD50344] */
  IF ~~ THEN EXTERN ~BDHALAT~ 14
END

IF ~~ THEN BEGIN 117 // from:
  SAY #56653 /* ~Загадка! Минск любит загадки! Гора под холмом? Я думаю, так и есть!~ [BD56653] */
  IF ~~ THEN UNSOLVED_JOURNAL #59562 /* ~Зов Дикого Мага

Я должен найти портал в План Фуги.

Я должен найти План Фуги, чтобы дух дикого мага Адоя перестал отвлекать Ниру. Нира чувствует, что «гора» Непенф очень близко, где-то в этих пещерах.~ */ EXIT
  IF ~  IsValidForPartyDialogue("safana")
~ THEN EXTERN ~BDSAFANJ~ 210
END

IF ~~ THEN BEGIN 118 // from:
  SAY #56673 /* ~Ха! Видишь, Бу? Я был прав! Гора была там!~ [BD56673] */
  IF ~~ THEN EXTERN ~BDNEERAJ~ 241
END

IF ~~ THEN BEGIN 119 // from:
  SAY #48207 /* ~Лесные крысы также поступают, когда боль уже невыносима. Посмотри ему в глаза! Минск ничего не смыслит в болезнях, но он видит, что у этого мужчины башка готова взорваться! Берегись!~ [BD48207] */
  IF ~~ THEN DO ~IncrementGlobal("bd_sdd302_patients_talked","bd3000",1)
ActionOverride("bdyestim",Polymorph(FIGHTER_MALE_HUMAN))
ChangeSpecifics("bdyestim",THIEF)
ActionOverride("bdyestim",Enemy())
ActionOverride("bdyestim",Attack([PC]))
~ EXIT
END

IF ~~ THEN BEGIN 120 // from:
  SAY #48276 /* ~Бу поможет перевести речь его крысиных двоюродных братьев!~ [BD48276] */
  IF ~~ THEN EXTERN ~BDDOSIA~ 14
END

IF ~~ THEN BEGIN 121 // from:
  SAY #48346 /* ~Нет, но Бу может! Поговори со своими кузенами, Бу! Расскажим о больных солдатах и спроси, знают ли они, что делать.~ [BD48346] */
  IF ~~ THEN EXTERN ~BDFRAT~ 10
END

IF ~~ THEN BEGIN 122 // from:
  SAY #48350 /* ~Бу говорит мне о дереве в лесу недалеко от лагеря. На его коре растут чёрные шипы, а на упавших стволах растёт мох.~ [BD48350] */
  IF ~~ THEN GOTO 123
END

IF ~~ THEN BEGIN 123 // from: 122.0
  SAY #48351 /* ~Когда лесные крысы болеют, Бу говорит, что они закутываются в этот мох. Мы должны найти дерево и её сырую кору, чтобы исцелить больных!~ [BD48351] */
  IF ~~ THEN DO ~AddJournalEntry(61440,QUEST)
SetGlobal("bd_sdd302_rat_hunt","global",4)
SetGlobal("bd_sdd302_blackthorn","global",1)
~ EXIT
END

IF ~  Global("bd_minsc_reputation_warning","GLOBAL",1)
~ THEN BEGIN 124 // from:
  SAY #60497 /* ~Бу начинает волноваться, <CHARNAME>. То, что делают эти люди... плохо.~ [BD60497] */
  IF ~~ THEN REPLY #60498 /* ~Я понимаю. Пожалуйста, скажи Бу, что в дальнейшем я попытаюсь держать себя в руках себя и не допустить подобного поведения от других.~ */ DO ~SetGlobal("bd_minsc_reputation_warning","GLOBAL",2)
~ GOTO 125
  IF ~~ THEN REPLY #60499 /* ~Иногда нам приходится «вести себя плохо», если мы хотим добиться своих целей.~ */ DO ~SetGlobal("bd_minsc_reputation_warning","GLOBAL",2)
~ GOTO 126
  IF ~~ THEN REPLY #60500 /* ~Да, ты прав. Как говорится, ночь темна перед рассветом.~ */ DO ~SetGlobal("bd_minsc_reputation_warning","GLOBAL",2)
~ GOTO 126
  IF ~~ THEN REPLY #60501 /* ~Это похоже на ультиматум, Минск. Даже очень похоже. ~ */ DO ~SetGlobal("bd_minsc_reputation_warning","GLOBAL",2)
~ GOTO 126
  IF ~~ THEN REPLY #60502 /* ~И что с того? Если для победы нужно совершить злодеяние, я с радостью заплачу такую цену.~ */ DO ~SetGlobal("bd_minsc_reputation_warning","GLOBAL",2)
~ GOTO 127
END

IF ~~ THEN BEGIN 125 // from: 124.0
  SAY #60503 /* ~Большое спасибо. Ты сделал Бу очень счастливым хомяком!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 126 // from: 124.1 124.2 124.3
  SAY #60504 /* ~Есть добро и зло. Бу умеет их различать. Он следит за тобой. Не разочаруй его.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 127 // from: 124.4
  SAY #60505 /* ~Ты расстраиваешь Бу. Бу расстроен - Минск зол.~ */
  IF ~  InParty("Dynaheir")
~ THEN GOTO 128
  IF ~  !InParty("Dynaheir")
~ THEN GOTO 129
END

IF ~~ THEN BEGIN 128 // from: 127.0
  SAY #60506 /* ~Послушай, ведьма, иди с Минском. Я должен увести вас от этой своры собак прежде, чем они начнут кусаться.~ */
  IF ~~ THEN DO ~ChangeAIScript("",DEFAULT)
DestroyAllFragileEquipment(ADAMANTINE)
LeaveParty()
EscapeArea()
~ EXTERN ~BDDYNAHJ~ 137
END

IF ~~ THEN BEGIN 129 // from: 127.1
  SAY #60508 /* ~Пошли, Бу! Этот негодяй - плохая компания для гигантского космического хомяка в миниатюре.~ */
  IF ~~ THEN DO ~ChangeAIScript("",DEFAULT)
DestroyAllFragileEquipment(ADAMANTINE)
LeaveParty()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 130 // from:
  SAY #60529 /* ~Посмотри на Бу. Его миниатюрное гигантское космическое сердце разрывается, но мы больше не можем принимать в этом участие. Прощай, <CHARNAME>.~ */
  IF ~~ THEN DO ~ChangeAIScript("",DEFAULT)
DestroyAllFragileEquipment(ADAMANTINE)
LeaveParty()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 131 // from:
  SAY #60537 /* ~Как ты можешь поступать так, <CHARNAME>? Посмотри на Бу. Его миниатюрное гигантское космическое сердце разрывается, но мы больше не можем принимать в этом участие. Прощай.~ */
  IF ~~ THEN DO ~SetGlobal("bd_npc_camp","locals",1)
SetGlobal("bd_joined","locals",0)
ChangeAIScript("bdparty",DEFAULT)
JumpToObject("dynaheir")
DestroyAllFragileEquipment(ADAMANTINE)
LeaveParty()
~ EXIT
END

IF ~~ THEN BEGIN 132 // from:
  SAY #61004 /* ~А это Бу. Поздоровайся, Бу.~ [BD61004] */
  IF ~~ THEN DO ~PlaySound("GAM_48a")
~ EXTERN ~BDSCHAEL~ 155
END

IF ~~ THEN BEGIN 133 // from:
  SAY #61143 /* ~Кажется, он плачет. Бу говорит, это значит, что с ним не всё в порядке. Нет, нет, нет... Здесь явно что-то не так — в этом я уверен.~ [BD61143] */
  IF ~~ THEN EXTERN ~BDBYZON~ 6
END

IF ~~ THEN BEGIN 134 // from:
  SAY #61149 /* ~Бу говорит, здесь пахнет злом. Мы найдём его и потом, м-м-м... оно получит хороший пинок, обещаю!~ [BD61149] */
  IF ~~ THEN EXTERN ~BDRIGGS~ 13
END

IF ~~ THEN BEGIN 135 // from:
  SAY #39994 /* ~У Бу нет проблем с большинством дроу. Но ЭТОТ дроу совсем другая история... которая по мнению Бу закончится нехорошо!~ [BD39994] */
  IF ~~ THEN EXTERN ~BDBAELOT~ 32
END

IF ~~ THEN BEGIN 136 // from:
  SAY #63647 /* ~Извлеки свой меч, <CHARNAME>! Нос Бу, он дергается - значит зло близко!~ [BD63647] */
  IF ~~ THEN EXTERN ~BDDEEP~ 11
END

IF ~~ THEN BEGIN 137 // from:
  SAY #63825 /* ~Этот злодей раньше был гномом, Бу. Я должен нацелить свой ботинок немного ниже, чем обычно.~ [BD63825] */
  IF ~~ THEN EXTERN ~BDCOLDH~ 12
END

IF ~~ THEN BEGIN 138 // from:
  SAY #65555 /* ~Пока Минск рядом, не бывать сражениям с грызунами, вот что я тебе скажу.~ [BD65555] */
  IF ~~ THEN EXTERN ~BDMKHIIN~ 23
  IF ~  IsValidForPartyDialogue("baeloth")
~ THEN EXTERN ~BDMKHIIN~ 24
END
