// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BELDIN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BELDIN~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #17170 /* ~Они идут... Лающие демоны, они повсюду! На помощь!~ */
  IF ~~ THEN REPLY #17171 /* ~Не будь дураком, мне еще никогда не доводилось слышать о лающих демонах.~ */ GOTO 1
  IF ~~ THEN REPLY #17172 /* ~Не бойся, я постараюсь защитить тебя от любой беды!~ */ GOTO 1
  IF ~~ THEN REPLY #17173 /* ~Демоны?!~ */ GOTO 1
  IF ~~ THEN REPLY #17174 /* ~Пожалуйста, успокойся. Всё будет в порядке.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2 0.3
  SAY #17176 /* ~Но я... Вот они! Вот они...~ */
  IF ~~ THEN DO ~CreateCreatureObjectOffset("KOBOLDAB",Myself,[-128.-128])
CreateCreatureObjectOffset("KOBOLDAB",Myself,[-128.-128])
CreateCreatureObjectOffset("KOBOLDAB",Myself,[-128.-128])
CreateCreatureObjectOffset("KOBOLDAB",Myself,[-128.-128])
EraseJournalEntry(31445)
AddJournalEntry(31446,QUEST)
EscapeArea()
~ EXIT
END
