// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDHOACH.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDHOACH~

IF ~  Global("BD_SDD215_HOACH_GLINT","GLOBAL",0)
IsValidForPartyDialogue("GLINT")
~ THEN BEGIN 0 // from:
  SAY #49658 /* ~А да. Чем могу тебе помочь?~ [BD49658] */
  IF ~~ THEN DO ~SetGlobal("BD_SDD215_HOACH_GLINT","GLOBAL",1)
~ EXTERN ~BDGLINTJ~ 8
  IF ~  Global("BD_SDD215_HOACH","GLOBAL",0)
~ THEN DO ~SetGlobal("BD_SDD215_HOACH_GLINT","GLOBAL",1)
SetGlobal("BD_SDD215_HOACH","GLOBAL",1)
~ EXTERN ~BDGLINTJ~ 8
END

IF ~~ THEN BEGIN 1 // from:
  SAY #49660 /* ~А, да. Считай, что именно так. Как поживаешь, племянник?~ */
  IF ~  IsValidForPartyDialogue("Rasaad")
~ THEN REPLY #49661 /* ~Это твой дядя, Глинт?~ */ EXTERN ~BDGLINTJ~ 10
  IF ~  !IsValidForPartyDialogue("Rasaad")
~ THEN REPLY #49661 /* ~Это твой дядя, Глинт?~ */ EXTERN ~BDGLINTJ~ 9
  IF ~~ THEN REPLY #49662 /* ~Глинт? Ты не говорил, что у тебя есть родственники в форте.~ */ EXTERN ~BDGLINTJ~ 9
  IF ~~ THEN REPLY #49663 /* ~Сейчас у нет времени на родственников, Глинт. Говори быстро.~ */ EXTERN ~BDGLINTJ~ 13
END

IF ~~ THEN BEGIN 2 // from:
  SAY #49671 /* ~Теперь он. Разве не вещь?~ */
  IF ~~ THEN REPLY #49672 /* ~Рад познакомиться с вами, сэр.~ */ GOTO 3
  IF ~~ THEN REPLY #49673 /* ~Да, хотя я не совсем уверен, что вещь. Приятно познакомиться, Хоач.~ */ GOTO 3
  IF ~~ THEN REPLY #49674 /* ~Хоть что-то. Сколько времени это займёт, Глинт?~ */ EXTERN ~BDGLINTJ~ 15
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.1
  SAY #49675 /* ~Тьфу. Не такая уж крутая вещь, познакомиться с кем-то, наподобие меня. Тем не менее, я рад нашей встрече. А теперь, если позволишь, у меня есть дела.~ */
  IF ~  PartyHasItem("BDBOOT04")
GlobalLT("BD_SDD215_HOACH","GLOBAL",2)
~ THEN REPLY #49676 /* ~Чем именно ты занимаешься, Хоач?~ */ DO ~SetGlobal("BD_SDD215_HOACH","GLOBAL",2)
~ EXTERN ~BDGLINTJ~ 17
  IF ~  !PartyHasItem("BDBOOT04")
GlobalLT("BD_SDD215_HOACH","GLOBAL",2)
~ THEN REPLY #49676 /* ~Чем именно ты занимаешься, Хоач?~ */ DO ~SetGlobal("BD_SDD215_HOACH","GLOBAL",2)
~ EXTERN ~BDGLINTJ~ 12
  IF ~~ THEN REPLY #49677 /* ~Как все мы.~ */ EXTERN ~BDGLINTJ~ 12
  IF ~~ THEN REPLY #49678 /* ~Не будем тогда мешать.~ */ EXTERN ~BDGLINTJ~ 16
END

IF ~~ THEN BEGIN 4 // from:
  SAY #49680 /* ~Ай, твоя мать любит беспокоиться, вот и всё. Я застрял в этом форте, не более, но кому-то досталось хуже, чем мне. Я в порядке. Сообщишь своей матери об этом при первой возможности.~ */
  IF ~~ THEN EXTERN ~BDGLINTJ~ 14
END

IF ~~ THEN BEGIN 5 // from:
  SAY #49685 /* ~О да. Почему бы и нет. Береги себя. Освободители, понимаешь.~ */
  IF ~~ THEN DO ~AddJournalEntry(52030,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #49690 /* ~Как и все остальные - выживаю.~ */
  IF ~~ THEN EXTERN ~BDGLINTJ~ 13
END

IF ~~ THEN BEGIN 7 // from:
  SAY #49691 /* ~Конечно, я смогу что-то с ними сделать. Однако, я думаю, что ты хочешь, чтобы я их улучшил. А это совсем другое дело. Давай-ка взглянем на них.~ */
  IF ~~ THEN DO ~TakePartyItem("BDBOOT04")
~ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #49692 /* ~И так балду гоняю, не так ли? Но я могу сделать с ними что-нибудь. Оставь их мне, приходи через день. Будешь потом бегать в них.~ [BD49692] */
  IF ~  PartyGoldGT(999)
~ THEN REPLY #49693 /* ~Отлично. Как тебе 100 золотых в качестве оплаты?~ */ GOTO 12
  IF ~~ THEN REPLY #49694 /* ~Сколько это будет стоит?~ */ GOTO 9
  IF ~~ THEN REPLY #49695 /* ~Я бы хотел рассмотреть сроки, прежде чем приму решение.~ */ GOTO 10
END

IF ~~ THEN BEGIN 9 // from: 8.1
  SAY #49696 /* ~Другу моего племянника? 140 золотых.~ */
  IF ~~ THEN REPLY #49697 /* ~Боюсь, что у меня нет столько.~ */ GOTO 10
  IF ~  PartyGoldGT(1399)
~ THEN REPLY #49698 /* ~Держи.~ */ DO ~SetGlobal("BD_SDD215_COINS","GLOBAL",140)
TakePartyGold(1400)
~ GOTO 13
  IF ~~ THEN REPLY #49699 /* ~Ты шутишь.~ */ GOTO 11
END

IF ~~ THEN BEGIN 10 // from: 8.2 9.0
  SAY #49700 /* ~Когда будет, я буду здесь. А пока держи свои ботинки обратно. Береги себя.~ */
  IF ~~ THEN DO ~GiveItem("BDBOOT04",LastTalkedToBy)
AddJournalEntry(52030,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 9.2
  SAY #49701 /* ~Я люблю смеяться, как и любой другой, но я не шучу о ботинках. Когда ты будешь готов серьёзно относиться к своим ногам, ты знаешь где меня найти.~ */
  IF ~~ THEN DO ~GiveItem("BDBOOT04",LastTalkedToBy)
AddJournalEntry(52030,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 8.0
  SAY #49702 /* ~Звучит на 50 золотых меньше, чем стоит сама работа. Но ты друг моего племянника, поэтому хватит. Приходи завтра; к тому времени твои ботинки будут готовы.~ */
  IF ~~ THEN DO ~AddJournalEntry(52031,QUEST)
SetGlobal("BD_SDD215","GLOBAL",1)
SetGlobalTimer("BD_SDD215_TIMER","GLOBAL",TWENTY_HOURS)
SetGlobal("BD_SDD215_COINS","GLOBAL",100)
TakePartyGold(1000)
AddJournalEntry(52031,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 9.1
  SAY #49703 /* ~Приходи завтра. К тому времени они будут готовы. А пока береги себя.~ */
  IF ~~ THEN DO ~AddJournalEntry(52031,QUEST)
SetGlobal("BD_SDD215","GLOBAL",1)
SetGlobalTimer("BD_SDD215_TIMER","GLOBAL",TWENTY_HOURS)
~ EXIT
END

IF ~  Global("BD_SDD215_HOACH","GLOBAL",0)
!IsValidForPartyDialogue("GLINT")
~ THEN BEGIN 14 // from:
  SAY #49704 /* ~О да. Чем я могу тебе помочь?~ */
  IF ~~ THEN REPLY #49705 /* ~Для начала, ты можешь назвать своё имя. Я - <CHARNAME>..~ */ DO ~SetGlobal("BD_SDD215_HOACH","GLOBAL",2)
~ GOTO 15
  IF ~~ THEN REPLY #49706 /* ~Трудно сказать. Как ты помогаешь всем остальным?~ */ DO ~SetGlobal("BD_SDD215_HOACH","GLOBAL",2)
~ GOTO 20
  IF ~~ THEN REPLY #49707 /* ~Мне ничего не нужно.~ */ DO ~SetGlobal("BD_SDD215_HOACH","GLOBAL",1)
~ GOTO 17
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #49708 /* ~О да. Считай, что запомнил. Меня зовут Хоач Рендимонк. Сапожник по профессии, но торговля в последнее время немного страдает.~ */
  IF ~  PartyHasItem("BDBOOT04")
~ THEN REPLY #49709 /* ~Сапожник, говоришь? Ты мог бы что-нибудь сделать с этими ботинками?~ */ GOTO 21
  IF ~~ THEN REPLY #49710 /* ~Осада, как правильно, негативно влияет на бизнес.~ */ GOTO 16
  IF ~~ THEN REPLY #49711 /* ~Что тебе нужно? Ты тратишь моё время.~ */ GOTO 17
END

IF ~~ THEN BEGIN 16 // from: 15.1
  SAY #49712 /* ~Думаю, что влияет. Могу я чем-то помочь тебе?~ */
  IF ~  PartyHasItem("BDBOOT04")
~ THEN REPLY #49713 /* ~Возможно. Ты можешь что-нибудь сделать с этими ботинками?~ */ GOTO 21
  IF ~~ THEN REPLY #49714 /* ~Ничего не приходит в голову. Не буду отвлекать тебя от работы.~ */ GOTO 18
  IF ~~ THEN REPLY #49715 /* ~Я очень сомневаюсь. Мне пора идти сейчас.~ */ GOTO 18
END

IF ~~ THEN BEGIN 17 // from: 14.2 15.2 20.2
  SAY #49716 /* ~Возможно, ты прав насчёт этого. Не буду тогда тебе мешать. Береги себя.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 18 // from: 16.1 16.2 38.7
  SAY #49717 /* ~Если у тебя ничего для меня нет, я думаю, что это к лучшему. Береги себя.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 19 // from: 20.0
  SAY #49718 /* ~Звучит как план. Не совсем план, но не совсем план все же лучше, чем никакого плана вообще. Береги себя.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 20 // from: 14.1 38.2
  SAY #49719 /* ~Немного этого, немного того. Сделай значительное количество ботинок, и отремонтируй ещё больше, что имеет смысл, так как я сапожник и всё такое.~ */
  IF ~~ THEN REPLY #49720 /* ~Очень интересно. Если я найду обувь, которая нуждается в ремонте, я дам знать.~ */ GOTO 19
  IF ~  PartyHasItem("BDBOOT04")
~ THEN REPLY #49721 /* ~Сапожник, говоришь? Ты можешь что-нибудь сделать с ботинками, которые я нашёл?~ */ GOTO 21
  IF ~~ THEN REPLY #49722 /* ~Это пустая трата времени.~ */ GOTO 17
END

IF ~~ THEN BEGIN 21 // from: 15.0 16.0 20.1 38.3
  SAY #49723 /* ~Конечно, я смогу что-то с ними сделать. Однако, я думаю, что ты хочешь, чтобы я их улучшил. А это совсем другое дело. Давай-ка взгляним на них.~ [BD49723] */
  IF ~~ THEN DO ~TakePartyItem("BDBOOT04")
~ GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #49724 /* ~И так балду гоняю, не так ли? Но я могу сделать с ними что-нибудь. Оставь их мне, приходи через день. Будешь потом бегать в них.~ */
  IF ~  PartyGoldGT(999)
CheckStatGT(Player1,12,CHR)
~ THEN REPLY #49725 /* ~Отлично. Как тебе 100 золотых в качестве оплаты?~ */ GOTO 26
  IF ~  PartyGoldGT(999)
CheckStatLT(Player1,13,CHR)
~ THEN REPLY #49725 /* ~Отлично. Как тебе 100 золотых в качестве оплаты?~ */ GOTO 27
  IF ~~ THEN REPLY #49726 /* ~Сколько это будет стоить?~ */ GOTO 23
  IF ~~ THEN REPLY #49727 /* ~Я бы хотел рассмотреть эти сроки, прежде чем принять решение.~ */ GOTO 24
END

IF ~~ THEN BEGIN 23 // from: 22.2
  SAY #49728 /* ~Для тебя? Как и для всех остальных. 1500 золотых.~ */
  IF ~~ THEN REPLY #49729 /* ~Боюсь, что у меня нет столько.~ */ GOTO 24
  IF ~  PartyGoldGT(1499)
~ THEN REPLY #49730 /* ~Держи.~ */ DO ~SetGlobal("BD_SDD215_COINS","GLOBAL",150)
TakePartyGold(1500)
~ GOTO 28
  IF ~~ THEN REPLY #49731 /* ~Ты шутишь.~ */ GOTO 25
END

IF ~~ THEN BEGIN 24 // from: 22.3 23.0 27.0
  SAY #49732 /* ~Когда будет, я буду здесь. А пока держи свои ботинки обратно. Береги себя.~ */
  IF ~~ THEN DO ~GiveItem("BDBOOT04",LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 25 // from: 23.2 27.2
  SAY #49733 /* ~Я люблю смеяться, как и любой другой, но я не шучу о ботинках. Когда ты будешь готов серьёзно относиться к своим ногам, ты знаешь где меня найти.~ */
  IF ~~ THEN DO ~GiveItem("BDBOOT04",LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 26 // from: 22.0
  SAY #49734 /* ~Звучит на 50 золотых меньше, чем стоит сама работа. Но ты мне вполне нравишься, поэтому этого хватит. Приходи завтра, к тому времени твои ботинки будут готовы.~ */
  IF ~~ THEN DO ~AddJournalEntry(52031,QUEST)
SetGlobal("BD_SDD215","GLOBAL",1)
SetGlobalTimer("BD_SDD215_TIMER","GLOBAL",TWENTY_HOURS)
SetGlobal("BD_SDD215_COINS","GLOBAL",100)
TakePartyGold(1000)
~ EXIT
END

IF ~~ THEN BEGIN 27 // from: 22.1
  SAY #49735 /* ~2000 золотых будет более убедительно.~ */
  IF ~~ THEN REPLY #49736 /* ~У меня столько нет.~ */ GOTO 24
  IF ~  PartyGoldGT(1999)
~ THEN REPLY #49737 /* ~2000 тогда..~ */ DO ~SetGlobal("BD_SDD215_COINS","GLOBAL",200)
TakePartyGold(2000)
~ GOTO 28
  IF ~~ THEN REPLY #49738 /* ~Ты, должно быть, шутишь.~ */ GOTO 25
END

IF ~~ THEN BEGIN 28 // from: 23.1 27.1
  SAY #49739 /* ~Приходи завтра. К тому времени они будут готовы. А пока береги себя.~ */
  IF ~~ THEN DO ~AddJournalEntry(52031,QUEST)
SetGlobal("BD_SDD215","GLOBAL",1)
SetGlobalTimer("BD_SDD215_TIMER","GLOBAL",TWENTY_HOURS)
~ EXIT
END

IF ~  Global("BD_SDD215","GLOBAL",5)
~ THEN BEGIN 29 // from:
  SAY #49769 /* ~Как там твои ботинки? Хорошо служат? Удобные?~ [BD49769] */
  IF ~  Global("BD_SDD215_TYPE","GLOBAL",1)
IsValidForPartyDialogue("Rasaad")
!Global("BD_RANDYMONK_NAME","GLOBAL",1)
~ THEN REPLY #49770 /* ~Очень. Отличная работа, мастер Рендимонк.~ */ EXTERN ~BDRASAAJ~ 29
  IF ~  Global("BD_SDD215_TYPE","GLOBAL",1)
OR(2)
!IsValidForPartyDialogue("Rasaad")
Global("BD_RANDYMONK_NAME","GLOBAL",1)
~ THEN REPLY #49770 /* ~Очень. Отличная работа, мастер Рендимонк.~ */ GOTO 31
  IF ~  Global("BD_SDD215_TYPE","GLOBAL",3)
~ THEN REPLY #49771 /* ~Они выглядели достаточно удобными, вплоть до того, как я надел их и чуть не погиб из-за них.~ */ GOTO 32
  IF ~  Global("BD_SDD215_TYPE","GLOBAL",3)
IsValidForPartyDialogue("Glint")
~ THEN REPLY #49772 /* ~Удобные? Эти проклятые ботинки могли бы убить кого-то, маленький маньяк!~ */ EXTERN ~BDGLINTJ~ 21
  IF ~  Global("BD_SDD215_TYPE","GLOBAL",3)
!IsValidForPartyDialogue("Glint")
~ THEN REPLY #49772 /* ~Удобные? Эти проклятые ботинки могли бы убить кого-то, маленький маньяк!~ */ GOTO 32
  IF ~  !Global("BD_SDD215_TYPE","GLOBAL",3)
~ THEN REPLY #49773 /* ~Я ещё не пробовал их одевать. Уверен, что всё будет в порядке.~ */ GOTO 30
  IF ~  GlobalLT("bd_plot","global",250)
~ THEN REPLY #56367 /* ~Не думай сейчас о ботинках. Расскажи мне, что ты знаешь об Освободительном походе и о женщине, которая его ведёт.~ */ GOTO 46
  IF ~  Global("BD_SDD215_TYPE","GLOBAL",1)
~ THEN REPLY #49774 /* ~Они удовлетворительные.~ */ GOTO 31
END

IF ~~ THEN BEGIN 30 // from: 29.5
  SAY #49776 /* ~О да. Они буду служить хорошо. Всё-таки... может, попробуешь их, просто, чтобы удостовериться. Береги себя.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 31 // from: 29.1 29.7
  SAY #49777 /* ~Рад, что они подошли тебе. Ладно, а мне пора возвращаться за станок. Береги себя.~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD215","GLOBAL",10)
~ EXIT
END

IF ~~ THEN BEGIN 32 // from: 29.2 29.4
  SAY #49778 /* ~Чуть не погиб - это лучше, чем на самом деле погиб. Могло быть и хуже.~ */
  IF ~  IsValidForPartyDialogue("Safana")
~ THEN REPLY #49779 /* ~Так и есть. Смешной способ умереть, хотя и окружённый врагами, но убитый собственной обувью.~ */ EXTERN ~BDSAFANJ~ 65
  IF ~  !IsValidForPartyDialogue("Safana")
~ THEN REPLY #49779 /* ~Так и есть. Смешной способ умереть, хотя и окружённый врагами, но убитый собственной обувью.~ */ GOTO 37
  IF ~  IsValidForPartyDialogue("Glint")
~ THEN REPLY #49780 /* ~Я хочу свои деньги обратно, дырявый мешок с ослиным навозом!~ */ EXTERN ~BDGLINTJ~ 21
  IF ~  !IsValidForPartyDialogue("Glint")
~ THEN REPLY #49780 /* ~Я хочу свои деньги обратно, дырявый мешок с ослиным навозом!~ */ GOTO 33
  IF ~  IsValidForPartyDialogue("Glint")
~ THEN REPLY #49781 /* ~Я дам тебе один шанс и только один шанс. Верни мои деньги, ненормальный.~ */ EXTERN ~BDGLINTJ~ 21
  IF ~  !IsValidForPartyDialogue("Glint")
CheckStatGT(Player1,12,STR)
~ THEN REPLY #49781 /* ~Я дам тебе один шанс и только один шанс. Верни мои деньги, ненормальный.~ */ GOTO 35
  IF ~  !IsValidForPartyDialogue("Glint")
CheckStatLT(Player1,13,STR)
~ THEN REPLY #49781 /* ~Я дам тебе один шанс и только один шанс. Верни мои деньги, ненормальный.~ */ GOTO 36
END

IF ~~ THEN BEGIN 33 // from: 32.3
  SAY #49782 /* ~Я хочу иметь рыбий хвост и заманивать моряков их к верной гибели с помощью своей зачарованной песни. Не всегда получается то, что я хочу. Береги себя.~ [BD49782] */
  IF ~~ THEN DO ~EraseJournalEntry(52034)
SetGlobal("BD_SDD215","GLOBAL",10)
~ EXIT
END

IF ~~ THEN BEGIN 34 // from:
  SAY #49784 /* ~Нууу... Раз уж ты друг моего племянника, я думаю, компенсация не полностью исключена. Вот, держи. Береги себя.~ */
  IF ~~ THEN DO ~EraseJournalEntry(52034)
AddJournalEntry(52036,INFO)
SetGlobal("BD_SDD215","GLOBAL",10)
GivePartyGoldGlobal("BD_SDD215_COINS","GLOBAL")
~ EXIT
END

IF ~~ THEN BEGIN 35 // from: 32.5
  SAY #49785 /* ~Я думаю, компенсация не полностью исключена. Вот, держи свои деньги. Береги себя. А теперь уходи прочь.~ */
  IF ~~ THEN DO ~EraseJournalEntry(52034)
AddJournalEntry(52035,INFO)
SetGlobal("BD_SDD215","GLOBAL",10)
GivePartyGoldGlobal("BD_SDD215_COINS","GLOBAL")
~ EXIT
END

IF ~~ THEN BEGIN 36 // from: 32.6
  SAY #49786 /* ~Это теперь мои деньги. Изыди. Твоё лицо меня раздражает.~ */
  IF ~~ THEN DO ~EraseJournalEntry(52034)
SetGlobal("BD_SDD215","GLOBAL",10)
~ EXIT
END

IF ~~ THEN BEGIN 37 // from: 32.1
  SAY #49788 /* ~Как говорят, «иногда ты пинаешь, а иногда тебя». Извини, что с ботинками так вышло. Береги себя... береги, как можешь.~ */
  IF ~~ THEN DO ~EraseJournalEntry(52034)
SetGlobal("BD_SDD215","GLOBAL",10)
~ EXIT
  IF ~  IsValidForPartyDialogue("Glint")
~ THEN EXTERN ~BDGLINTJ~ 22
END

IF ~  True()
~ THEN BEGIN 38 // from:
  SAY #49740 /* ~О да? Чем могу быть полезен?~ */
  IF ~  Global("BD_SDD215","GLOBAL",1)
GlobalTimerExpired("BD_SDD215_TIMER","GLOBAL")
~ THEN REPLY #49741 /* ~Хотел бы увидеть, как обстоят дела с моими ботинками.~ */ GOTO 39
  IF ~  Global("BD_SDD215","GLOBAL",1)
!GlobalTimerExpired("BD_SDD215_TIMER","GLOBAL")
~ THEN REPLY #49741 /* ~Хотел бы увидеть, как обстоят дела с моими ботинками.~ */ GOTO 40
  IF ~  Global("BD_SDD215_HOACH","GLOBAL",1)
~ THEN REPLY #49706 /* ~Трудно сказать. Как ты помогаешь всем остальным?~ */ DO ~SetGlobal("BD_SDD215_HOACH","GLOBAL",2)
~ GOTO 20
  IF ~  Global("BD_SDD215_HOACH","GLOBAL",2)
Global("BD_SDD215","GLOBAL",0)
PartyHasItem("BDBOOT04")
~ THEN REPLY #49713 /* ~Возможно. Ты можешь что-нибудь сделать с этими ботинками?~ */ GOTO 21
  IF ~  Global("BD_SDD215_HOACH_GLINT","GLOBAL",1)
IsValidForPartyDialogue("Glint")
Global("fggg12db","LOCALS",0)
~ THEN REPLY #49742 /* ~Я думаю, что Глинт, возможно, хочет тебе что-то сказать.~ */ DO ~SetGlobal("fggg12db","LOCALS",1)
~ GOTO 44
  IF ~~ THEN REPLY #49743 /* ~Как вы поживаете, сэр?~ */ GOTO 48
  IF ~  GlobalLT("bd_plot","global",250)
~ THEN REPLY #49744 /* ~Мне интересно, что ты знаешь об Освободительном походе и о женщине, которая возглавляет его.~ */ GOTO 46
  IF ~~ THEN REPLY #49745 /* ~Ничем. Ты ничем не можешь мне помочь, во всяком случае, ничем, о чём я мог бы желать.~ */ GOTO 18
END

IF ~~ THEN BEGIN 39 // from: 38.0
  SAY #49746 /* ~Сказал, что это займёт день. День прошёл. Вот, твои ботинки.~ */
  IF ~  RandomNum(2,1)
~ THEN DO ~EraseJournalEntry(52031)
AddJournalEntry(52033,INFO)
SetGlobal("BD_SDD215","GLOBAL",5)
SetGlobal("BD_SDD215_TYPE","GLOBAL",1)
TransformItem("BDBOOT04","BOOT01")
Wait(1)
GiveItem("BOOT01",LastTalkedToBy)
~ EXIT
  IF ~  RandomNum(2,2)
~ THEN DO ~EraseJournalEntry(52031)
AddJournalEntry(52033,INFO)
SetGlobal("BD_SDD215","GLOBAL",5)
SetGlobal("BD_SDD215_TYPE","GLOBAL",2)
TransformItem("BDBOOT04","BDBOOT05")
Wait(1)
GiveItem("BDBOOT05",LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 40 // from: 38.1
  SAY #49747 /* ~Сказал, что займёт день. День уже прошёл?~ */
  IF ~~ THEN REPLY #49748 /* ~Ещё нет. Я подумал навестить тебя вне зависимости от этого, вдруг ты опережаешь график.~ */ GOTO 41
  IF ~~ THEN REPLY #49749 /* ~Да. По крайне мере, день уже прошёл.~ */ GOTO 42
  IF ~~ THEN REPLY #49750 /* ~Я хочу свои ботинки, чёрт возьми.~ */ GOTO 43
END

IF ~~ THEN BEGIN 41 // from: 40.0
  SAY #49751 /* ~Нуууу... нет, не опережаю. Приходи тогда, когда я сказал приходить.~ */
  IF ~~ THEN EXIT
  IF ~  IsValidForPartyDialogue("Glint")
~ THEN EXTERN ~BDGLINTJ~ 18
END

IF ~~ THEN BEGIN 42 // from: 40.1
  SAY #49752 /* ~Ты не можешь одурачить дурака. День ещё не прошёл. Если было бы так, ботинки были бы готовы. Ботинки не готовы - значит, день не прошёл. Приходи, когда пройдёт день, и твои ботинки будут готовы.~ */
  IF ~~ THEN GOTO 47
END

IF ~~ THEN BEGIN 43 // from: 40.2
  SAY #49753 /* ~О да? А мне хочется, чтобы у меня выросли крылья и улететь к Селуне. И мне кажется, что ты получишь ботинки быстрее. Но ты не получишь их раньше, чем я обещал. Приходи, когда пройдёт день и я их подготовлю для тебя.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 44 // from: 38.4
  SAY #49754 /* ~Ты хотел что-то сказать мне, сон?~ */
  IF ~~ THEN EXTERN ~BDGLINTJ~ 18
END

IF ~~ THEN BEGIN 45 // from:
  SAY #49756 /* ~Думаю, что смогу это сделать. Предполагая, что мы выберемся из этого места живыми, что, если честно, не то, что я склонен предположить на данный момент.~ */
  IF ~~ THEN REPLY #49757 /* ~Ты переживёшь это, Хоач Рендимонк. Клянусь.~ */ GOTO 50
  IF ~~ THEN REPLY #49758 /* ~Учитывая обстоятельства, выглядит мудрым не принимать это предположение.~ */ GOTO 48
  IF ~~ THEN REPLY #49759 /* ~Не предполагай ничего. Единственный путь к успеху - определить желаемый результат и действовать, чтобы достичь его без колебаний или сожалений.~ */ GOTO 49
END

IF ~~ THEN BEGIN 46 // from: 29.6 38.6
  SAY #49760 /* ~Каэлар? Никогда не встречал её лично. Говорят, что она умеет убеждать народ. А что касается Освободительного похода, ну, он за пределами этих стен, а я внутри. Учитывая обстоятельства, это очень даже неплохо. Мало что о них знаю, по правде говоря.~ */
  IF ~~ THEN GOTO 47
END

IF ~~ THEN BEGIN 47 // from: 42.0 46.0 48.0 50.0
  SAY #49761 /* ~А теперь, прошу прощения, у меня есть дела. Береги себя.~ */
  IF ~~ THEN EXIT
  IF ~  Global("fggg12dd","LOCALS",0)
~ THEN DO ~SetGlobal("fggg12dd","LOCALS",1)
~ EXTERN ~BDGLINTJ~ 19
END

IF ~~ THEN BEGIN 48 // from: 38.5 45.1
  SAY #49762 /* ~Я бы сказал, что где-то в районе так себе. Не сомневаюсь, что есть и другие, у кого и хуже.~ */
  IF ~~ THEN GOTO 47
END

IF ~~ THEN BEGIN 49 // from: 45.2
  SAY #49763 /* ~В твоих словах что-то есть. Никогда не пытался достичь определённых результатов. Может быть, когда-нибудь попробую это. А теперь, прошу извинить меня, у меня есть дела. Береги себя.~ */
  IF ~~ THEN EXIT
  IF ~  Global("fggg12df","LOCALS",0)
~ THEN DO ~SetGlobal("fggg12df","LOCALS",1)
~ EXTERN ~BDGLINTJ~ 19
END

IF ~~ THEN BEGIN 50 // from: 45.0
  SAY #49764 /* ~Ловлю тебя на слове, герой.~ */
  IF ~~ THEN GOTO 47
END

IF ~~ THEN BEGIN 51 // from:
  SAY #49766 /* ~О, да. Я на своем веку, видел, как она убивала многих посланников. Я сделаю всё, что в моих силах, чтобы ты не оказался среди них.~ */
  IF ~~ THEN EXTERN ~BDGLINTJ~ 20
END

IF ~~ THEN BEGIN 52 // from:
  SAY #49768 /* ~Интересно. Но, возможно, тебе стоит идти сейчас, иначе, нам не о чём будет говорить в следующий раз. Береги себя.~ */
  IF ~~ THEN EXIT
END
