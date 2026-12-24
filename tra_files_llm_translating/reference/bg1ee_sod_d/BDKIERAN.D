// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDKIERAN.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDKIERAN~

IF ~  Global("BD_BREAKING_CURFEW","BD0030",0)
~ THEN BEGIN 0 // from:
  SAY #61043 /* ~Эй, ты там! Да, ты! Я дам тебе кошелёк с золотом за каждого из головорезов Пламенного Кулака, которого ты прогонишь отсюда!~ */
  IF ~~ THEN REPLY #61044 /* ~Что здесь происходит? ~ */ EXTERN ~BDROLFF~ 1
  IF ~~ THEN REPLY #61046 /* ~Я возьму только золото, кошелёк мне не нужен. ~ */ DO ~SetGlobalRandomPlus("BD_CASH","BD0030",1,50,25)
~ EXTERN ~BDFFMAD1~ 1
  IF ~~ THEN REPLY #61047 /* ~Тебе придётся дать мне больше, чтобы я схлестнулся с городскими стражами.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #61048 /* ~Тогда два кошелька! ~ */
  IF ~  OR(4)
Class(Player1,FIGHTER_ALL)
Class(Player1,RANGER_ALL)
Class(Player1,PALADIN_ALL)
Kit(Player1,BARBARIAN)
~ THEN REPLY #61049 /* ~Идёт. А теперь идите своей дорогой, наёмники. ~ */ DO ~SetGlobalRandomPlus("BD_CASH","BD0030",1,75,75)
~ EXTERN ~BDFFMAD2~ 2
  IF ~  !Class(Player1,FIGHTER_ALL)
!Class(Player1,RANGER_ALL)
!Class(Player1,PALADIN_ALL)
!Kit(Player1,BARBARIAN)
~ THEN REPLY #61049 /* ~Идёт. А теперь идите своей дорогой, наёмники. ~ */ DO ~SetGlobalRandomPlus("BD_CASH","BD0030",1,75,75)
~ EXTERN ~BDFFMAD1~ 4
  IF ~  See("BDSCHAEL")
!Dead("BDSCHAEL")
Range("BDSCHAEL",20)
~ THEN REPLY #61050 /* ~Насладитесь избиением, парни.~ */ EXTERN ~BDSCHAEL~ 274
  IF ~  OR(3)
!See("BDSCHAEL")
Dead("BDSCHAEL")
!Range("BDSCHAEL",20)
~ THEN REPLY #61050 /* ~Насладитесь избиением, парни.~ */ EXTERN ~BDFFMAD1~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #61063 /* ~Успокойся, Рольф. Тебе не надо их бояться. Это всего лишь кучка никчёмных наёмников. Наши отцы едят таких на завтрак. ~ */
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #61064 /* ~Пламенный Кулак защищает город и твоих родителей, сынок. Прояви уважение. А вы, наёмники, оказываете медвежью услугу, нападая на детей. Пошли прочь.~ */ EXTERN ~BDFFMAD2~ 2
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #61064 /* ~Пламенный Кулак защищает город и твоих родителей, сынок. Прояви уважение. А вы, наёмники, оказываете медвежью услугу, нападая на детей. Пошли прочь.~ */ EXTERN ~BDFFMAD1~ 4
  IF ~  See("BDSCHAEL")
!Dead("BDSCHAEL")
Range("BDSCHAEL",20)
~ THEN REPLY #61065 /* ~Наслаждайтесь избиением, парни. ~ */ EXTERN ~BDSCHAEL~ 274
  IF ~  OR(3)
!See("BDSCHAEL")
Dead("BDSCHAEL")
!Range("BDSCHAEL",20)
~ THEN REPLY #61065 /* ~Наслаждайтесь избиением, парни. ~ */ EXTERN ~BDFFMAD1~ 2
  IF ~~ THEN REPLY #61066 /* ~К твоему сожалению, твоих родителей сейчас здесь нет. Они ваши, наёмники. ~ */ EXTERN ~BDFFMAD1~ 2
END

IF ~  OR(2)
Global("BD_BREAKING_CURFEW","BD0030",3)
Global("BD_BREAKING_CURFEW","BD0030",4)
!See([ENEMY])
~ THEN BEGIN 3 // from:
  SAY #62540 /* ~Хорошее шоу! Понял, Рольф? Я говорил тебе, нам нечего бояться этого сброда.~ */
  IF ~~ THEN EXTERN ~BDROLFF~ 2
END

IF ~~ THEN BEGIN 4 // from:
  SAY #61074 /* ~Что? Ты не можешь так поступить! ~ */
  IF ~~ THEN REPLY #61075 /* ~Ты прав. Не могу. Но надеюсь, ты усвоил сегодняшний урок.~ */ EXTERN ~BDROLFF~ 4
  IF ~~ THEN REPLY #61076 /* ~Я бы предложил тебе позвать Пламенный Кулак, но, похоже, ты попал в их немилость. А теперь, пожалуйста, давай сюда своё золото.~ */ GOTO 5
  IF ~~ THEN REPLY #61077 /* ~А я думаю, что могу. ~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.1 4.2
  SAY #61078 /* ~Ладно. Но мой отец узнает об этом, будь уверен. Давай, Рольф, пойдём отсюда.~ */
  IF ~~ THEN DO ~AddJournalEntry(61652,QUEST_DONE)
GivePartyGoldGlobal("BD_CASH","BD0030")
ActionOverride("BDROLFF",EscapeArea())
EscapeArea()
~ EXIT
  IF ~  Alignment(Player1,MASK_LAWFUL)
~ THEN DO ~AddJournalEntry(61651,QUEST_DONE)
GivePartyGoldGlobal("BD_CASH","BD0030")
ActionOverride("BDROLFF",EscapeArea())
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #61080 /* ~Какую помощь? Этот деревенщина лишь сделал то, что мы хотели.~ */
  IF ~~ THEN EXTERN ~BDROLFF~ 5
END
