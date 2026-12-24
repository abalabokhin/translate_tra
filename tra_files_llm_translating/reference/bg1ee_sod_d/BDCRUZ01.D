// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCRUZ01.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCRUZ01~

IF ~  GlobalLT("bd_plot","global",361)
~ THEN BEGIN 0 // from:
  SAY #56773 /* ~Стой, где стоишь. Кто ты? Что случилось с Белбеном?~ */
  IF ~  OR(2)
!See("bdcruz02")
Dead("bdcruz02")
~ THEN REPLY #56774 /* ~Ты о ком?~ */ DO ~SetGlobal("bd_plot","global",361)
~ GOTO 1
  IF ~  See("bdcruz02")
!Dead("bdcruz02")
~ THEN REPLY #56774 /* ~Ты о ком?~ */ DO ~SetGlobal("bd_plot","global",361)
~ EXTERN ~BDCRUZ02~ 1
  IF ~~ THEN REPLY #56775 /* ~Тебе лучше этого не знать, правда. Просто доверься мне.~ */ DO ~SetGlobal("bd_plot","global",361)
~ GOTO 1
  IF ~~ THEN REPLY #56776 /* ~Мерзость. Вряд ли ему понравилось бы то, как он был убит.~ */ DO ~SetGlobal("bd_plot","global",361)
~ GOTO 1
  IF ~  OR(2)
!See("bdcruz02")
Dead("bdcruz02")
~ THEN REPLY #56777 /* ~Такое будет намного проще показать, чем объяснить.~ */ DO ~SetGlobal("bd_plot","global",361)
~ GOTO 1
  IF ~  See("bdcruz02")
!Dead("bdcruz02")
~ THEN REPLY #56777 /* ~Такое будет намного проще показать, чем объяснить.~ */ DO ~SetGlobal("bd_plot","global",361)
~ EXTERN ~BDCRUZ02~ 0
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.2 0.3 0.4
  SAY #56779 /* ~Преступник! На колени, быстро!~ */
  IF ~~ THEN REPLY #56780 /* ~Спокойнее друг. Нам ни к чему ссориться.~ */ GOTO 2
  IF ~~ THEN REPLY #56781 /* ~Этого не случится. Послушай, мы же взрослые. Давай обсудим это, ладно?~ */ GOTO 2
  IF ~~ THEN REPLY #56782 /* ~«На колени, быстро»? Не самые лучшие последние слова, однако, они будут исполнены.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.1 1.2
  SAY #56784 /* ~Убьём их! Во имя Каэлар!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
