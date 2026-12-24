// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDROLFF.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDROLFF~

IF ~  Global("BD_BREAKING_CURFEW","BD0030",0)
~ THEN BEGIN 0 // from:
  SAY #61051 /* ~На помощь! Умоляю, помогите! Мы не сделали ничего, а эти наёмники напали на нас! ~ */
  IF ~~ THEN REPLY #61052 /* ~Это правда, офицер? ~ */ EXTERN ~BDFFMAD1~ 3
  IF ~~ THEN REPLY #61053 /* ~Успокойся, парень. Расскажи мне, что здесь происходит. ~ */ GOTO 1
  IF ~  See("BDSCHAEL")
!Dead("BDSCHAEL")
Range("BDSCHAEL",20)
~ THEN REPLY #61054 /* ~Я не понимаю, как это касается меня. ~ */ EXTERN ~BDSCHAEL~ 274
  IF ~  OR(3)
!See("BDSCHAEL")
Dead("BDSCHAEL")
!Range("BDSCHAEL",20)
~ THEN REPLY #61054 /* ~Я не понимаю, как это касается меня. ~ */ EXTERN ~BDFFMAD2~ 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #61062 /* ~Мы всего лишь развлекались, ничего такого не делали, просто смотрели город, понимаете? Мы не делали ничего плохого кроме того, что вышли на улицу после комендантского часа. Но затем появились эти головорезы... Вы должны помочь нам. Пожалуйста, мы умоляем вас, вы же герой Врат Балдура. Пожалуйста, вы должны помочь нам.~ */
  IF ~~ THEN EXTERN ~BDKIERAN~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #62541 /* ~Нам было чего бояться. Но сегодня Тимора нам улыбнулась. Нам повезло.~ */
  IF ~~ THEN GOTO 3
END

IF ~  OR(2)
Global("BD_BREAKING_CURFEW","BD0030",3)
Global("BD_BREAKING_CURFEW","BD0030",4)
!See([ENEMY])
~ THEN BEGIN 3 // from: 2.0
  SAY #61069 /* ~Спасибо, милорд. Мы в долгу перед тобой.~ */
  IF ~~ THEN REPLY #61070 /* ~Не стоит. На будущее, следите за тем, куда вы ходите и что с собой носите. Тяжёлые времена могут склонить к злодеяниям даже самую благородную душу.~ */ GOTO 4
  IF ~  GlobalGT("BD_CASH","BD0030",1)
~ THEN REPLY #61071 /* ~Это правда. Кажется, твой друг что-то говорил о золоте взамен на ваше спасение? ~ */ EXTERN ~BDKIERAN~ 5
  IF ~~ THEN REPLY #61072 /* ~Так и есть. Отдавай все свои деньги, и мы в расчете. ~ */ DO ~SetGlobal("BD_CASH","BD0030",200)
~ EXTERN ~BDKIERAN~ 4
  IF ~  CheckStatGT(Player1,15,STR)
~ THEN REPLY #61073 /* ~Ненадолго. Отдай мне все, что у тебя есть. ~ */ DO ~SetGlobal("BD_CASH","BD0030",200)
~ EXTERN ~BDKIERAN~ 5
  IF ~  CheckStatLT(Player1,16,STR)
~ THEN REPLY #61073 /* ~Ненадолго. Отдай мне все, что у тебя есть. ~ */ DO ~SetGlobal("BD_CASH","BD0030",200)
~ EXTERN ~BDKIERAN~ 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #61079 /* ~Вот, пожалуйста, возьми этот камень в знак нашей благодарности за твою помощь.~ */
  IF ~~ THEN DO ~GiveItemCreate("RNDTRE09",LastTalkedToBy,1,0,0)
~ EXTERN ~BDKIERAN~ 6
END

IF ~~ THEN BEGIN 5 // from:
  SAY #61081 /* ~Заткнись, Киран. Просто заткнись. ~ */
  IF ~~ THEN DO ~AddJournalEntry(61652,QUEST_DONE)
ActionOverride("BDKIERAN",EscapeArea())
EscapeArea()
~ EXIT
  IF ~  Alignment(Player1,MASK_LAWFUL)
~ THEN DO ~AddJournalEntry(61651,QUEST_DONE)
ActionOverride("BDKIERAN",EscapeArea())
EscapeArea()
~ EXIT
END
