// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDTURIN.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDTURIN~

IF ~  Global("SDD705_PANIC","GLOBAL",1)
AreaCheck("bd5100")
~ THEN BEGIN 0 // from:
  SAY #40846 /* ~ЧТО ВО ИМЯ ДЕВЯТИ КРУГОВ АДА ТУТ ПРОИСХОДИТ?~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #40847 /* ~Опять Фэриус? Клянусь честью Сияющей Леди, что разорву его пополам!~ */
  IF ~~ THEN DO ~SetInterrupt(FALSE)
SetGlobal("SDD705_PANIC","GLOBAL",2)
ContainerEnable("Cookfire",FALSE)
DisplayStringHead(Myself,40848)
AddexperienceParty(6000)
ActionOverride("BDGUAR5A",EscapeArea())
ActionOverride("BDGUAR5B",EscapeArea())
EscapeArea()
~ SOLVED_JOURNAL #40754 /* ~Проход в подземелье

Турин Брасбрикер ушла с поста, и я могу пройти через двери, которые она охраняла.~ */ EXIT
END

IF ~  NumTimesTalkedTo(0)
AreaCheck("bd5100")
~ THEN BEGIN 2 // from:
  SAY #40714 /* ~Стой! Назови себя!~ [BD40714] */
  IF ~~ THEN REPLY #40715 /* ~Я <CHARNAME>, спасите<PRO_SONDAUGHTER> Врат Балдура.~ */ GOTO 3
  IF ~  CheckStatGT(Player1,15,CHR)
PartyHasItem("BDMISC04")
~ THEN REPLY #40716 /* ~У меня срочное дело для освободительного похода. Смотри, у меня есть герб Каэлар.~ */ GOTO 9
  IF ~  !CheckStatGT(Player1,15,CHR)
PartyHasItem("BDMISC04")
~ THEN REPLY #40716 /* ~У меня срочное дело для освободительного похода. Смотри, у меня есть герб Каэлар.~ */ GOTO 4
  IF ~  !PartyHasItem("BDMISC04")
~ THEN REPLY #40717 /* ~У меня срочное дело для освободительного похода.~ */ GOTO 7
  IF ~~ THEN REPLY #40718 /* ~Ты смеешь указывать мне? МНЕ?~ */ GOTO 7
END

IF ~~ THEN BEGIN 3 // from: 2.0 6.0
  SAY #40719 /* ~Прихвостни Врат Балдура в туннелях! К оружию! К оружию!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.2
  SAY #40720 /* ~И это прекрасный маленький герб, но тебе всё равно следует назвать себя.~ */
  IF ~~ THEN REPLY #40721 /* ~Меня зовут <CHARNAME>.~ */ GOTO 5
  IF ~~ THEN REPLY #40722 /* ~Я просто крестоносец. Совершенно неважная личность.~ */ GOTO 7
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #40723 /* ~Ты смеешь допрашивать меня?~ */ GOTO 15
  IF ~  !CheckStatGT(Player1,13,CHR)
~ THEN REPLY #40723 /* ~Ты смеешь допрашивать меня?~ */ GOTO 16
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #40724 /* ~Неужели? Точно так же звали кое-кого из Врат Балдура, кто сражался с лидером Железного Трона.~ */
  IF ~~ THEN REPLY #40725 /* ~Всё верно. Этого лидера звали Саревок.~ */ GOTO 6
  IF ~  !CheckStatGT(Player1,12,CHR)
~ THEN REPLY #40726 /* ~Случайное совпадение.~ */ GOTO 7
  IF ~  CheckStatGT(Player1,12,CHR)
~ THEN REPLY #40726 /* ~Случайное совпадение.~ */ GOTO 15
  IF ~~ THEN REPLY #40727 /* ~Никогда не слышал про н<PRO_HISHER>.~ */ GOTO 19
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #40728 /* ~Постой... Ты утверждаешь, что ты <PRO_HIMHER>? Спасите<PRO_SONDAUGHTER> Врат Балдура?~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 7 // from: 2.3 2.4 4.1 5.1 19.0
  SAY #40734 /* ~Возвращайся на свой пост, наемн<PRO_MANWOMAN>. Только истинно озаренным разрешено проходить здесь, а ты не из них числа.~ */
  IF ~~ THEN REPLY #40731 /* ~Неужели ничто не убедит тебя пропустить меня?~ */ GOTO 14
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN REPLY #40736 /* ~Кто ты такой, чтобы оценивать меня?~ */ EXTERN ~BDCORWIJ~ 212
  IF ~  !IsValidForPartyDialogue("CORWIN")
~ THEN REPLY #40736 /* ~Кто ты такой, чтобы оценивать меня?~ */ GOTO 8
  IF ~~ THEN REPLY #40737 /* ~Это правда, меня окружает тьма. И скоро ты в ней сгинешь.~ */ GOTO 13
END

IF ~~ THEN BEGIN 8 // from: 7.2
  SAY #40740 /* ~Что это было?~ */
  IF ~~ THEN GOTO 16
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN EXTERN ~BDCORWIJ~ 213
END

IF ~~ THEN BEGIN 9 // from: 2.1
  SAY #40742 /* ~Понятно. Может ты расскажешь, что это за дело такое?~ */
  IF ~~ THEN REPLY #40743 /* ~Думаю, лучше не стоит.~ */ GOTO 11
  IF ~~ THEN REPLY #40744 /* ~Это знание может быть опасным. Оно не принесет тебе ничего хорошего.~ */ GOTO 11
  IF ~~ THEN REPLY #40745 /* ~Ты смеешь допрашивать меня?~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.2
  SAY #40746 /* ~Прости меня, <PRO_LADYLORD>. Каэлар лично приказала мне защищать эти двери от непросвещенных. Я просто делаю свою работу. Но раз у тебя срочное дело, то я не стану тебя задерживать.~ */
  IF ~~ THEN GOTO 12
  IF ~  IsValidForPartyDialogue("GLINT")
~ THEN EXTERN ~BDGLINTJ~ 128
END

IF ~~ THEN BEGIN 11 // from: 9.0 9.1
  SAY #40749 /* ~Понятно. Хорошо, <PRO_LADYLORD>. Можешь проходить.~ */
  IF ~~ THEN GOTO 12
  IF ~  IsValidForPartyDialogue("GLINT")
~ THEN EXTERN ~BDGLINTJ~ 128
END

IF ~~ THEN BEGIN 12 // from: 10.0 11.0 15.0
  SAY #40750 /* ~Пусть свет Леди всегда светит тебе, <PRO_SIRMAAM>.~ */
  IF ~~ THEN DO ~SetGlobal("SDD705_PERMISSION","GLOBAL",1)
Unlock("door01")
OpenDoor("DOOR01")
AddJournalEntry(70629,QUEST_DONE)
ApplySpellRES("bdbump2","bdguar5a")
ActionOverride("bdguar5a",SaveLocation("LOCALS","bd_default_loc",[500.320]))
ActionOverride("bdguar5a",SetGlobal("bd_retreat","locals",1))
ApplySpellRES("bdbump2","bdguar5b")
ActionOverride("bdguar5b",SaveLocation("LOCALS","bd_default_loc",[600.320]))
ActionOverride("bdguar5b",SetGlobal("bd_retreat","locals",1))
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 7.3
  SAY #40751 /* ~На нас напали! К оружию! Защищайте туннели!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 7.0
  SAY #40752 /* ~Найди кого-нибудь, кого я знаю и кому доверяю, чтобы поручиться за тебя. Но учти, что большинство моих знакомых в этих пещерах не заслужили моего доверия. А теперь ступай.~ [BD40752] */
  IF ~~ THEN DO ~AddJournalEntry(61950,QUEST)
SetGlobal("BD_SDD705_TURIN","GLOBAL",1)
ContainerEnable("Cookfire",TRUE)
~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 4.2 5.2
  SAY #40757 /* ~Прости меня, <PRO_LADYLORD>. Каэлар лично приказала мне защищать эти двери от непросвещенных.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 16 // from: 4.3 8.0
  SAY #40759 /* ~Позволь мне сказать тебе кое-что, наемн<PRO_MANWOMAN>. Если бы не твой тон, я бы просто отправила тебя обратно на пост твоей службы. Но ты разговариваешь в таком тоне за который придется заплатить.~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0 18.0
  SAY #40760 /* ~Давайте проучим <PRO_HISHER>, парни!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 18 // from:
  SAY #40761 /* ~Больше, чем у тебя есть. Давайте проучим <PRO_HISHER>, парни!~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 19 // from: 5.3
  SAY #40762 /* ~И неудивительно. Ты далеко от Врат Балдура.~ */
  IF ~~ THEN GOTO 7
END

IF ~  Global("SDD705_PERMISSION","GLOBAL",0)
Global("BD_SDD705_TURIN","GLOBAL",1)
AreaCheck("bd5100")
~ THEN BEGIN 20 // from:
  SAY #40763 /* ~Разве я не попросила тебе исчезнуть?~ */
  IF ~~ THEN REPLY #40764 /* ~Простите, мэм. Я ухожу.~ */ GOTO 22
  IF ~~ THEN REPLY #40765 /* ~Я заптутал<PRO_HIMHER>. Ты не поможешь мне найти путь назад через этот проклятый лабиринт?~ */ GOTO 21
  IF ~~ THEN REPLY #40766 /* ~Я пытаюсь, но у тебя были нечеткие приказы. Очень трудно исчезнуть, когда ты существуешь в пространстве.~ */ GOTO 23
  IF ~~ THEN REPLY #40767 /* ~Сказала, но мне не понравилось как это прозвучало.~ */ GOTO 25
END

IF ~~ THEN BEGIN 21 // from: 20.1
  SAY #40768 /* ~Сколько некомпетентности... НЕТ, я не помогу тебе найти дорогу. Прочь!~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD705_TURIN","GLOBAL",2)
~ EXIT
END

IF ~~ THEN BEGIN 22 // from: 20.0
  SAY #40769 /* ~Не появляйся тут снова, если тебе дорога твоя шкура!~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD705_TURIN","GLOBAL",2)
~ EXIT
END

IF ~~ THEN BEGIN 23 // from: 20.2
  SAY #40770 /* ~Ты считаешь, что это смешно?~ */
  IF ~~ THEN REPLY #40771 /* ~Должно было быть, но, судя по всему, шутка оказалась довольно плоской.~ */ GOTO 24
  IF ~~ THEN REPLY #40772 /* ~Немного?..~ */ GOTO 24
  IF ~~ THEN REPLY #40773 /* ~Я выгляжу, как шут?~ */ GOTO 26
END

IF ~~ THEN BEGIN 24 // from: 23.0 23.1 26.0
  SAY #40774 /* ~Убирайся отсюда, пока я не содрала кожу с твоих костей! Посмотрим, как ты после этого посмеешься, <PRO_GIRLBOY>.~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD705_TURIN","GLOBAL",2)
~ EXIT
END

IF ~~ THEN BEGIN 25 // from: 20.3
  SAY #40775 /* ~Не понравилось?.. Убирайся отсюда, или попляшешь с моей булавой, <PRO_GIRLBOY>.~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD705_TURIN","GLOBAL",2)
~ EXIT
END

IF ~~ THEN BEGIN 26 // from: 23.2
  SAY #40776 /* ~Ты выглядишь так, что моя булава желает провести с тобой долгую и мучительную беседу, вот как.~ */
  IF ~~ THEN GOTO 24
END

IF ~  Global("SDD705_PERMISSION","GLOBAL",1)
AreaCheck("bd5100")
~ THEN BEGIN 27 // from:
  SAY #40849 /* ~Хорошего тебе времени суток, <PRO_SIRMAAM>. Я могу что-то для тебя сделать?~ */
  IF ~~ THEN REPLY #40850 /* ~Ничего не нужно, спасибо.~ */ GOTO 29
  IF ~  GlobalGT("bd_plot","global",360)
OR(2)
OpenState("door01",TRUE)
Global("bd_warrens_barred","bd5100",0)
~ THEN REPLY #40851 /* ~Да. Закрой дверь. Никого не впускать и не выпускать. Понял?~ */ GOTO 28
  IF ~~ THEN REPLY #40852 /* ~Просто продолжай делать то, что делаешь. Кстати, отличная работа.~ */ GOTO 30
  IF ~  OpenState("door01",FALSE)
Global("bd_warrens_barred","bd5100",1)
~ THEN REPLY #40853 /* ~Открой дверь.~ */ GOTO 31
  IF ~~ THEN REPLY #40854 /* ~ТЫ можешь сделать что-то для меня? Мне так не кажется.~ */ GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 27.1 27.4
  SAY #40855 /* ~Очень хорошо, <PRO_SIRMAAM>.~ */
  IF ~~ THEN DO ~SetGlobal("bd_warrens_barred","bd5100",1)
CloseDoor("door01")
Lock("door01")
~ EXIT
END

IF ~~ THEN BEGIN 29 // from: 27.0
  SAY #40856 /* ~Да пребудет с вами свет, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 30 // from: 27.2
  SAY #40857 /* ~Спасибо, <PRO_LADYLORD>. Да пребудет с вами свет.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 31 // from: 27.3
  SAY #40858 /* ~Очень хорошо, <PRO_LADYLORD>.~ */
  IF ~~ THEN DO ~Unlock("door01")
OpenDoor("door01")
~ EXIT
END

IF ~  AreaCheck("bd5100")
~ THEN BEGIN 32 // from:
  SAY #40777 /* ~Я сказала тебе убираться отсюда. Так что. УБИРАЙСЯ. Отсюда.~ */
  IF ~~ THEN EXIT
END
