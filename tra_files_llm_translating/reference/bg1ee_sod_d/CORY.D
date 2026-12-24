// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : CORY.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~CORY~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18605 /* ~Чего тебе надо? Разве не видишь, что я занят?!~ */
  IF ~~ THEN REPLY #18607 /* ~До меня дошли слухи, что недавно в шахтах возникли проблемы. Я здесь, чтобы попытаться помочь.~ */ GOTO 1
  IF ~~ THEN REPLY #18617 /* ~Извини за беспокойство.~ */ GOTO 5
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18608 /* ~Хм. Не знаю, что ты сможешь с этим поделать. Конечно, проблемы есть — железо, выплавляемое из руды, которую мы добываем здесь, рассыпается сразу, как только его после отливки вынут из формы.~ */
  IF ~~ THEN REPLY #18609 /* ~А что насчет шахтеров?~ */ GOTO 2
  IF ~~ THEN REPLY #18611 /* ~Ты знаешь, что так портит руду?~ */ GOTO 3
  IF ~~ THEN REPLY #18612 /* ~Ты слышал что-нибудь о существах в шахтах?~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #18613 /* ~Они продолжают исчезать один за другим. У меня уже сейчас не хватает четверых. А за последние несколько недель мы похоронили еще как минимум пятерых.~ */
  IF ~~ THEN DO ~EscapeArea()
~ UNSOLVED_JOURNAL #26921 /* ~Исследование шахт Нашкеля
Что-то убивает шахтеров в шахтах Нашкеля.~ */ EXIT
  IF ~  GlobalGT("CHAPTER","GLOBAL",2)
~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #18614 /* ~Если бы я знал, мы бы уже решили эту проблему!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #18615 /* ~О, шахтеры наговорят. Они понарасскажут тебе историй о злобных существах, заполонивших это место. Я ни чему этому не верю. Бедолаги, напустили на себя блажь, скорее всего, просто теряются в неведении, если хочешь знать мое мнение.~ */
  IF ~~ THEN DO ~EscapeArea()
~ UNSOLVED_JOURNAL #26922 /* ~Исследование шахт Нашкеля
Шахтеры поговаривают о каких-то злых существах на нижних уровнях шахт.~ */ EXIT
  IF ~  GlobalGT("CHAPTER","GLOBAL",2)
~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.1
  SAY #18619 /* ~Постарайся не беспокоить шахтеров! У них полно работы. Понятно?!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
