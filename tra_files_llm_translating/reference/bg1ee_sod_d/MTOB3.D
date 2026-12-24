// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MTOB3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MTOB3~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7512 /* ~Клянусь сиськами Суне, это место просто рай на земле! Я до сих не могу поверить в существование женщин этой таверны, они обладают таким обаянием, которого моя старая ведьма-жена лишилась давным-давно.~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #7513 /* ~Я был бы рад сегодня вообще не возвращаться домой. Не знаю, как объяснить жене пропажу шести золотых. Надо придумать какое-нибудь оправдание, но она всё равно поймет, что я их проиграл.~ */
  IF ~~ THEN EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #7514 /* ~Извини, <GIRLBOY>, хотел бы я тебе помочь, но все свои деньги я промотал в этой проклятой дыре.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #9179 /* ~Я не стану с тобой разговаривать после такого поступка!~ */
  IF ~~ THEN EXIT
END
