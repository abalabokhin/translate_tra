// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : DINK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~DINK~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18641 /* ~Посетите<SONDAUGHTER>! О, чудесно. Как ты понимаешь, у нас сейчас мало кто бывает. Собираешься спуститься в шахты? Если так, не отнесешь ли этот кинжал Кили? Он обронил его, когда на днях отправился в шахты, и с тех пор я его не видел.~ */
  IF ~~ THEN REPLY #18642 /* ~Конечно, я верну ему кинжал.~ */ GOTO 1
  IF ~~ THEN REPLY #18643 /* ~Извини, у меня есть дела поважнее.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18644 /* ~Большое спасибо. Уверен, он это оценит.~ */
  IF ~~ THEN DO ~AddJournalEntry(26979,QUEST)
GiveItem("DAGG07",LastTalkedToBy)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18645 /* ~Что ж, ладно. У искателей приключений никогда не бывает лишнего времени.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~  False()
~ THEN BEGIN 3 // from:
  SAY #18647 /* ~Привет еще раз. Надеюсь, у тебя всё хорошо.~ */
  IF ~~ THEN EXIT
END
