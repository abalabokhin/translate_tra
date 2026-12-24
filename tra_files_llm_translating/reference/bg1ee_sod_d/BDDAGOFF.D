// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDDAGOFF.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDDAGOFF~

IF ~  AreaCheck("bd4000")
!GlobalLT("bd_plot","global",450)
~ THEN BEGIN 0 // from:
  SAY #44204 /* ~Мы не видели каких-либо признаков солдат Освободительного похода возвращавшихся этим путем. Все выжившие отступили в замок.~ */
  IF ~  OR(2)
!Detect("bdstoneh")
Dead("bdstoneh")
~ THEN REPLY #44205 /* ~Я прослежу за ними. Ты видел Каэлар?~ */ GOTO 1
  IF ~  Detect("bdstoneh")
!Dead("bdstoneh")
~ THEN REPLY #44205 /* ~Я прослежу за ними. Ты видел Каэлар?~ */ EXTERN ~BDSTONEH~ 46
  IF ~  OR(2)
!Detect("bdstoneh")
Dead("bdstoneh")
~ THEN REPLY #44206 /* ~Тогда продолжайте охранять крышу. Не позволяйте им напасть на вас.~ */ GOTO 2
  IF ~  Detect("bdstoneh")
!Dead("bdstoneh")
~ THEN REPLY #44206 /* ~Тогда продолжайте охранять крышу. Не позволяйте им напасть на вас.~ */ EXTERN ~BDSTONEH~ 46
  IF ~  OR(2)
!Detect("bdstoneh")
Dead("bdstoneh")
~ THEN REPLY #44207 /* ~Прочь с моей дороги, солдат.~ */ GOTO 2
  IF ~  Detect("bdstoneh")
!Dead("bdstoneh")
~ THEN REPLY #44207 /* ~Прочь с моей дороги, солдат.~ */ EXTERN ~BDSTONEH~ 46
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #44208 /* ~Она должно быть укрылась в подвале, если она не нашла способ сбежать. Поторопитесь, милорд, и найдите её. Мы все хотим пойти домой.~ */
  IF ~~ THEN EXIT
  IF ~  Global("bd_mdd1247_journal","bd4000",0)
~ THEN DO ~SetGlobal("bd_mdd1247_journal","bd4000",1)
AddJournalEntry(66147,QUEST)
~ EXIT
  IF ~  IsValidForPartyDialogue("Rasaad")
~ THEN EXTERN ~BDRASAAJ~ 41
END

IF ~~ THEN BEGIN 2 // from: 0.2 0.4
  SAY #44217 /* ~Тимора с тобой, герой.~ */
  IF ~~ THEN EXIT
  IF ~  Global("bd_mdd1247_journal","bd4000",0)
~ THEN DO ~SetGlobal("bd_mdd1247_journal","bd4000",1)
AddJournalEntry(66147,QUEST)
~ EXIT
  IF ~  IsValidForPartyDialogue("Dorn")
~ THEN EXTERN ~BDDORNJ~ 55
END
