// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : AMSLEEP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~AMSLEEP~

IF ~  RandomNum(2,1)
~ THEN BEGIN 0 // from:
  SAY #10165 /* ~Вставай! Ох, я потревожил тебя, соня? Тогда убирайся с улиц! За пару монет тебя с удовольствием пустят в любую гостиницу, а если тебе жалко денег, ночуй за пределами города.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~  RandomNum(2,2)
~ THEN BEGIN 1 // from:
  SAY #10166 /* ~Вставай, бродяга! Нельзя спать на улицах в пределах города! Сними комнату в гостинице, если хочешь отдохнуть! Или ночуй под открытым небом за городом!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
