// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDTANORM.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDTANORM~

IF ~  Global("BD_Rousers","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #58738 /* ~Это возмутительно! Мы не сделали ничего плохого!~ */
  IF ~~ THEN EXTERN ~BDFFVIDA~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #58744 /* ~Может... МОЖЕТ, мы были немного грубы друг с другом. Что из этого? Наши нервы не выдерживают, а время тянется медленно.~ */
  IF ~~ THEN REPLY #58745 /* ~Если вы устроили беспорядки, Пламенный Кулак обязан вас задержать.~ */ EXTERN ~BDFFVIDA~ 2
  IF ~~ THEN REPLY #58746 /* ~Я тебе сочувствую, друг. Кулак любит преследовать честных людей за любую мелочь.~ */ EXTERN ~BDFFVIDA~ 3
  IF ~~ THEN REPLY #58747 /* ~Думаете, что вы единственные, кому сейчас тяжело? Считайте, сегодня вам повезло, что вы не пробовали сталь Пламенного Кулака на вкус.~ */ EXTERN ~BDFFVIDA~ 4
END

IF ~~ THEN BEGIN 2 // from:
  SAY #58754 /* ~Пожалуйста, попросите Кулак пощадить нас! Мы потеряли наши дома, наше имущество, а некоторые из нас и семью от Освободительного похода. Должны ли мы потерять ещё и свободу?~ */
  IF ~~ THEN EXTERN ~BDFFVIDA~ 5
END

IF ~  Global("BD_Rousers","GLOBAL",1)
~ THEN BEGIN 3 // from:
  SAY #58773 /* ~Мы не заслужили такого подхода.~ */
  IF ~~ THEN EXTERN ~BDFFVIDA~ 7
END

IF ~~ THEN BEGIN 4 // from:
  SAY #58782 /* ~Спасибо! Поддержка кого-то, вроде вас, для нас очень многое значит. У меня мало что осталось в этом мире, но, пожалуйста, примите это, как демонстрацию моей... НАШЕЙ признательности.~ */
  IF ~~ THEN DO ~GiveItemCreate("POTN21",LastTalkedToBy,1,0,0)
~ EXTERN ~BDFFVIDA~ 10
END

IF ~~ THEN BEGIN 5 // from:
  SAY #58785 /* ~Позор! И это называется справедливостью во Вратах Балдура? Да лучше бы мы примкнули к Освободительному походу. Что ж, продолжай в том же духе. Мне больно смотреть на тебя.~ */
  IF ~~ THEN DO ~AddJournalEntry(61680,QUEST_DONE)
AddexperienceParty(500)
SetGlobal("BD_Rousers","GLOBAL",2)
~ EXIT
END

IF ~  Global("BD_Rousers","GLOBAL",2)
~ THEN BEGIN 6 // from:
  SAY #58788 /* ~Мы всё ещё ждём.~ */
  IF ~~ THEN EXIT
END
